import 'engine_exception.dart';

enum PressureUnit {
  kgCm2G('KG_CM2_G', 'kg/cm² g'),
  barG('BAR_G', 'bar g'),
  psig('PSIG', 'psig');

  const PressureUnit(this.code, this.label);
  final String code;
  final String label;

  static PressureUnit fromCode(String? code) =>
      values.firstWhere((v) => v.code == code, orElse: () => PressureUnit.barG);
}

/// CRU (catalytic reforming unit) lookup tables, defaults ported from
/// the old CruWaitModels. Editable copies are stored in the DB.
class CruLookupTables {
  const CruLookupTables({
    this.fig16WhsvX = const [
      0.8,
      0.9,
      1.0,
      1.1,
      1.2,
      1.3,
      1.4,
      1.5,
      1.6,
      1.7,
      1.8,
      1.9,
      2.0,
      2.1,
      2.2,
      2.3,
      2.4,
      2.5,
      2.6,
      2.7,
      2.8,
      2.9,
      3.0,
      3.1,
      3.2,
    ],
    this.fig16WhsvY = const [
      -15.6,
      -14.0,
      -12.5,
      -11.0,
      -9.6,
      -8.2,
      -6.8,
      -5.6,
      -4.4,
      -3.2,
      -2.1,
      -1.0,
      0.0,
      1.0,
      2.0,
      2.9,
      3.8,
      4.6,
      5.4,
      6.2,
      6.9,
      7.5,
      8.1,
      8.7,
      9.3,
    ],
    this.fig17PressureX = const [
      10,
      11,
      12,
      13,
      14,
      15,
      16,
      17,
      18,
      19,
      20,
      21,
      22,
      23,
      24,
      25,
      26,
      27,
      28,
      29,
      30,
      31,
      32,
      33,
      34,
      35,
    ],
    this.fig17PressureY = const [
      -7.1,
      -6.2,
      -5.4,
      -4.6,
      -3.8,
      -3.1,
      -2.4,
      -1.7,
      -1.1,
      -0.5,
      0.0,
      0.5,
      1.0,
      1.5,
      1.9,
      2.4,
      2.8,
      3.3,
      3.7,
      4.2,
      4.6,
      5.1,
      5.6,
      6.1,
      6.7,
      7.2,
    ],
    this.fig18RonX = const [
      90,
      90.5,
      91,
      91.5,
      92,
      92.5,
      93,
      93.5,
      94,
      94.5,
      95,
      95.5,
      96,
      96.5,
      97,
      97.5,
      98,
      98.5,
      99,
      99.5,
      100,
      100.5,
      101,
      101.5,
      102,
    ],
    this.fig18RonY = const [
      -16.5,
      -15.3,
      -14.3,
      -13.4,
      -12.4,
      -11.5,
      -10.5,
      -9.4,
      -8.4,
      -7.4,
      -6.3,
      -5.2,
      -4.2,
      -3.1,
      -2.0,
      -1.0,
      0.2,
      1.4,
      2.7,
      4.1,
      5.6,
      7.1,
      8.8,
      10.5,
      12.2,
    ],
    this.fig19AnX = const [
      24,
      25,
      26,
      27,
      28,
      29,
      30,
      31,
      32,
      33,
      34,
      35,
      36,
      37,
      38,
      39,
      40,
      41,
      42,
      43,
      44,
      45,
      46,
      47,
      48,
      49,
      50,
    ],
    this.fig19AnY = const [
      9.5,
      8.7,
      7.9,
      7.1,
      6.3,
      5.5,
      4.7,
      3.9,
      3.1,
      2.3,
      1.5,
      0.7,
      -0.1,
      -0.8,
      -1.6,
      -2.5,
      -3.3,
      -4.1,
      -4.9,
      -5.7,
      -6.5,
      -7.3,
      -8.1,
      -8.9,
      -9.7,
      -10.5,
      -11.3,
    ],
    this.fig20MabpX = const [
      100,
      102,
      104,
      106,
      108,
      110,
      112,
      114,
      116,
      118,
      120,
      122,
      124,
      126,
      128,
      130,
      132,
      134,
      136,
      138,
      140,
      142,
      144,
      146,
      148,
      150,
    ],
    this.fig20MabpY = const [
      4.6,
      4.4,
      4.2,
      3.9,
      3.6,
      3.3,
      2.9,
      2.6,
      2.2,
      1.8,
      1.3,
      0.9,
      0.4,
      -0.1,
      -0.7,
      -1.3,
      -1.9,
      -2.5,
      -3.1,
      -3.8,
      -4.4,
      -5.1,
      -5.8,
      -6.6,
      -7.4,
      -8.3,
    ],
    this.fig22RonX = const [
      92,
      92.5,
      93,
      93.5,
      94,
      94.5,
      95,
      95.5,
      96,
      96.5,
      97,
      97.5,
      98,
      98.5,
      99,
      99.5,
      100,
      100.5,
      101,
      101.5,
      102,
    ],
    this.fig22An25 = const [
      494.6,
      495.5,
      496.5,
      497.5,
      498.5,
      499.6,
      500.7,
      501.8,
      502.9,
      504.0,
      505.1,
      506.2,
      507.4,
      508.6,
      509.8,
      511.1,
      512.4,
      513.8,
      515.3,
      516.9,
      518.6,
    ],
    this.fig22An35 = const [
      489.5,
      490.4,
      491.4,
      492.4,
      493.4,
      494.4,
      495.4,
      496.5,
      497.6,
      498.7,
      499.8,
      500.9,
      502.1,
      503.4,
      504.7,
      506.0,
      507.4,
      508.8,
      510.3,
      511.8,
      513.4,
    ],
    this.fig22An45 = const [
      483.3,
      484.2,
      485.2,
      486.2,
      487.2,
      488.3,
      489.3,
      490.4,
      491.6,
      492.7,
      493.8,
      495.0,
      496.2,
      497.4,
      498.7,
      500.0,
      501.4,
      502.8,
      504.2,
      505.7,
      507.3,
    ],
    this.fig22An55 = const [
      477.7,
      478.4,
      479.2,
      480.1,
      481.0,
      482.0,
      483.0,
      484.0,
      485.1,
      486.2,
      487.3,
      488.5,
      489.7,
      490.9,
      492.2,
      493.5,
      494.9,
      496.4,
      498.0,
      499.7,
      501.5,
    ],
    this.refWhsv = 2.0,
    this.refPressureBarG = 13.5,
    this.refMabp = 125.6,
  });

