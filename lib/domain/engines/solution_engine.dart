import 'engine_exception.dart';
import 'injection_engine.dart';

/// Whether solution strength is expressed by volume or by weight.
/// The two are NOT interchangeable when densities differ — the old
/// dead `calculateSolutionBatch` mixed them (volume-% in, weight-%
/// reported as if the same).
enum StrengthBasis {
  volume('VOLUME', 'Volume %'),
  weight('WEIGHT', 'Weight %');

  const StrengthBasis(this.code, this.label);
  final String code;
  final String label;

  static StrengthBasis fromCode(String? code) => values.firstWhere(
    (v) => v.code == code,
    orElse: () => StrengthBasis.volume,
  );
}

class SolutionResult {
  const SolutionResult({
    required this.neatVolumeLiters,
    required this.neatMassKg,
    required this.solventVolumeLiters,
    required this.solventMassKg,
    required this.totalVolumeLiters,
    required this.totalMassKg,
    required this.strengthVolumePercent,
    required this.strengthWeightPercent,
  });

  final double neatVolumeLiters;
  final double neatMassKg;
  final double solventVolumeLiters;
  final double solventMassKg;
  final double totalVolumeLiters;
  final double totalMassKg;

  /// Active strength expressed both ways, so the operator sees the
  /// volume-% and weight-% are different numbers.
  final double strengthVolumePercent;
  final double strengthWeightPercent;
}

/// Solution-making (batch dilution) math, following the old
/// SolutionScreen formulas with validation. [purityPercent] is the
/// active fraction of the neat chemical (100 = pure).
abstract final class SolutionEngine {
  static void _validate({
    required double strengthPercent,
    required double neatDensityKgL,
    required double solventDensityKgL,
    required double purityPercent,
  }) {
    if (!strengthPercent.isFinite ||
        strengthPercent <= 0 ||
        strengthPercent >= 100) {
      throw EngineException(
        'invalid_strength',
        'Target strength must be between 0 and 100%, got $strengthPercent.',
      );
    }
    InjectionEngine.normalizeDensityKgL(neatDensityKgL);
    InjectionEngine.normalizeDensityKgL(solventDensityKgL);
    if (!purityPercent.isFinite || purityPercent <= 0 || purityPercent > 100) {
      throw EngineException(
        'invalid_purity',
        'Neat purity must be 0–100%, got $purityPercent.',
      );
    }
  }

  static SolutionResult _result({
    required double neatVolume,
    required double solventVolume,
    required double neatDensity,
    required double solventDensity,
    required double purityPercent,
  }) {
    final neatMass = neatVolume * neatDensity;
    final solventMass = solventVolume * solventDensity;
    final totalVolume = neatVolume + solventVolume;
    final totalMass = neatMass + solventMass;
    final purity = purityPercent / 100;
    return SolutionResult(
      neatVolumeLiters: neatVolume,
      neatMassKg: neatMass,
      solventVolumeLiters: solventVolume,
      solventMassKg: solventMass,
      totalVolumeLiters: totalVolume,
      totalMassKg: totalMass,
      strengthVolumePercent: totalVolume > 0
          ? neatVolume * purity / totalVolume * 100
          : 0,
      strengthWeightPercent: totalMass > 0
          ? neatMass * purity / totalMass * 100
          : 0,
    );
  }

