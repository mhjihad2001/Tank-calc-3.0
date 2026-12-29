import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/core/security/pin_gate.dart';

class MemoryPinStore implements PinStore {
  final map = <String, String>{};
  @override
  Future<String?> read(String key) async => map[key];
  @override
  Future<void> write(String key, String value) async => map[key] = value;
  @override
  Future<void> delete(String key) async => map.remove(key);
}

void main() {
  late MemoryPinStore store;
  late DateTime now;
  late PinGateService gate;

  setUp(() {
    store = MemoryPinStore();
    now = DateTime(2026, 12, 29, 12);
    gate = PinGateService(
      store,
      clock: () => now,
      iterations: 100, // fast for tests
      maxAttempts: 3,
    );
  });

  test('no PIN set: verify reports notSet, nothing is accepted', () async {
    expect(await gate.isPinSet, isFalse);
    expect(await gate.verify('anything'), PinVerifyResult.notSet);
    expect(await gate.verify(''), PinVerifyResult.notSet);
  });

  test('set then verify: correct passes, wrong fails', () async {
    await gate.setPin('4821');
    gate.lock();
    expect(await gate.verify('0000'), PinVerifyResult.wrong);
    expect(gate.isUnlocked, isFalse);
    expect(await gate.verify('4821'), PinVerifyResult.ok);
    expect(gate.isUnlocked, isTrue);
  });

  test('only salt+hash stored, never the PIN', () async {
    await gate.setPin('4821');
    expect(store.map.values.any((v) => v.contains('4821')), isFalse);
    expect(store.map['pin_salt'], isNotNull);
    expect(store.map['pin_hash']!.length, 64);
  });

  test('same PIN, different salt -> different hash', () async {
    await gate.setPin('4821');
    final first = store.map['pin_hash'];
    await gate.setPin('4821');
    expect(store.map['pin_hash'], isNot(first));
  });

  test('lockout after max attempts, expires with backoff', () async {
    await gate.setPin('4821');
    gate.lock();
    expect(await gate.verify('x1'), PinVerifyResult.wrong);
    expect(await gate.verify('x2'), PinVerifyResult.wrong);
    expect(await gate.verify('x3'), PinVerifyResult.locked);
    // Even the correct PIN is refused while locked.
    expect(await gate.verify('4821'), PinVerifyResult.locked);
    now = now.add(const Duration(seconds: 31));
    expect(await gate.verify('4821'), PinVerifyResult.ok);
  });

  test('short PIN rejected', () async {
    expect(() => gate.setPin('12'), throwsArgumentError);
  });

  test('change PIN requires current PIN', () async {
    await gate.setPin('4821');
    expect(await gate.changePin('wrong', '9999'), PinVerifyResult.wrong);
    expect(await gate.changePin('4821', '9999'), PinVerifyResult.ok);
    gate.lock();
    expect(await gate.verify('4821'), PinVerifyResult.wrong);
    expect(await gate.verify('9999'), PinVerifyResult.ok);
  });
}