  final List<double> fig16WhsvX;
  final List<double> fig16WhsvY;
  final List<double> fig17PressureX;
  final List<double> fig17PressureY;
  final List<double> fig18RonX;
  final List<double> fig18RonY;
  final List<double> fig19AnX;
  final List<double> fig19AnY;
  final List<double> fig20MabpX;
  final List<double> fig20MabpY;
  final List<double> fig22RonX;
  final List<double> fig22An25;
  final List<double> fig22An35;
  final List<double> fig22An45;
  final List<double> fig22An55;
  final double refWhsv;
  final double refPressureBarG;
  final double refMabp;

  Map<String, dynamic> toJson() => {
    'fig16WhsvX': fig16WhsvX,
    'fig16WhsvY': fig16WhsvY,
    'fig17PressureX': fig17PressureX,
    'fig17PressureY': fig17PressureY,
    'fig18RonX': fig18RonX,
    'fig18RonY': fig18RonY,
    'fig19AnX': fig19AnX,
    'fig19AnY': fig19AnY,
    'fig20MabpX': fig20MabpX,
    'fig20MabpY': fig20MabpY,
    'fig22RonX': fig22RonX,
    'fig22An25': fig22An25,
    'fig22An35': fig22An35,
    'fig22An45': fig22An45,
    'fig22An55': fig22An55,
    'refWhsv': refWhsv,
    'refPressureBarG': refPressureBarG,
    'refMabp': refMabp,
  };

