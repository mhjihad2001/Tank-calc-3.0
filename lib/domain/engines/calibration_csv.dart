import 'calibration_engine.dart';
import 'engine_exception.dart';
import 'number_parser.dart';

/// Parses calibration CSV/text: two columns `dip_mm, volume_litres`.
/// Supports comma/semicolon/tab delimiters, quoted thousands values
/// (`"12,500"`), and an optional header row. Bad rows are reported
/// with line numbers — never silently zeroed (old-app bug).
abstract final class CalibrationCsv {
  static List<CalibrationRow> parse(String text) {
    final rows = <CalibrationRow>[];
    final lines = text.split(RegExp(r'\r?\n'));
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.isEmpty) continue;
      var cells = _split(line);
      if (cells.length == 1) {
        cells = line.split(RegExp(r'\s+'));
      }
      if (cells.length < 2) {
        throw EngineException(
          'csv_bad_row',
          'Line ${i + 1}: expected "dip, volume", got "$line".',
        );
      }
      final (dip, volume) = _parsePair(cells);
      if (dip == null || volume == null) {
        // Tolerate one header row at the top.
        if (rows.isEmpty && i < 2) continue;
        throw EngineException(
          'csv_bad_number',
          'Line ${i + 1}: cannot parse numbers in "$line".',
        );
      }
      rows.add(CalibrationRow(dipMm: dip, volumeLiters: volume));
    }
    if (rows.isEmpty) {
      throw const EngineException('csv_empty', 'No calibration rows found.');
    }
    rows.sort((a, b) => a.dipMm.compareTo(b.dipMm));
    // Full validation (duplicates, monotonic volume, finite, >= 2 rows).
    CalibrationTable(rows);
    return rows;
  }

  static List<String> _split(String line) {
    final cells = <String>[];
    final buffer = StringBuffer();
    var inQuotes = false;
    for (var i = 0; i < line.length; i++) {
      final c = line[i];
      if (c == '"') {
        if (inQuotes && i + 1 < line.length && line[i + 1] == '"') {
          buffer.write('"');
          i++;
        } else {
          inQuotes = !inQuotes;
        }
      } else if (!inQuotes && (c == ',' || c == ';' || c == '\t')) {
        cells.add(buffer.toString().trim());
        buffer.clear();
      } else {
        buffer.write(c);
      }
    }
    cells.add(buffer.toString().trim());
    return cells;
  }

  /// Two numbers from CSV cells, tolerating unquoted thousands commas:
  /// `1000,12,500` -> dip 1000, volume 12500; `1,000,12,500` likewise.
  /// Prefers splits where a side is a valid thousands grouping.
  static (double?, double?) _parsePair(List<String> cells) {
    if (cells.length == 2) {
      return (NumberParser.tryParse(cells[0]), NumberParser.tryParse(cells[1]));
    }
    final thousands = RegExp(r'^[+-]?\d{1,3}(,\d{3})+$');
    (double, double)? best;
    var bestScore = -1;
    for (var k = 1; k < cells.length; k++) {
      final left = cells.sublist(0, k).join(',');
      final right = cells.sublist(k).join(',');
      final d = NumberParser.tryParse(left);
      final v = NumberParser.tryParse(right);
      if (d == null || v == null) continue;
      var score = 0;
      if (thousands.hasMatch(right)) score += 2;
      if (thousands.hasMatch(left)) score += 2;
      if (score > bestScore) {
        bestScore = score;
        best = (d, v);
      }
    }
    return best ?? (null, null);
  }

  static String toCsv(List<CalibrationRow> rows) {
    final b = StringBuffer('dip_mm,volume_litres\n');
    for (final r in rows) {
      b.writeln('${_fmt(r.dipMm)},${_fmt(r.volumeLiters)}');
    }
    return b.toString();
  }

  static String _fmt(double v) =>
      v == v.roundToDouble() ? '${v.toInt()}' : '$v';
}
