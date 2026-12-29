import 'coefficient_table.dart';
import 'engine_exception.dart';
import 'vcf_engine.dart';

/// Which reference temperature the entered density refers to.
enum DensityRefTemp {
  at15('AT_15C', 'Density @15 °C'),
  at30('AT_30C', 'Density @30 °C');

  const DensityRefTemp(this.code, this.label);
  final String code;
  final String label;

  static DensityRefTemp fromCode(String? code) => values.firstWhere(
    (v) => v.code == code,
    orElse: () => DensityRefTemp.at15,
  );
}

/// Temperature-correction method selected for the reported volume.
enum TempCorrectionMethod {
  vcfAstm('VCF_ASTM', 'ASTM VCF'),
  vccTable('VCC_TABLE', 'Refinery VCC table'),
  vcf30Table('VCF30_TABLE', 'Refinery VCF30 table');

  const TempCorrectionMethod(this.code, this.label);
  final String code;
  final String label;

  static TempCorrectionMethod fromCode(String? code) => values.firstWhere(
    (v) => v.code == code,
    orElse: () => TempCorrectionMethod.vcfAstm,
  );
}

/// 30 °C corrected volume computed three ways (ASTM VCF, refinery VCC
/// linear table, refinery VCF30 linear table) with the deviation
/// between methods surfaced, as in the old app's `calculateDual30C`.
class DualCorrectionResult {
  const DualCorrectionResult({
    required this.observedVolume,
    required this.observedTempC,
    required this.density15KgM3,
    required this.density30KgM3,
    required this.volume15Astm,
    required this.volume30Astm,
    required this.volume30Vcc,
    required this.volume30Vcf30,
    required this.vccCoefficient,
    required this.vcf30Coefficient,
    required this.deviationAstmVsVccLiters,
    required this.deviationAstmVsVccPercent,
    required this.selectedMethod,
    required this.selectedVolume30,
    required this.warnings,
  });

  final double observedVolume;
  final double observedTempC;
  final double density15KgM3;
  final double density30KgM3;
  final double volume15Astm;
  final double volume30Astm;
  final double volume30Vcc;
  final double volume30Vcf30;
  final double vccCoefficient;
  final double vcf30Coefficient;

  /// ASTM volume@30 minus VCC volume@30 (litres / percent).
  final double deviationAstmVsVccLiters;
  final double deviationAstmVsVccPercent;

  String get deviationStatus {
    final pct = deviationAstmVsVccPercent.abs();
    if (pct <= 0.05) return 'Tight match (≤0.05%)';
    if (pct <= 0.20) return 'Minor deviation (0.05–0.20%)';
    return 'High deviation (>0.20%)';
  }

  final TempCorrectionMethod selectedMethod;
  final double selectedVolume30;
  final List<String> warnings;

  double volumeFor(TempCorrectionMethod method) => switch (method) {
    TempCorrectionMethod.vcfAstm => volume30Astm,
    TempCorrectionMethod.vccTable => volume30Vcc,
    TempCorrectionMethod.vcf30Table => volume30Vcf30,
  };
}

abstract final class DualCorrection {
  /// Computes all three 30 °C corrections. Density and temperature are
  /// required and validated — missing/invalid values throw instead of
  /// falling back to 750 kg/m³ / 25 °C as the old loss engine did.
  static DualCorrectionResult calculate({
    required double observedVolume,
    required double observedTempC,
    required double density,
    DensityRefTemp densityRefTemp = DensityRefTemp.at15,
    VcfTableType tableType = VcfTableType.table54B,
    List<DensityCoefficientRow> vccTable = CoefficientTable.defaultVcc,
    List<DensityCoefficientRow> vcf30Table = CoefficientTable.defaultVcf30,
    TempCorrectionMethod selectedMethod = TempCorrectionMethod.vcfAstm,
  }) {
    if (!observedVolume.isFinite || observedVolume < 0) {
      throw const EngineException(
        'invalid_volume',
        'Observed volume must be a non-negative number.',
      );
    }
    // VcfEngine validates temperature and density strictly.
    final rhoInput = VcfEngine.normalizeDensityKgM3(density);
    final rho15 = densityRefTemp == DensityRefTemp.at15
        ? rhoInput
        : VcfEngine.density30To15(rhoInput, tableType: tableType);
    final rho30 = densityRefTemp == DensityRefTemp.at30
        ? rhoInput
        : VcfEngine.density15To30(rho15, tableType: tableType);

    final warnings = <String>[];
    final vol15 = VcfEngine.volumeAt15(
      observedVolume: observedVolume,
      density15: rho15,
      observedTempC: observedTempC,
      tableType: tableType,
    );
    final vol30Astm = VcfEngine.volumeAt30(
      observedVolume: observedVolume,
      density15: rho15,
      observedTempC: observedTempC,
      tableType: tableType,
    );

    final vcc = CoefficientTable.find(
      rho30 / 1000,
      vccTable,
      label: 'VCC table',
    );
    if (vcc.outOfRange) {
      warnings.add(
        'Density @30 ${(rho30 / 1000).toStringAsFixed(4)} kg/L is outside '
        'the VCC table range; edge coefficient used.',
      );
    }
    final vol30Vcc = CoefficientTable.volumeAt30(
      naturalVolume: observedVolume,
      tempC: observedTempC,
      coefficient: vcc.coefficient,
    );

    final vcf30 = CoefficientTable.find(
      rho15 / 1000,
      vcf30Table,
      label: 'VCF30 table',
    );
    if (vcf30.outOfRange) {
      warnings.add(
        'Density @15 ${(rho15 / 1000).toStringAsFixed(4)} kg/L is outside '
        'the VCF30 table range; edge coefficient used.',
      );
    }
    final vol30Vcf30 = CoefficientTable.volumeAt30(
      naturalVolume: observedVolume,
      tempC: observedTempC,
      coefficient: vcf30.coefficient,
    );

    final diff = vol30Astm - vol30Vcc;
    final denom = [
      vol30Astm.abs(),
      vol30Vcc.abs(),
      1.0,
    ].reduce((a, b) => a > b ? a : b);
    final devPct = observedVolume == 0 ? 0.0 : diff.abs() / denom * 100;

    final result = DualCorrectionResult(
      observedVolume: observedVolume,
      observedTempC: observedTempC,
      density15KgM3: rho15,
      density30KgM3: rho30,
      volume15Astm: vol15,
      volume30Astm: vol30Astm,
      volume30Vcc: vol30Vcc,
      volume30Vcf30: vol30Vcf30,
      vccCoefficient: vcc.coefficient,
      vcf30Coefficient: vcf30.coefficient,
      deviationAstmVsVccLiters: diff,
      deviationAstmVsVccPercent: devPct,
      selectedMethod: selectedMethod,
      selectedVolume30: 0,
      warnings: warnings,
    );
    return DualCorrectionResult(
      observedVolume: result.observedVolume,
      observedTempC: result.observedTempC,
      density15KgM3: result.density15KgM3,
      density30KgM3: result.density30KgM3,
      volume15Astm: result.volume15Astm,
      volume30Astm: result.volume30Astm,
      volume30Vcc: result.volume30Vcc,
      volume30Vcf30: result.volume30Vcf30,
      vccCoefficient: result.vccCoefficient,
      vcf30Coefficient: result.vcf30Coefficient,
      deviationAstmVsVccLiters: result.deviationAstmVsVccLiters,
      deviationAstmVsVccPercent: result.deviationAstmVsVccPercent,
      selectedMethod: selectedMethod,
      selectedVolume30: result.volumeFor(selectedMethod),
      warnings: warnings,
    );
  }
}
