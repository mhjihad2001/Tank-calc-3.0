import 'engine_exception.dart';

/// One row of a refinery linear temperature-correction coefficient table:
/// for densities (kg/L) at or above [lowerBoundKgL] (and below the next
/// row's bound), volume at 30 °C is
/// `V30 = V - V * coefficient * (T - 30)`.
class DensityCoefficientRow {
  const DensityCoefficientRow(this.lowerBoundKgL, this.coefficient);

  final double lowerBoundKgL;
  final double coefficient;

  Map<String, dynamic> toJson() => {
    'lowerBound': lowerBoundKgL,
    'coefficient': coefficient,
  };

  static DensityCoefficientRow? fromJson(Object? raw) {
    if (raw is Map) {
      final bound = raw['lowerBound'];
      final coeff = raw['coefficient'];
      if (bound is num && coeff is num && bound.isFinite && coeff.isFinite) {
        return DensityCoefficientRow(bound.toDouble(), coeff.toDouble());
      }
    }
    return null;
  }
}

class CoefficientLookup {
  const CoefficientLookup({
    required this.coefficient,
    required this.matchedRow,
    required this.outOfRange,
  });

  final double coefficient;
  final DensityCoefficientRow matchedRow;

  /// True when the density fell outside the table's covered range and
  /// the nearest edge row was used. Surfaced to the operator — the old
  /// app silently used the first row with no indication.
  final bool outOfRange;
}

/// Refinery VCC / VCF30 linear coefficient tables, ported from the old
/// app's `ProductionReportSetup.defaultVccTable/defaultVcf30Table`.
abstract final class CoefficientTable {
  /// VCC table: coefficient by density at 30 °C (kg/L).
  static const List<DensityCoefficientRow> defaultVcc = [
    DensityCoefficientRow(0.627, 0.00152),
    DensityCoefficientRow(0.640, 0.00150),
    DensityCoefficientRow(0.643, 0.00148),
    DensityCoefficientRow(0.644, 0.00146),
    DensityCoefficientRow(0.655, 0.00144),
    DensityCoefficientRow(0.661, 0.00142),
    DensityCoefficientRow(0.665, 0.00140),
    DensityCoefficientRow(0.673, 0.00138),
    DensityCoefficientRow(0.679, 0.00136),
    DensityCoefficientRow(0.687, 0.00134),
    DensityCoefficientRow(0.694, 0.00132),
    DensityCoefficientRow(0.702, 0.00130),
    DensityCoefficientRow(0.708, 0.00128),
    DensityCoefficientRow(0.716, 0.00126),
    DensityCoefficientRow(0.724, 0.00124),
    DensityCoefficientRow(0.732, 0.00122),
    DensityCoefficientRow(0.740, 0.00120),
    DensityCoefficientRow(0.751, 0.00118),
    DensityCoefficientRow(0.759, 0.00116),
    DensityCoefficientRow(0.760, 0.00114),
    DensityCoefficientRow(0.761, 0.00112),
    DensityCoefficientRow(0.763, 0.00110),
    DensityCoefficientRow(0.765, 0.00108),
    DensityCoefficientRow(0.767, 0.00106),
    DensityCoefficientRow(0.769, 0.00104),
    DensityCoefficientRow(0.770, 0.00103),
    DensityCoefficientRow(0.771, 0.00101),
    DensityCoefficientRow(0.773, 0.00099),
    DensityCoefficientRow(0.775, 0.00097),
    DensityCoefficientRow(0.779, 0.00095),
    DensityCoefficientRow(0.788, 0.00093),
    DensityCoefficientRow(0.796, 0.00091),
    DensityCoefficientRow(0.806, 0.00089),
    DensityCoefficientRow(0.816, 0.00087),
    DensityCoefficientRow(0.824, 0.00085),
    DensityCoefficientRow(0.838, 0.00083),
    DensityCoefficientRow(0.855, 0.00081),
    DensityCoefficientRow(0.873, 0.00079),
    DensityCoefficientRow(0.891, 0.00077),
    DensityCoefficientRow(0.909, 0.00076),
    DensityCoefficientRow(0.918, 0.00075),
    DensityCoefficientRow(0.927, 0.00074),
    DensityCoefficientRow(0.938, 0.00073),
    DensityCoefficientRow(0.949, 0.00071),
    DensityCoefficientRow(0.961, 0.00070),
    DensityCoefficientRow(0.971, 0.00069),
    DensityCoefficientRow(0.993, 0.00068),
  ];