  static CruLookupTables fromJson(Map<String, dynamic> json) {
    List<double> list(String key, List<double> fallback) {
      final raw = json[key];
      if (raw is List) {
        final values = [
          for (final v in raw)
            if (v is num && v.isFinite) v.toDouble(),
        ];
        if (values.length == raw.length && values.isNotEmpty) return values;
      }
      return fallback;
    }

    const d = CruLookupTables();
    double num_(String key, double fallback) {
      final raw = json[key];
      return raw is num && raw.isFinite ? raw.toDouble() : fallback;
    }

    return CruLookupTables(
      fig16WhsvX: list('fig16WhsvX', d.fig16WhsvX),
      fig16WhsvY: list('fig16WhsvY', d.fig16WhsvY),
      fig17PressureX: list('fig17PressureX', d.fig17PressureX),
      fig17PressureY: list('fig17PressureY', d.fig17PressureY),
      fig18RonX: list('fig18RonX', d.fig18RonX),
      fig18RonY: list('fig18RonY', d.fig18RonY),
      fig19AnX: list('fig19AnX', d.fig19AnX),
      fig19AnY: list('fig19AnY', d.fig19AnY),
      fig20MabpX: list('fig20MabpX', d.fig20MabpX),
      fig20MabpY: list('fig20MabpY', d.fig20MabpY),
      fig22RonX: list('fig22RonX', d.fig22RonX),
      fig22An25: list('fig22An25', d.fig22An25),
      fig22An35: list('fig22An35', d.fig22An35),
      fig22An45: list('fig22An45', d.fig22An45),
      fig22An55: list('fig22An55', d.fig22An55),
      refWhsv: num_('refWhsv', d.refWhsv),
      refPressureBarG: num_('refPressureBarG', d.refPressureBarG),
      refMabp: num_('refMabp', d.refMabp),
    );
  }
}

class CruBedInput {
  const CruBedInput({
    required this.name,
    required this.catalystWeightTonnes,
    required this.inletTempC,
    required this.outletTempC,
  });

  final String name;
  final double catalystWeightTonnes;
  final double inletTempC;
  final double outletTempC;
}

class SorResult {
  const SorResult({
    required this.sorWaitBase,
    required this.pressureCorrection,
    required this.whsvCorrection,
    required this.mabpCorrection,
    required this.correctedSorWait,
    required this.activityLoss,
    required this.warnings,
  });

  final double sorWaitBase;
  final double pressureCorrection;
  final double whsvCorrection;
  final double mabpCorrection;
  final double correctedSorWait;

  /// actual WAIT - corrected SOR WAIT (positive = activity lost).
  final double activityLoss;
  final List<String> warnings;
}

class ChangeEstimatorResult {
  const ChangeEstimatorResult({
    required this.whsvDelta,
    required this.pressureDelta,
    required this.ronDelta,
    required this.anDelta,
    required this.mabpDelta,
    required this.totalWaitDelta,
    required this.targetWait,
    required this.warnings,
  });

  final double whsvDelta;
  final double pressureDelta;
  final double ronDelta;
  final double anDelta;
  final double mabpDelta;
  final double totalWaitDelta;
  final double? targetWait;
  final List<String> warnings;
}

enum FeedRateUnit {
  tonnesPerHour('t/h'),
  kgPerHour('kg/h'),
  m3PerHour('m³/h'),
  bblPerHour('bbl/h');

  const FeedRateUnit(this.label);
  final String label;
}

/// CRU WAIT / SOR activity / change estimator, ported from CruEngine
/// with strict table validation: empty or mismatched tables throw a
/// clear error (old code returned 0.0 or indexed past the end), and
/// out-of-chart values are clamped only with an explicit warning.
abstract final class CruEngine {
  static const double bblToM3 = 0.158987295;

  static double pressureToKgCm2(double value, PressureUnit unit) {
    if (!value.isFinite) {
      throw const EngineException(
        'invalid_pressure',
        'Pressure must be a finite number.',
      );
    }
    return switch (unit) {
      PressureUnit.kgCm2G => value,
      PressureUnit.barG => value * 1.0197162129779282,
      PressureUnit.psig => value * 0.070306957964,
    };
  }

  static double pressureFromKgCm2(double valueKgCm2, PressureUnit unit) {
    if (!valueKgCm2.isFinite) {
      throw const EngineException(
        'invalid_pressure',
        'Pressure must be a finite number.',
      );
    }
    return switch (unit) {
      PressureUnit.kgCm2G => valueKgCm2,
      PressureUnit.barG => valueKgCm2 / 1.0197162129779282,
      PressureUnit.psig => valueKgCm2 / 0.070306957964,
    };
  }