  /// Recipe for a target total solution volume.
  static SolutionResult forTotalVolume({
    required double totalVolumeLiters,
    required double strengthPercent,
    required StrengthBasis basis,
    required double neatDensityKgL,
    required double solventDensityKgL,
    double purityPercent = 100,
  }) {
    _validate(
      strengthPercent: strengthPercent,
      neatDensityKgL: neatDensityKgL,
      solventDensityKgL: solventDensityKgL,
      purityPercent: purityPercent,
    );
    if (!totalVolumeLiters.isFinite || totalVolumeLiters <= 0) {
      throw const EngineException(
        'invalid_volume',
        'Total solution volume must be positive litres.',
      );
    }
    final neatDensity = InjectionEngine.normalizeDensityKgL(neatDensityKgL);
    final solventDensity = InjectionEngine.normalizeDensityKgL(
      solventDensityKgL,
    );
    final s = strengthPercent / 100;
    final purity = purityPercent / 100;
    final double neatVolume;
    if (basis == StrengthBasis.volume) {
      neatVolume = totalVolumeLiters * s / purity;
    } else {
      // Weight basis: solve neatMass*purity / totalMass = s with
      // totalVolume = neatVolume + solventVolume (old screen formula).
      // neatVolume = V * rhoSolvent * s / (purity*rhoSolvent*(1-?) ...)
      // Derived: let x = neat volume, y = V - x.
      // x*rhoN*purity = s*(x*rhoN + y*rhoS)
      // x*(rhoN*purity - s*rhoN + s*rhoS) = s*V*rhoS
      final denom = neatDensity * purity - s * neatDensity + s * solventDensity;
      if (denom <= 0) {
        throw const EngineException(
          'invalid_strength',
          'Strength/purity/density combination has no physical solution.',
        );
      }
      neatVolume = totalVolumeLiters * solventDensity * s / denom;
    }
    if (neatVolume > totalVolumeLiters) {
      throw const EngineException(
        'invalid_strength',
        'Required neat volume exceeds the total batch volume — '
            'check strength and purity.',
      );
    }
    return _result(
      neatVolume: neatVolume,
      solventVolume: totalVolumeLiters - neatVolume,
      neatDensity: neatDensity,
      solventDensity: solventDensity,
      purityPercent: purityPercent,
    );
  }

  /// Recipe starting from a neat quantity (e.g. one drum): how much
  /// solvent to add and what total volume results.
  static SolutionResult forNeatVolume({
    required double neatVolumeLiters,
    required double strengthPercent,
    required StrengthBasis basis,
    required double neatDensityKgL,
    required double solventDensityKgL,
    double purityPercent = 100,
  }) {
    _validate(
      strengthPercent: strengthPercent,
      neatDensityKgL: neatDensityKgL,
      solventDensityKgL: solventDensityKgL,
      purityPercent: purityPercent,
    );
    if (!neatVolumeLiters.isFinite || neatVolumeLiters <= 0) {
      throw const EngineException(
        'invalid_volume',
        'Neat volume must be positive litres.',
      );
    }
    final neatDensity = InjectionEngine.normalizeDensityKgL(neatDensityKgL);
    final solventDensity = InjectionEngine.normalizeDensityKgL(
      solventDensityKgL,
    );
    final s = strengthPercent / 100;
    final purity = purityPercent / 100;
    final double solventVolume;
    if (basis == StrengthBasis.volume) {
      final total = neatVolumeLiters * purity / s;
      solventVolume = total - neatVolumeLiters;
    } else {
      final neatMass = neatVolumeLiters * neatDensity;
      final totalMass = neatMass * purity / s;
      final solventMass = totalMass - neatMass;
      solventVolume = solventMass / solventDensity;
    }
    if (solventVolume < 0) {
      throw const EngineException(
        'invalid_strength',
        'Strength/purity combination would need negative solvent.',
      );
    }
    return _result(
      neatVolume: neatVolumeLiters,
      solventVolume: solventVolume,
      neatDensity: neatDensity,
      solventDensity: solventDensity,
      purityPercent: purityPercent,
    );
  }

  /// Actual strength achieved when [neatVolumeLiters] was topped up to
  /// [actualTotalVolumeLiters] (level-based check from the old screen).
  static ({double volumePercent, double weightPercent}) actualStrength({
    required double neatVolumeLiters,
    required double actualTotalVolumeLiters,
    required double neatDensityKgL,
    required double solventDensityKgL,
    double purityPercent = 100,
  }) {
    if (!neatVolumeLiters.isFinite ||
        neatVolumeLiters < 0 ||
        !actualTotalVolumeLiters.isFinite ||
        actualTotalVolumeLiters <= 0 ||
        neatVolumeLiters > actualTotalVolumeLiters) {
      throw const EngineException(
        'invalid_volume',
        'Neat volume must be between 0 and the actual total volume.',
      );
    }
    final r = _result(
      neatVolume: neatVolumeLiters,
      solventVolume: actualTotalVolumeLiters - neatVolumeLiters,
      neatDensity: InjectionEngine.normalizeDensityKgL(neatDensityKgL),
      solventDensity: InjectionEngine.normalizeDensityKgL(solventDensityKgL),
      purityPercent: purityPercent,
    );
    return (
      volumePercent: r.strengthVolumePercent,
      weightPercent: r.strengthWeightPercent,
    );
  }
}
