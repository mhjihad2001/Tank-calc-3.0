import 'engine_exception.dart';

/// Strict, locale-tolerant number parsing for operator input.
///
/// Rules (designed to avoid the old app's 1000x comma bug):
/// * `12,500` and `1,234,567` are thousands-grouped integers -> 12500.
/// * `12,500.75` -> 12500.75 (comma groups, dot decimals).
/// * `1.234,56` -> 1234.56 (dot groups, comma decimals).
/// * `12,5` -> 12.5 (a lone comma that is not a valid thousands group is a
///   decimal comma).
/// * Spaces may group thousands: `12 500` -> 12500.
/// * `NaN`, `Infinity`, empty text and any other junk are rejected.
abstract final class NumberParser {
  static final RegExp _thousandsComma = RegExp(r'^[+-]?\d{1,3}(,\d{3})+$');
  static final RegExp _thousandsDot = RegExp(r'^[+-]?\d{1,3}(\.\d{3})+$');
  static final RegExp _plain = RegExp(
    r'^[+-]?(\d+(\.\d*)?|\.\d+)([eE][+-]?\d+)?$',
  );

  /// Parses [input] or throws [EngineException] (`invalid_number`).
  static double parse(String input) {
    var text = input.trim().replaceAll(' ', ' ');
    if (text.isEmpty) {
      throw const EngineException('invalid_number', 'Value is required.');
    }
    // Spaces are only accepted as thousands grouping.
    if (text.contains(' ')) {
      final compact = text.replaceAll(' ', '');
      if (!RegExp(r'^[+-]?\d{1,3}( \d{3})+(\.\d+)?$').hasMatch(text)) {
        throw EngineException('invalid_number', 'Cannot parse "$input".');
      }
      text = compact;
    }

    final lower = text.toLowerCase();
    if (lower == 'nan' ||
        lower == 'infinity' ||
        lower == '+infinity' ||
        lower == '-infinity' ||
        lower == 'inf' ||
        lower == '+inf' ||
        lower == '-inf') {
      throw EngineException(
        'invalid_number',
        '"$input" is not a finite number.',
      );
    }

    final hasComma = text.contains(',');
    final hasDot = text.contains('.');
    String normalized;

    if (hasComma && hasDot) {
      // The last separator is the decimal separator.
      if (text.lastIndexOf(',') > text.lastIndexOf('.')) {
        normalized = text.replaceAll('.', '').replaceAll(',', '.');
      } else {
        normalized = text.replaceAll(',', '');
      }
    } else if (hasComma) {
      final unsigned = text.replaceFirst(RegExp(r'^[+-]'), '');
      if (_thousandsComma.hasMatch(text) && !unsigned.startsWith('0')) {
        normalized = text.replaceAll(',', '');
      } else if (','.allMatches(text).length == 1) {
        normalized = text.replaceAll(',', '.');
      } else {
        throw EngineException('invalid_number', 'Cannot parse "$input".');
      }
    } else if (hasDot && '.'.allMatches(text).length > 1) {
      if (_thousandsDot.hasMatch(text)) {
        normalized = text.replaceAll('.', '');
      } else {
        throw EngineException('invalid_number', 'Cannot parse "$input".');
      }
    } else {
      normalized = text;
    }

    if (!_plain.hasMatch(normalized)) {
      throw EngineException('invalid_number', 'Cannot parse "$input".');
    }
    final value = double.parse(normalized);
    if (!value.isFinite) {
      throw EngineException(
        'invalid_number',
        '"$input" is not a finite number.',
      );
    }
    return value;
  }

  /// Like [parse] but returns null instead of throwing.
  static double? tryParse(String input) {
    try {
      return parse(input);
    } on EngineException {
      return null;
    }
  }
}