  /// Linear interpolation on a chart table. Returns the value and
  /// whether [x] was outside the chart range (clamped to the edge).
  static ({double value, bool outOfRange}) interpolate(
    double x,
    List<double> xs,
    List<double> ys, {
    String label = 'CRU table',
  }) {
    if (xs.isEmpty || ys.isEmpty) {
      throw EngineException('cru_table_empty', '$label is empty.');
    }
    if (xs.length != ys.length) {
      throw EngineException(
        'cru_table_mismatch',
        '$label has ${xs.length} x values but ${ys.length} y values.',
      );
    }
    if (!x.isFinite) {
      throw EngineException(
        'invalid_cru_input',
        '$label input must be a finite number, got $x.',
      );
    }
    for (var i = 0; i < xs.length; i++) {
      if (!xs[i].isFinite || !ys[i].isFinite) {
        throw EngineException(
          'cru_table_not_finite',
          '$label row ${i + 1} contains a non-finite value.',
        );
      }
      if (i > 0 && xs[i] <= xs[i - 1]) {
        throw EngineException(
          'cru_table_unsorted',
          '$label x values must be strictly increasing '
              '(row ${i + 1} breaks the order).',
        );
      }
    }
    if (xs.length == 1) return (value: ys.single, outOfRange: x != xs.single);
    final outOfRange = x < xs.first || x > xs.last;
    final clamped = x.clamp(xs.first, xs.last).toDouble();
    for (var i = 0; i < xs.length - 1; i++) {
      if (clamped >= xs[i] && clamped <= xs[i + 1]) {
        final fraction = (clamped - xs[i]) / (xs[i + 1] - xs[i]);
        return (
          value: ys[i] + fraction * (ys[i + 1] - ys[i]),
          outOfRange: outOfRange,
        );
      }
    }
    return (value: ys.last, outOfRange: outOfRange);
  }

  /// Fig 22 SOR WAIT base from RON and A+0.85N (vol %).
  static ({double value, bool outOfRange}) fig22SorWait(
    double ron,
    double an,
    CruLookupTables tables,
  ) {
    if (!an.isFinite) {
      throw const EngineException(
        'invalid_cru_input',
        'A+0.85N must be a finite number.',
      );
    }
    final y25 = interpolate(
      ron,
      tables.fig22RonX,
      tables.fig22An25,
      label: 'Fig 22 (A+0.85N=25)',
    );
    final y35 = interpolate(
      ron,
      tables.fig22RonX,
      tables.fig22An35,
      label: 'Fig 22 (A+0.85N=35)',
    );
    final y45 = interpolate(
      ron,
      tables.fig22RonX,
      tables.fig22An45,
      label: 'Fig 22 (A+0.85N=45)',
    );
    final y55 = interpolate(
      ron,
      tables.fig22RonX,
      tables.fig22An55,
      label: 'Fig 22 (A+0.85N=55)',
    );
    final anClamped = an < 25 || an > 55;
    final anEff = an.clamp(25, 55).toDouble();
    final value = switch (anEff) {
      <= 35 => y25.value + (anEff - 25) / 10 * (y35.value - y25.value),
      <= 45 => y35.value + (anEff - 35) / 10 * (y45.value - y35.value),
      _ => y45.value + (anEff - 45) / 10 * (y55.value - y45.value),
    };
    return (
      value: value,
      outOfRange: anClamped || y25.outOfRange || y35.outOfRange,
    );
  }

  static SorResult sorWaitAndActivity({
    required double ron,
    required double an,
    required double pressure,
    required PressureUnit pressureUnit,
    required double whsv,
    required double mabp,
    required double actualWait,
    CruLookupTables tables = const CruLookupTables(),
  }) {
    if (!actualWait.isFinite) {
      throw const EngineException(
        'invalid_cru_input',
        'Actual WAIT must be a finite number.',
      );
    }
    final warnings = <String>[];
    final base = fig22SorWait(ron, an, tables);
    if (base.outOfRange) {
      warnings.add('RON/A+0.85N outside Fig 22 chart range (clamped).');
    }
    final pressureKg = pressureToKgCm2(pressure, pressureUnit);
    final refPressureKg = pressureToKgCm2(
      tables.refPressureBarG,
      PressureUnit.barG,
    );
    final f17 = interpolate(
      pressureKg,
      tables.fig17PressureX,
      tables.fig17PressureY,
      label: 'Fig 17 pressure',
    );
    final f17Ref = interpolate(
      refPressureKg,
      tables.fig17PressureX,
      tables.fig17PressureY,
      label: 'Fig 17 pressure',
    );
    if (f17.outOfRange) warnings.add('Pressure outside Fig 17 chart range.');
    final f16 = interpolate(
      whsv,
      tables.fig16WhsvX,
      tables.fig16WhsvY,
      label: 'Fig 16 WHSV',
    );
    final f16Ref = interpolate(
      tables.refWhsv,
      tables.fig16WhsvX,
      tables.fig16WhsvY,
      label: 'Fig 16 WHSV',
    );
    if (f16.outOfRange) warnings.add('WHSV outside Fig 16 chart range.');
    final f20 = interpolate(
      mabp,
      tables.fig20MabpX,
      tables.fig20MabpY,
      label: 'Fig 20 MABP',
    );
    final f20Ref = interpolate(
      tables.refMabp,
      tables.fig20MabpX,
      tables.fig20MabpY,
      label: 'Fig 20 MABP',
    );
    if (f20.outOfRange) warnings.add('MABP outside Fig 20 chart range.');

    final pressCorr = f17.value - f17Ref.value;
    final whsvCorr = f16.value - f16Ref.value;
    final mabpCorr = f20.value - f20Ref.value;
    final corrected = base.value + pressCorr + whsvCorr + mabpCorr;
    return SorResult(
      sorWaitBase: base.value,
      pressureCorrection: pressCorr,
      whsvCorrection: whsvCorr,
      mabpCorrection: mabpCorr,
      correctedSorWait: corrected,
      activityLoss: actualWait - corrected,
      warnings: warnings,
    );
  }

