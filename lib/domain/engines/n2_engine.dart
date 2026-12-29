import 'engine_exception.dart';

/// One row of an N2 storage-tank water-column table:
/// water column height (mm) -> N2 volume.
class N2Row {
  const N2Row({required this.heightMm, required this.volume});

  final double heightMm;
  final double volume;
}

class N2Result {
  const N2Result({
    required this.volume,
    required this.breakdown,
    required this.exactMatch,
  });

  final double volume;
  final String breakdown;
  final bool exactMatch;
}

/// N2 water-column interpolation, ported from Calculators.calculateN2Volume
/// with strict validation: NaN height, empty/mismatched tables and
/// out-of-range heights are clear errors (old code could return the
/// last table value or 0 without a usable warning).
abstract final class N2Engine {
  static List<N2Row> validateTable(List<N2Row> rows) {
    if (rows.length < 2) {
      throw const EngineException(
        'n2_table_too_small',
        'N2 table needs at least two rows.',
      );
    }
    final sorted = [...rows]..sort((a, b) => a.heightMm.compareTo(b.heightMm));
    for (var i = 0; i < sorted.length; i++) {
      final row = sorted[i];
      if (!row.heightMm.isFinite || !row.volume.isFinite) {
        throw EngineException(
          'n2_table_not_finite',
          'N2 table row ${i + 1} contains a non-finite value.',
        );
      }
      if (row.heightMm < 0 || row.volume < 0) {
        throw EngineException(
          'n2_table_negative',
          'N2 table row ${i + 1} contains a negative value.',
        );
      }
      if (i > 0) {
        if (row.heightMm == sorted[i - 1].heightMm) {
          throw EngineException(
            'n2_table_duplicate',
            'Duplicate height ${row.heightMm} mm in N2 table.',
          );
        }
        if (row.volume < sorted[i - 1].volume) {
          throw EngineException(
            'n2_table_not_monotonic',
            'N2 volume must not decrease with height (row ${i + 1}).',
          );
        }
      }
    }
    return sorted;
  }

  static N2Result volumeAtHeight(List<N2Row> rows, double heightMm) {
    if (!heightMm.isFinite) {
      throw EngineException(
        'invalid_n2_height',
        'Water column height must be a finite number, got $heightMm mm.',
      );
    }
    final table = validateTable(rows);
    final minH = table.first.heightMm;
    final maxH = table.last.heightMm;
    if (heightMm < minH || heightMm > maxH) {
      throw EngineException(
        'n2_height_out_of_range',
        'Height $heightMm mm is outside the N2 table range '
            '$minH–$maxH mm — not clamped.',
      );
    }
    for (var i = 0; i < table.length; i++) {
      if ((table[i].heightMm - heightMm).abs() < 0.001) {
        return N2Result(
          volume: table[i].volume,
          breakdown: 'Exact table match at ${table[i].heightMm} mm',
          exactMatch: true,
        );
      }
      if (i + 1 < table.length &&
          heightMm > table[i].heightMm &&
          heightMm < table[i + 1].heightMm) {
        final a = table[i];
        final b = table[i + 1];
        final fraction = (heightMm - a.heightMm) / (b.heightMm - a.heightMm);
        return N2Result(
          volume: a.volume + fraction * (b.volume - a.volume),
          breakdown:
              'Interpolated between ${a.heightMm} mm (${a.volume}) '
              'and ${b.heightMm} mm (${b.volume})',
          exactMatch: false,
        );
      }
    }
    // Unreachable given the range check, but never fall through silently.
    throw EngineException(
      'n2_height_out_of_range',
      'Height $heightMm mm could not be located in the N2 table.',
    );
  }
}
