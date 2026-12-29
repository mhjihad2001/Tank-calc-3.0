import 'dart:math' as math;

import 'engine_exception.dart';

/// Chemical injection (dosing) calculations, from the old InjectionScreen
/// formulas with strict unit handling:
/// `wtPpm = L/hr * density(kg/L) * activeFraction * elementFactor
///          / basisStream(kg/hr) * 1e6`.
abstract final class InjectionEngine {
  /// Normalizes a chemical density entered as kg/L (0.778) or kg/m³
  /// (778) to kg/L. Ambiguous values (3, 75, 0, NaN) are rejected —
  /// the old code divided by whatever it was given (density 0 gave
  /// Infinity dose rates).
  static double normalizeDensityKgL(double raw) {
    if (!raw.isFinite || raw <= 0) {
      throw EngineException(
        'invalid_density',
        'Chemical density must be positive, got $raw.',
      );
    }
    if (raw >= 0.4 && raw <= 2.5) return raw;
    if (raw >= 400 && raw <= 2500) return raw / 1000;
    throw EngineException(
      'invalid_density',
      'Density $raw is ambiguous: enter kg/L (e.g. 0.778) '
          'or kg/m³ (e.g. 778).',
    );
  }

  static void _validate({
    required double basisStreamKgHr,
    required double densityKgL,
    required double activeFractionPercent,
    required double elementFactor,
  }) {
    if (!basisStreamKgHr.isFinite || basisStreamKgHr <= 0) {
      throw EngineException(
        'invalid_basis_stream',
        'Basis stream rate must be positive kg/hr, got $basisStreamKgHr.',
      );
    }
    normalizeDensityKgL(densityKgL);
    if (!activeFractionPercent.isFinite ||
        activeFractionPercent <= 0 ||
        activeFractionPercent > 100) {
      throw EngineException(
        'invalid_active_fraction',
        'Active fraction must be 0–100%, got $activeFractionPercent.',
      );
    }
    if (!elementFactor.isFinite || elementFactor <= 0 || elementFactor > 1) {
      throw EngineException(
        'invalid_element_factor',
        'Element factor must be in (0, 1], got $elementFactor.',
      );
    }
  }

  /// Achieved wt-ppm for a dose rate in L/hr.
  static double wtPpm({
    required double doseLitersPerHour,
    required double basisStreamKgHr,
    required double densityKgL,
    required double activeFractionPercent,
    double elementFactor = 1,
  }) {
    _validate(
      basisStreamKgHr: basisStreamKgHr,
      densityKgL: densityKgL,
      activeFractionPercent: activeFractionPercent,
      elementFactor: elementFactor,
    );
    if (!doseLitersPerHour.isFinite || doseLitersPerHour < 0) {
      throw const EngineException(
        'invalid_dose',
        'Dose rate must be a non-negative L/hr.',
      );
    }
    final density = normalizeDensityKgL(densityKgL);
    return doseLitersPerHour *
        density *
        (activeFractionPercent / 100) *
        elementFactor /
        basisStreamKgHr *
        1e6;
  }

  /// Required dose rate (L/hr) to hit [targetWtPpm].
  static double requiredLitersPerHour({
    required double targetWtPpm,
    required double basisStreamKgHr,
    required double densityKgL,
    required double activeFractionPercent,
    double elementFactor = 1,
  }) {
    _validate(
      basisStreamKgHr: basisStreamKgHr,
      densityKgL: densityKgL,
      activeFractionPercent: activeFractionPercent,
      elementFactor: elementFactor,
    );
    if (!targetWtPpm.isFinite || targetWtPpm < 0) {
      throw const EngineException(
        'invalid_ppm',
        'Target wt-ppm must be non-negative.',
      );
    }
    final density = normalizeDensityKgL(densityKgL);
    final denom = density * (activeFractionPercent / 100) * elementFactor;
    return targetWtPpm * basisStreamKgHr / (1e6 * denom);
  }

  /// Litres per mm of level for a vertical cylindrical dosing tank,
  /// or an explicit override. Diameter must be positive.
  static double litresPerMm({
    required double diameterMm,
    double? overrideLitresPerMm,
  }) {
    if (overrideLitresPerMm != null) {
      if (!overrideLitresPerMm.isFinite || overrideLitresPerMm <= 0) {
        throw const EngineException(
          'invalid_dosing_tank',
          'Litres/mm override must be positive.',
        );
      }
      return overrideLitresPerMm;
    }
    if (!diameterMm.isFinite || diameterMm <= 0) {
      throw EngineException(
        'invalid_dosing_tank',
        'Dosing tank diameter must be positive mm, got $diameterMm.',
      );
    }
    final radius = diameterMm / 2;
    // mm² -> m² (÷1e6), ×1 mm height -> litres (×1000 mm³->L is ÷1e6;
    // combined: area_mm2 * 1mm / 1e6 = litres).
    return math.pi * radius * radius / 1e6;
  }

  static double mmPerDayFromLitersPerHour({
    required double litersPerHour,
    required double litresPerMmValue,
  }) {
    if (!litersPerHour.isFinite || litersPerHour < 0) {
      throw const EngineException(
        'invalid_dose',
        'Dose rate must be a non-negative L/hr.',
      );
    }
    if (!litresPerMmValue.isFinite || litresPerMmValue <= 0) {
      throw const EngineException(
        'invalid_dosing_tank',
        'Litres/mm must be positive.',
      );
    }
    return litersPerHour * 24 / litresPerMmValue;
  }

  static double litersPerHourFromMmPerDay({
    required double mmPerDay,
    required double litresPerMmValue,
  }) {
    if (!mmPerDay.isFinite || mmPerDay < 0) {
      throw const EngineException(
        'invalid_dose',
        'Level drop must be a non-negative mm/day.',
      );
    }
    if (!litresPerMmValue.isFinite || litresPerMmValue <= 0) {
      throw const EngineException(
        'invalid_dosing_tank',
        'Litres/mm must be positive.',
      );
    }
    return mmPerDay * litresPerMmValue / 24;
  }

  /// Status of an achieved ppm against the chemical's min/max band.
  static String statusFor({
    required double wtPpmValue,
    required double minPpm,
    required double maxPpm,
  }) {
    if (!wtPpmValue.isFinite || minPpm < 0 || maxPpm < minPpm) {
      throw const EngineException(
        'invalid_ppm_band',
        'ppm band is invalid (min must be ≤ max, both non-negative).',
      );
    }
    if (wtPpmValue < minPpm) return 'LOW';
    if (wtPpmValue > maxPpm) return 'HIGH';
    return 'OK';
  }
}
