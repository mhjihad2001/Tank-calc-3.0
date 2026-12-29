import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Storage boundary for PIN material (backed by the settings table).
abstract interface class PinStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

enum PinVerifyResult { ok, wrong, locked, notSet }

/// Operator PIN/password gate replacing the old app's bypassable check
/// (hardcoded master password; any password accepted while default).
///
/// Design: random 16-byte salt, SHA-256 iterated [iterations] times,
/// constant-time comparison, exponential lockout after repeated
/// failures. Only salt+hash+lockout state are stored — never the PIN,
/// and there is no default/master PIN: first use sets one.
class PinGateService {
  PinGateService(
    this._store, {
    DateTime Function()? clock,
    this.iterations = 20000,
    this.maxAttempts = 5,
    this.sessionMinutes = 10,
  }) : _clock = clock ?? DateTime.now;

  final PinStore _store;
  final DateTime Function() _clock;
  final int iterations;
  final int maxAttempts;
  final int sessionMinutes;

  DateTime? _unlockedUntil;

  static const _kSalt = 'pin_salt';
  static const _kHash = 'pin_hash';
  static const _kIterations = 'pin_iterations';
  static const _kFails = 'pin_fail_count';
  static const _kLockedUntil = 'pin_locked_until_ms';

  bool get isUnlocked =>
      _unlockedUntil != null && _clock().isBefore(_unlockedUntil!);

  void lock() => _unlockedUntil = null;

  Future<bool> get isPinSet async => await _store.read(_kHash) != null;

  Future<Duration> lockoutRemaining() async {
    final raw = await _store.read(_kLockedUntil);
    final until = int.tryParse(raw ?? '');
    if (until == null) return Duration.zero;
    final diff = DateTime.fromMillisecondsSinceEpoch(until)
        .difference(_clock());
    return diff.isNegative ? Duration.zero : diff;
  }

  static String hashPin(String pin, String saltHex, int iterations) {
    var digest = sha256.convert(utf8.encode('$saltHex:$pin')).bytes;
    for (var i = 1; i < iterations; i++) {
      digest = sha256.convert([...digest, ...utf8.encode(saltHex)]).bytes;
    }
    return digest.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static bool constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  void _validatePinFormat(String pin) {
    if (pin.length < 4 || pin.length > 32) {
      throw ArgumentError('PIN/password must be 4–32 characters.');
    }
  }

  Future<void> setPin(String pin) async {
    _validatePinFormat(pin);
    final rng = Random.secure();
    final salt = List.generate(
      16,
      (_) => rng.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    await _store.write(_kSalt, salt);
    await _store.write(_kIterations, '$iterations');
    await _store.write(_kHash, hashPin(pin, salt, iterations));
    await _store.delete(_kFails);
    await _store.delete(_kLockedUntil);
    _unlockedUntil = _clock().add(Duration(minutes: sessionMinutes));
  }

  Future<PinVerifyResult> verify(String pin) async {
    final storedHash = await _store.read(_kHash);
    final salt = await _store.read(_kSalt);
    if (storedHash == null || salt == null) return PinVerifyResult.notSet;
    if (await lockoutRemaining() > Duration.zero) {
      return PinVerifyResult.locked;
    }
    final iters =
        int.tryParse(await _store.read(_kIterations) ?? '') ?? iterations;
    final candidate = hashPin(pin, salt, iters);
    if (constantTimeEquals(candidate, storedHash)) {
      await _store.delete(_kFails);
      await _store.delete(_kLockedUntil);
      _unlockedUntil = _clock().add(Duration(minutes: sessionMinutes));
      return PinVerifyResult.ok;
    }
    final fails = (int.tryParse(await _store.read(_kFails) ?? '') ?? 0) + 1;
    await _store.write(_kFails, '$fails');
    if (fails >= maxAttempts) {
      // 30s, 60s, 120s … capped at 15 minutes.
      final over = fails - maxAttempts;
      final seconds = min(30 << over, 900);
      final until = _clock().add(Duration(seconds: seconds));
      await _store.write(_kLockedUntil, '${until.millisecondsSinceEpoch}');
      return PinVerifyResult.locked;
    }
    return PinVerifyResult.wrong;
  }

  /// Change PIN: requires the current one (unless none is set yet).
  Future<PinVerifyResult> changePin(String current, String next) async {
    if (await isPinSet) {
      final result = await verify(current);
      if (result != PinVerifyResult.ok) return result;
    }
    await setPin(next);
    return PinVerifyResult.ok;
  }
}
