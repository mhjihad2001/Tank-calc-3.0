import 'dart:math' as math;

import 'engine_exception.dart';

/// ASTM D1250-80 table families used by the refinery.
enum VcfTableType {
  table54A('Table 54A (Crude Oil)'),
  table54B('Table 54B (Refined Products)'),
  table54D('Table 54D (Lubricating Oils)');

  const VcfTableType(this.label);
  final String label;
}

/// K0/K1/K2 constants for one density band of an ASTM table.
class VcfBand {
  const VcfBand({
    required this.id,
    required this.tableType,
    required this.bandName,
    required this.minDensity15,
    required this.maxDensity15,
    required this.k0,
    required this.k1,
    required this.k2Offset,
  });

  final String id;
  final VcfTableType tableType;
  final String bandName;

  /// Density-at-15 °C range (kg/m³) this band applies to.
  final double minDensity15;
  final double maxDensity15;
  final double k0;
  final double k1;
  final double k2Offset;

  bool contains(double rho15) => rho15 >= minDensity15 && rho15 <= maxDensity15;

  /// Coefficient of thermal expansion at 15 °C.
  double alpha15(double rho15) => k2Offset + k0 / (rho15 * rho15) + k1 / rho15;
}

class VcfResult {
  const VcfResult({
    required this.vcf,
    required this.alpha15,
    required this.deltaT,
    required this.bandName,
    required this.density15KgM3,
    required this.observedTempC,
  });

  /// Volume correction factor to 15 °C (rounded to 4 dp if requested).
  final double vcf;
  final double alpha15;
  final double deltaT;
  final String bandName;
  final double density15KgM3;
  final double observedTempC;
}

/// ASTM D1250-80 volume correction, ported from the old app's VcfEngine
/// with strict validation: invalid density or temperature is an error,
/// never a silent default (the old code substituted 750 kg/m³ / 25 °C).
abstract final class VcfEngine {
  /// Supported observed-temperature window (°C). Outside this the
  /// exponential approximation is not trusted for custody-style work.
  static const double minTempC = -50;
  static const double maxTempC = 150;

  /// Default ASTM band constants (same values the old app shipped,
  /// exposed so engineers can audit/tune them in a later step).
  static const List<VcfBand> defaultBands = [
    VcfBand(
      id: '54A_CRUDE',
      tableType: VcfTableType.table54A,
      bandName: 'Table 54A (Crude Oil)',
      minDensity15: 653,
      maxDensity15: 1074,
      k0: 613.9723,
      k1: 0,
      k2Offset: 0,
    ),
    VcfBand(
      id: '54B_GASOLINE',
      tableType: VcfTableType.table54B,
      bandName: 'Table 54B - Gasoline Range',
      minDensity15: 653,
      maxDensity15: 770.5,
      k0: 346.4228,
      k1: 0.4388,
      k2Offset: 0,
    ),
    VcfBand(
      id: '54B_TRANSITION',
      tableType: VcfTableType.table54B,
      bandName: 'Table 54B - Transition Range',
      minDensity15: 770.5001,
      maxDensity15: 787.4999,
      k0: 2680.3206,
      k1: 0,
      k2Offset: -0.00336312,
    ),
    VcfBand(
      id: '54B_JET',
      tableType: VcfTableType.table54B,
      bandName: 'Table 54B - Jet / Kerosene',
      minDensity15: 787.5,
      maxDensity15: 838.5,
      k0: 594.5418,
      k1: 0,
      k2Offset: 0,
    ),
    VcfBand(
      id: '54B_FUELOIL',
      tableType: VcfTableType.table54B,
      bandName: 'Table 54B - Fuel Oil / Diesel',
      minDensity15: 838.5001,
      maxDensity15: 1163.5,
      k0: 186.9696,
      k1: 0.4862,
      k2Offset: 0,
    ),
    VcfBand(
      id: '54D_LUBE',
      tableType: VcfTableType.table54D,
      bandName: 'Table 54D (Lubricating Oils)',
      minDensity15: 800,
      maxDensity15: 1163,
      k0: 0,
      k1: 0,
      k2Offset: 0.00045,
    ),
  ];

  /// Normalizes a density entered as kg/L (0.745) or kg/m³ (745) to kg/m³.
  ///
  /// Ambiguous values (e.g. 3.0, 75, 0, NaN) are rejected instead of being
  /// guessed — a kg/L-vs-kg/m³ mix-up is a 1000x error.
  static double normalizeDensityKgM3(double raw) {
    if (!raw.isFinite || raw <= 0) {
      throw EngineException(
        'invalid_density',
        'Density must be a positive number, got $raw.',
      );
    }
    if (raw >= 0.4 && raw <= 1.3) return raw * 1000;
    if (raw >= 400 && raw <= 1300) return raw;
    throw EngineException(
      'invalid_density',
      'Density $raw is ambiguous: enter kg/L (e.g. 0.745) '
          'or kg/m³ (e.g. 745).',
    );
  }