  static ChangeEstimatorResult changeEstimator({
    required double baseWhsv,
    required double newWhsv,
    required double basePressure,
    required double newPressure,
    required PressureUnit pressureUnit,
    required double baseRon,
    required double newRon,
    required double baseAn,
    required double newAn,
    required double baseMabp,
    required double newMabp,
    double? currentWait,
    CruLookupTables tables = const CruLookupTables(),
  }) {
    final warnings = <String>[];
    double delta(
      double base,
      double next,
      List<double> xs,
      List<double> ys,
      String label,
    ) {
      final b = interpolate(base, xs, ys, label: label);
      final n = interpolate(next, xs, ys, label: label);
      if (b.outOfRange || n.outOfRange) {
        warnings.add('$label input outside chart range (clamped).');
      }
      return n.value - b.value;
    }

    final whsvDelta = delta(
      baseWhsv,
      newWhsv,
      tables.fig16WhsvX,
      tables.fig16WhsvY,
      'Fig 16 WHSV',
    );
    final pressureDelta = delta(
      pressureToKgCm2(basePressure, pressureUnit),
      pressureToKgCm2(newPressure, pressureUnit),
      tables.fig17PressureX,
      tables.fig17PressureY,
      'Fig 17 pressure',
    );
    final ronDelta = delta(
      baseRon,
      newRon,
      tables.fig18RonX,
      tables.fig18RonY,
      'Fig 18 RON',
    );
    final anDelta = delta(
      baseAn,
      newAn,
      tables.fig19AnX,
      tables.fig19AnY,
      'Fig 19 A+0.85N',
    );
    final mabpDelta = delta(
      baseMabp,
      newMabp,
      tables.fig20MabpX,
      tables.fig20MabpY,
      'Fig 20 MABP',
    );
    final total = whsvDelta + pressureDelta + ronDelta + anDelta + mabpDelta;
    return ChangeEstimatorResult(
      whsvDelta: whsvDelta,
      pressureDelta: pressureDelta,
      ronDelta: ronDelta,
      anDelta: anDelta,
      mabpDelta: mabpDelta,
      totalWaitDelta: total,
      targetWait: currentWait == null ? null : currentWait + total,
      warnings: warnings,
    );
  }

  static void _validateBeds(List<CruBedInput> beds) {
    if (beds.isEmpty) {
      throw const EngineException(
        'cru_no_beds',
        'At least one reactor bed is required.',
      );
    }
    var totalWeight = 0.0;
    for (final bed in beds) {
      if (!bed.catalystWeightTonnes.isFinite ||
          bed.catalystWeightTonnes < 0 ||
          !bed.inletTempC.isFinite ||
          !bed.outletTempC.isFinite) {
        throw EngineException(
          'invalid_cru_bed',
          'Bed "${bed.name}": weight and temperatures must be finite, '
              'weight non-negative.',
        );
      }
      totalWeight += bed.catalystWeightTonnes;
    }
    if (totalWeight <= 0) {
      throw const EngineException(
        'cru_no_catalyst',
        'Total catalyst weight must be positive — WAIT is undefined, '
            'not zero.',
      );
    }
  }

  /// Weighted average inlet temperature.
  static double wait(List<CruBedInput> beds) {
    _validateBeds(beds);
    final totalWeight = beds.fold(0.0, (s, b) => s + b.catalystWeightTonnes);
    return beds.fold(0.0, (s, b) => s + b.catalystWeightTonnes * b.inletTempC) /
        totalWeight;
  }

