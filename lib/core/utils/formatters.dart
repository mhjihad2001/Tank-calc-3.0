/// Display formatting helpers (no intl dependency in Step 1).
abstract final class Formatters {
  /// 12500 -> "12,500"; 12500.75 -> "12,500.75" (trailing zeros trimmed
  /// unless [decimals] forces them).
  static String number(double value, {int decimals = 2}) {
    if (!value.isFinite) return '—';
    final fixed = value.toStringAsFixed(decimals);
    final parts = fixed.split('.');
    final intPart = parts[0];
    final negative = intPart.startsWith('-');
    final digits = negative ? intPart.substring(1) : intPart;
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    var result = '${negative ? '-' : ''}$buffer';
    if (parts.length > 1) {
      final fraction = parts[1].replaceAll(RegExp(r'0+$'), '');
      if (fraction.isNotEmpty) result = '$result.$fraction';
    }
    return result;
  }

  static String liters(double value) => '${number(value)} L';
  static String mm(double value) => '${number(value, decimals: 1)} mm';
}