  static void _requireTemp(double tempC) {
    if (!tempC.isFinite || tempC < minTempC || tempC > maxTempC) {
      throw EngineException(
        'invalid_temperature',
        'Temperature must be between $minTempC °C and $maxTempC °C, '
            'got $tempC.',
      );
    }
  }

  /// VCF to 15 °C for [density15] (kg/L or kg/m³) at [observedTempC].
  ///
  /// Throws if the density falls outside every band of [tableType] —
  /// the old code silently used the first band (e.g. gasoline constants
  /// for a 1200 kg/m³ product).
  static VcfResult calculate({
    required double density15,
    required double observedTempC,
    VcfTableType tableType = VcfTableType.table54B,
    bool roundTo4 = true,
    List<VcfBand> bands = defaultBands,
  }) {
    final rho15 = normalizeDensityKgM3(density15);
    _requireTemp(observedTempC);

    final tableBands = bands.where((b) => b.tableType == tableType).toList();
    if (tableBands.isEmpty) {
      throw EngineException(
        'vcf_no_bands',
        'No bands configured for ${tableType.label}.',
      );
    }
    VcfBand? matched;
    for (final band in tableBands) {
      if (band.contains(rho15)) {
        matched = band;
        break;
      }
    }
    if (matched == null) {
      final minD = tableBands.map((b) => b.minDensity15).reduce(math.min);
      final maxD = tableBands.map((b) => b.maxDensity15).reduce(math.max);
      throw EngineException(
        'density_out_of_table_range',
        'Density ${rho15.toStringAsFixed(1)} kg/m³ is outside '
            '${tableType.label} range $minD–$maxD kg/m³.',
      );
    }

    final alpha = matched.alpha15(rho15);
    final deltaT = observedTempC - 15;
    var vcf = math.exp(-alpha * deltaT * (1 + 0.8 * alpha * deltaT));
    if (roundTo4) {
      vcf = (vcf * 10000).round() / 10000;
    }
    if (!vcf.isFinite || vcf <= 0) {
      throw const EngineException(
        'vcf_not_finite',
        'VCF calculation produced an invalid result.',
      );
    }
    return VcfResult(
      vcf: vcf,
      alpha15: alpha,
      deltaT: deltaT,
      bandName: matched.bandName,
      density15KgM3: rho15,
      observedTempC: observedTempC,
    );
  }

  /// Corrects an observed volume to its 15 °C equivalent.
  static double volumeAt15({
    required double observedVolume,
    required double density15,
    required double observedTempC,
    VcfTableType tableType = VcfTableType.table54B,
  }) {
    if (!observedVolume.isFinite || observedVolume < 0) {
      throw EngineException(
        'invalid_volume',
        'Observed volume must be a non-negative number.',
      );
    }
    final result = calculate(
      density15: density15,
      observedTempC: observedTempC,
      tableType: tableType,
    );
    return observedVolume * result.vcf;
  }

  /// Corrects an observed volume to its 30 °C equivalent (refinery basis):
  /// V30 = Vobs × VCF(Tobs) / VCF(30 °C), both unrounded internally.
  static double volumeAt30({
    required double observedVolume,
    required double density15,
    required double observedTempC,
    VcfTableType tableType = VcfTableType.table54B,
  }) {
    if (!observedVolume.isFinite || observedVolume < 0) {
      throw EngineException(
        'invalid_volume',
        'Observed volume must be a non-negative number.',
      );
    }
    final atObserved = calculate(
      density15: density15,
      observedTempC: observedTempC,
      tableType: tableType,
      roundTo4: false,
    );
    final at30 = calculate(
      density15: density15,
      observedTempC: 30,
      tableType: tableType,
      roundTo4: false,
    );
    return observedVolume * atObserved.vcf / at30.vcf;
  }

  /// Density at 30 °C from density at 15 °C (kg/m³ in, kg/m³ out).
  static double density15To30(
    double density15, {
    VcfTableType tableType = VcfTableType.table54B,
  }) {
    final rho15 = normalizeDensityKgM3(density15);
    final vcf30 = calculate(
      density15: rho15,
      observedTempC: 30,
      tableType: tableType,
      roundTo4: false,
    ).vcf;
    return rho15 * vcf30;
  }

  /// Density at 15 °C from density at 30 °C via fixed-point iteration
  /// solving rho30 = rho15 × VCF(rho15, 30 °C).
  static double density30To15(
    double density30, {
    VcfTableType tableType = VcfTableType.table54B,
  }) {
    final rho30 = normalizeDensityKgM3(density30);
    var guess = rho30 / 0.985;
    for (var i = 0; i < 50; i++) {
      final vcf30 = calculate(
        density15: guess,
        observedTempC: 30,
        tableType: tableType,
        roundTo4: false,
      ).vcf;
      final next = rho30 / vcf30;
      if ((next - guess).abs() < 1e-9) return next;
      guess = next;
    }
    throw const EngineException(
      'density_conversion_not_converged',
      'Density 30 °C → 15 °C conversion did not converge.',
    );
  }
}