  /// Weighted average bed temperature.
  static double wabt(List<CruBedInput> beds) {
    _validateBeds(beds);
    final totalWeight = beds.fold(0.0, (s, b) => s + b.catalystWeightTonnes);
    return beds.fold(
          0.0,
          (s, b) =>
              s + b.catalystWeightTonnes * (b.inletTempC + b.outletTempC) / 2,
        ) /
        totalWeight;
  }

  /// Normalizes specific gravity entered as 0.75 or as density
  /// 750 kg/m³. The old code used the raw value, so 750 gave a
  /// 1000x feed rate.
  static double normalizeSg(double raw) {
    if (!raw.isFinite || raw <= 0) {
      throw EngineException(
        'invalid_sg',
        'Specific gravity must be positive, got $raw.',
      );
    }
    if (raw >= 0.4 && raw <= 1.3) return raw;
    if (raw >= 400 && raw <= 1300) return raw / 1000;
    throw EngineException(
      'invalid_sg',
      'Specific gravity $raw is ambiguous: enter SG (e.g. 0.75) '
          'or density kg/m³ (e.g. 750).',
    );
  }

  static double sgFromApi(double api) {
    if (!api.isFinite || api + 131.5 <= 0) {
      throw EngineException('invalid_api', 'API gravity $api is invalid.');
    }
    return 141.5 / (api + 131.5);
  }

  /// WHSV (hr⁻¹) = feed tonnes/hr / catalyst tonnes.
  static double whsv({
    required double feedRate,
    required FeedRateUnit feedUnit,
    required double specificGravity,
    required double catalystTonnes,
  }) {
    if (!feedRate.isFinite || feedRate < 0) {
      throw const EngineException(
        'invalid_feed_rate',
        'Feed rate must be non-negative.',
      );
    }
    if (!catalystTonnes.isFinite || catalystTonnes <= 0) {
      throw const EngineException(
        'cru_no_catalyst',
        'Catalyst weight must be positive tonnes.',
      );
    }
    final sg = normalizeSg(specificGravity);
    final tonnesPerHour = switch (feedUnit) {
      FeedRateUnit.tonnesPerHour => feedRate,
      FeedRateUnit.kgPerHour => feedRate / 1000,
      FeedRateUnit.m3PerHour => feedRate * sg,
      FeedRateUnit.bblPerHour => feedRate * bblToM3 * sg,
    };
    return tonnesPerHour / catalystTonnes;
  }

  /// Mean average boiling point: (T10 + 2*T50 + T90) / 4.
  static double mabp(double t10, double t50, double t90) {
    for (final t in [t10, t50, t90]) {
      if (!t.isFinite) {
        throw const EngineException(
          'invalid_mabp',
          'Distillation temperatures must be finite.',
        );
      }
    }
    return (t10 + 2 * t50 + t90) / 4;
  }

  /// H2/HC mol ratio. Feed molecular weight is explicit (old overload
  /// silently assumed 100).
  static double h2HcRatio({
    required double recycleGasNm3PerHour,
    required double h2PurityVolPercent,
    required double feedKgPerHour,
    required double feedMolecularWeight,
  }) {
    if (!recycleGasNm3PerHour.isFinite || recycleGasNm3PerHour < 0) {
      throw const EngineException(
        'invalid_h2hc',
        'Recycle gas rate must be non-negative Nm³/h.',
      );
    }
    if (!h2PurityVolPercent.isFinite ||
        h2PurityVolPercent < 0 ||
        h2PurityVolPercent > 100) {
      throw const EngineException(
        'invalid_h2hc',
        'H2 purity must be 0–100 vol%.',
      );
    }
    if (!feedKgPerHour.isFinite || feedKgPerHour <= 0) {
      throw const EngineException(
        'invalid_h2hc',
        'Feed rate must be positive kg/h.',
      );
    }
    if (!feedMolecularWeight.isFinite || feedMolecularWeight <= 0) {
      throw const EngineException(
        'invalid_h2hc',
        'Feed molecular weight must be positive.',
      );
    }
    final molH2 =
        recycleGasNm3PerHour / 22.414 * (h2PurityVolPercent / 100) * 1000;
    final molHc = feedKgPerHour / feedMolecularWeight * 1000;
    return molH2 / molHc;
  }
}
