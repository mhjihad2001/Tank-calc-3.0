import 'engine_exception.dart';

/// One row of a tank calibration (strapping) table.
class CalibrationRow {
  const CalibrationRow({required this.dipMm, required this.volumeLiters});

  final double dipMm;
  final double volumeLiters;

  @override
  bool operator ==(Object other) =>
      other is CalibrationRow &&
      other.dipMm == dipMm &&
      other.volumeLiters == volumeLiters;

  @override
  int get hashCode => Object.hash(dipMm, volumeLiters);

  @override
  String toString() => 'CalibrationRow($dipMm mm, $volumeLiters L)';
}

/// A validated calibration table with linear interpolation.
///
/// Validation is strict on purpose (the old app silently clamped and
/// served stale cached tables):
/// * at least two rows;
/// * every value finite, dip and volume non-negative;
/// * dip strictly increasing (duplicates/unsorted rows are rejected);
/// * volume strictly increasing (required for a well-defined inverse).
///
/// Lookups outside the table throw [EngineException] instead of clamping.
/// There is no cache: results always reflect the rows passed in.
class CalibrationTable {
  CalibrationTable(List<CalibrationRow> rows) : rows = List.unmodifiable(rows) {
    if (rows.length < 2) {
      throw const EngineException(
        'calibration_too_small',
        'Calibration table needs at least two rows.',
      );
    }
    for (var i = 0; i < rows.length; i++) {
      final row = rows[i];
      if (!row.dipMm.isFinite || !row.volumeLiters.isFinite) {
        throw EngineException(
          'calibration_not_finite',
          'Calibration row ${i + 1} contains a non-finite value.',
        );
      }
      if (row.dipMm < 0 || row.volumeLiters < 0) {
        throw EngineException(
          'calibration_negative',
          'Calibration row ${i + 1} contains a negative value.',
        );
      }
      if (i > 0) {
        final prev = rows[i - 1];
        if (row.dipMm == prev.dipMm) {
          throw EngineException(
            'calibration_duplicate_dip',
            'Duplicate dip ${row.dipMm} mm in calibration table.',
          );
        }
        if (row.dipMm < prev.dipMm) {
          throw EngineException(
            'calibration_unsorted',
            'Calibration rows must be sorted by dip ascending '
                '(row ${i + 1} breaks the order).',
          );
        }
        if (row.volumeLiters <= prev.volumeLiters) {
          throw EngineException(
            'calibration_volume_not_increasing',
            'Calibration volume must increase with dip '
                '(row ${i + 1} does not).',
          );
        }
      }
    }
  }

  final List<CalibrationRow> rows;

  double get minDipMm => rows.first.dipMm;
  double get maxDipMm => rows.last.dipMm;
  double get minVolumeLiters => rows.first.volumeLiters;
  double get maxVolumeLiters => rows.last.volumeLiters;

  /// Volume (litres) at [dipMm], linearly interpolated between rows.
  double volumeAtDip(double dipMm) {
    _requireFinite(dipMm, 'Dip');
    if (dipMm < minDipMm || dipMm > maxDipMm) {
      throw EngineException(
        'dip_out_of_range',
        'Dip $dipMm mm is outside the calibration range '
            '$minDipMm–$maxDipMm mm.',
      );
    }
    final i = _segmentIndex(dipMm, (r) => r.dipMm);
    final a = rows[i];
    final b = rows[i + 1];
    if (dipMm == a.dipMm) return a.volumeLiters;
    if (dipMm == b.dipMm) return b.volumeLiters;
    final fraction = (dipMm - a.dipMm) / (b.dipMm - a.dipMm);
    return a.volumeLiters + fraction * (b.volumeLiters - a.volumeLiters);
  }

  /// Dip (mm) needed for [volumeLiters]; exact inverse of [volumeAtDip].
  double dipAtVolume(double volumeLiters) {
    _requireFinite(volumeLiters, 'Volume');
    if (volumeLiters < minVolumeLiters || volumeLiters > maxVolumeLiters) {
      throw EngineException(
        'volume_out_of_range',
        'Volume $volumeLiters L is outside the calibration range '
            '$minVolumeLiters–$maxVolumeLiters L.',
      );
    }
    final i = _segmentIndex(volumeLiters, (r) => r.volumeLiters);
    final a = rows[i];
    final b = rows[i + 1];
    if (volumeLiters == a.volumeLiters) return a.dipMm;
    if (volumeLiters == b.volumeLiters) return b.dipMm;
    final fraction =
        (volumeLiters - a.volumeLiters) / (b.volumeLiters - a.volumeLiters);
    return a.dipMm + fraction * (b.dipMm - a.dipMm);
  }

  /// Ullage (empty space, litres) above the liquid at [dipMm], measured
  /// against the top of the calibration table — never an invented capacity.
  double ullageAtDip(double dipMm) => maxVolumeLiters - volumeAtDip(dipMm);

  int _segmentIndex(double value, double Function(CalibrationRow) key) {
    // Binary search for the last row whose key is <= value.
    var lo = 0;
    var hi = rows.length - 1;
    while (lo < hi) {
      final mid = (lo + hi + 1) ~/ 2;
      if (key(rows[mid]) <= value) {
        lo = mid;
      } else {
        hi = mid - 1;
      }
    }
    // value == max key lands on the last row; step back one segment.
    return lo == rows.length - 1 ? lo - 1 : lo;
  }

  void _requireFinite(double value, String label) {
    if (!value.isFinite) {
      throw EngineException('not_finite', '$label must be a finite number.');
    }
  }
}