  /// VCF30 table: coefficient by density at 15 °C (kg/L).
  static const List<DensityCoefficientRow> defaultVcf30 = [
    DensityCoefficientRow(0.6600, 0.00142),
    DensityCoefficientRow(0.6606, 0.00141),
    DensityCoefficientRow(0.6633, 0.00140),
    DensityCoefficientRow(0.6658, 0.00139),
    DensityCoefficientRow(0.6676, 0.00138),
    DensityCoefficientRow(0.6695, 0.00137),
    DensityCoefficientRow(0.6720, 0.00136),
    DensityCoefficientRow(0.6748, 0.00135),
    DensityCoefficientRow(0.6774, 0.00134),
    DensityCoefficientRow(0.6799, 0.00133),
    DensityCoefficientRow(0.6828, 0.00132),
    DensityCoefficientRow(0.6854, 0.00131),
    DensityCoefficientRow(0.6881, 0.00130),
    DensityCoefficientRow(0.6907, 0.00129),
    DensityCoefficientRow(0.6929, 0.00128),
    DensityCoefficientRow(0.6951, 0.00127),
    DensityCoefficientRow(0.6984, 0.00126),
    DensityCoefficientRow(0.7015, 0.00125),
    DensityCoefficientRow(0.7043, 0.00124),
    DensityCoefficientRow(0.7067, 0.00123),
    DensityCoefficientRow(0.7091, 0.00122),
    DensityCoefficientRow(0.7116, 0.00121),
    DensityCoefficientRow(0.7141, 0.00120),
    DensityCoefficientRow(0.7168, 0.00119),
    DensityCoefficientRow(0.7196, 0.00118),
    DensityCoefficientRow(0.7229, 0.00117),
    DensityCoefficientRow(0.7261, 0.00116),
    DensityCoefficientRow(0.7291, 0.00115),
    DensityCoefficientRow(0.7318, 0.00114),
    DensityCoefficientRow(0.7346, 0.00113),
    DensityCoefficientRow(0.7373, 0.00112),
    DensityCoefficientRow(0.7409, 0.00111),
    DensityCoefficientRow(0.7438, 0.00110),
    DensityCoefficientRow(0.7470, 0.00109),
    DensityCoefficientRow(0.7504, 0.00108),
    DensityCoefficientRow(0.7531, 0.00107),
    DensityCoefficientRow(0.7557, 0.00106),
    DensityCoefficientRow(0.7582, 0.00105),
    DensityCoefficientRow(0.7608, 0.00104),
    DensityCoefficientRow(0.7636, 0.00103),
    DensityCoefficientRow(0.7662, 0.00102),
    DensityCoefficientRow(0.7685, 0.00101),
    DensityCoefficientRow(0.7711, 0.00100),
    DensityCoefficientRow(0.7741, 0.00099),
    DensityCoefficientRow(0.7768, 0.00098),
    DensityCoefficientRow(0.7794, 0.00097),
    DensityCoefficientRow(0.7828, 0.00096),
    DensityCoefficientRow(0.7862, 0.00095),
    DensityCoefficientRow(0.7892, 0.00094),
    DensityCoefficientRow(0.7920, 0.00093),
    DensityCoefficientRow(0.7947, 0.00092),
    DensityCoefficientRow(0.7984, 0.00091),
    DensityCoefficientRow(0.8022, 0.00090),
    DensityCoefficientRow(0.8060, 0.00089),
    DensityCoefficientRow(0.8100, 0.00088),
    DensityCoefficientRow(0.8141, 0.00087),
    DensityCoefficientRow(0.8179, 0.00086),
    DensityCoefficientRow(0.8228, 0.00085),
    DensityCoefficientRow(0.8273, 0.00084),
    DensityCoefficientRow(0.8311, 0.00083),
    DensityCoefficientRow(0.8362, 0.00082),
    DensityCoefficientRow(0.8425, 0.00081),
    DensityCoefficientRow(0.8484, 0.00080),
    DensityCoefficientRow(0.8532, 0.00079),
    DensityCoefficientRow(0.8584, 0.00078),
    DensityCoefficientRow(0.8632, 0.00077),
    DensityCoefficientRow(0.8694, 0.00076),
    DensityCoefficientRow(0.8775, 0.00075),
    DensityCoefficientRow(0.8856, 0.00074),
    DensityCoefficientRow(0.8930, 0.00073),
    DensityCoefficientRow(0.9000, 0.00072),
    DensityCoefficientRow(0.9121, 0.00071),
    DensityCoefficientRow(0.9237, 0.00070),
    DensityCoefficientRow(0.9345, 0.00069),
    DensityCoefficientRow(0.9398, 0.00068),
    DensityCoefficientRow(0.9560, 0.00067),
    DensityCoefficientRow(0.9662, 0.00066),
    DensityCoefficientRow(0.9795, 0.00065),
    DensityCoefficientRow(0.9911, 0.00064),
  ];

  /// Validates a table: non-empty, finite, strictly ascending bounds,
  /// positive coefficients. Returns human-readable problems (empty = ok).
  static List<String> validate(
    List<DensityCoefficientRow> table, {
    String label = 'Coefficient table',
  }) {
    final problems = <String>[];
    if (table.isEmpty) {
      problems.add('$label is empty.');
      return problems;
    }
    for (var i = 0; i < table.length; i++) {
      final row = table[i];
      if (!row.lowerBoundKgL.isFinite || !row.coefficient.isFinite) {
        problems.add('$label row ${i + 1}: values must be finite numbers.');
      }
      if (row.coefficient <= 0) {
        problems.add('$label row ${i + 1}: coefficient must be positive.');
      }
      if (i > 0 && row.lowerBoundKgL <= table[i - 1].lowerBoundKgL) {
        problems.add(
          '$label row ${i + 1}: lower bound ${row.lowerBoundKgL} must be '
          'greater than previous ${table[i - 1].lowerBoundKgL}.',
        );
      }
    }
    return problems;
  }

  /// Finds the coefficient for [densityKgL]: the row with the largest
  /// lower bound <= density. Densities outside the table use the edge
  /// row but are flagged via [CoefficientLookup.outOfRange].
  ///
  /// Throws on an empty/invalid table or non-finite density — the old
  /// code returned a made-up 0.00100 coefficient in those cases.
  static CoefficientLookup find(
    double densityKgL,
    List<DensityCoefficientRow> table, {
    String label = 'Coefficient table',
  }) {
    if (!densityKgL.isFinite || densityKgL <= 0) {
      throw EngineException(
        'invalid_density',
        'Density must be a positive number, got $densityKgL kg/L.',
      );
    }
    final problems = validate(table, label: label);
    if (problems.isNotEmpty) {
      throw EngineException('invalid_coefficient_table', problems.first);
    }
    DensityCoefficientRow? best;
    for (final row in table) {
      if (row.lowerBoundKgL <= densityKgL) best = row;
    }
    if (best == null) {
      return CoefficientLookup(
        coefficient: table.first.coefficient,
        matchedRow: table.first,
        outOfRange: true,
      );
    }
    return CoefficientLookup(
      coefficient: best.coefficient,
      matchedRow: best,
      outOfRange: densityKgL > table.last.lowerBoundKgL + 0.05,
    );
  }

  /// Linear correction to 30 °C: `V30 = V - V * coeff * (T - 30)`.
  /// Temperature is required — no silent 30 °C default.
  static double volumeAt30({
    required double naturalVolume,
    required double tempC,
    required double coefficient,
  }) {
    if (!naturalVolume.isFinite || naturalVolume < 0) {
      throw const EngineException(
        'invalid_volume',
        'Volume must be a non-negative number.',
      );
    }
    if (!tempC.isFinite || tempC < -50 || tempC > 150) {
      throw EngineException(
        'invalid_temperature',
        'Temperature must be between -50 °C and 150 °C, got $tempC.',
      );
    }
    if (!coefficient.isFinite || coefficient <= 0) {
      throw EngineException(
        'invalid_coefficient',
        'Coefficient must be positive, got $coefficient.',
      );
    }
    return naturalVolume - naturalVolume * coefficient * (tempC - 30);
  }
}
