import 'engine_exception.dart';
import 'transfer_engine.dart';

class BlendComponentInput {
  const BlendComponentInput({
    required this.name,
    this.sourceTankName,
    required this.ratioPercent,
    this.density15KgM3,
  });

  final String name;
  final String? sourceTankName;
  final double ratioPercent;
  final double? density15KgM3;
}

class BlendComponentResult {
  const BlendComponentResult({
    required this.input,
    required this.quantityLiters,
    required this.isSelfBlend,
  });

  final BlendComponentInput input;
  final double quantityLiters;

  /// Component drawn from the destination tank itself (recirculation).
  final bool isSelfBlend;
}

class BlendPlanResult {
  const BlendPlanResult({
    required this.components,
    required this.targetVolumeLiters,
    required this.netNewVolumeLiters,
    required this.resultingDensity15KgM3,
    required this.warnings,
  });

  final List<BlendComponentResult> components;
  final double targetVolumeLiters;

  /// Volume actually added from other tanks. A self-blend component
  /// (A→A) recirculates product already in the tank and adds nothing
  /// new — counting it would invent product (old LossEngine bug).
  final double netNewVolumeLiters;

  /// Volume-weighted density; null when any component density is
  /// missing (never guessed).
  final double? resultingDensity15KgM3;
  final List<String> warnings;
}

/// One blend movement between tanks, for net-production accounting.
class BlendMovement {
  const BlendMovement({
    required this.fromTankName,
    required this.toTankName,
    required this.quantityLiters,
  });

  final String fromTankName;
  final String toTankName;
  final double quantityLiters;
}

/// Blending plan + accounting.
///
/// Tank-name matching is normalized (trim + case-insensitive): the old
/// engine compared destination names case-sensitively, so blending into
/// "t-101" was counted as out of "T-101" but never as in.
abstract final class BlendingEngine {
  static BlendPlanResult plan({
    required String destinationTankName,
    required double targetVolumeLiters,
    required List<BlendComponentInput> components,
  }) {
    if (!targetVolumeLiters.isFinite || targetVolumeLiters <= 0) {
      throw const EngineException(
        'invalid_target_volume',
        'Target blend volume must be a positive number.',
      );
    }
    if (components.isEmpty) {
      throw const EngineException(
        'no_components',
        'Add at least one blend component.',
      );
    }
    var ratioSum = 0.0;
    for (final c in components) {
      if (c.name.trim().isEmpty) {
        throw const EngineException(
          'component_name_required',
          'Every blend component needs a name.',
        );
      }
      if (!c.ratioPercent.isFinite || c.ratioPercent <= 0) {
        throw EngineException(
          'invalid_ratio',
          'Ratio for "${c.name}" must be a positive percentage.',
        );
      }
      final d = c.density15KgM3;
      if (d != null && (!d.isFinite || d < 400 || d > 1200)) {
        throw EngineException(
          'invalid_density',
          'Density for "${c.name}" must be between 400 and 1200 kg/m³.',
        );
      }
      ratioSum += c.ratioPercent;
    }
    if ((ratioSum - 100).abs() > 0.01) {
      throw EngineException(
        'ratio_sum',
        'Component ratios add up to ${ratioSum.toStringAsFixed(2)}%, '
            'not 100%.',
      );
    }

    final destKey = TransferEngine.normalizeTankKey(destinationTankName);
    final results = <BlendComponentResult>[];
    final warnings = <String>[];
    var netNew = 0.0;
    var weightedDensity = 0.0;
    var allDensitiesKnown = true;
    for (final c in components) {
      final qty = targetVolumeLiters * c.ratioPercent / 100;
      final isSelf =
          c.sourceTankName != null &&
          TransferEngine.normalizeTankKey(c.sourceTankName!) == destKey;
      if (isSelf) {
        warnings.add(
          '"${c.name}" comes from the destination tank itself; '
          'it recirculates and adds no new volume.',
        );
      } else {
        netNew += qty;
      }
      if (c.density15KgM3 == null) {
        allDensitiesKnown = false;
      } else {
        weightedDensity += qty * c.density15KgM3!;
      }
      results.add(
        BlendComponentResult(
          input: c,
          quantityLiters: qty,
          isSelfBlend: isSelf,
        ),
      );
    }
    if (!allDensitiesKnown) {
      warnings.add(
        'Resulting density not calculated: a component density is missing.',
      );
    }
    return BlendPlanResult(
      components: results,
      targetVolumeLiters: targetVolumeLiters,
      netNewVolumeLiters: netNew,
      resultingDensity15KgM3: allDensitiesKnown
          ? weightedDensity / targetVolumeLiters
          : null,
      warnings: warnings,
    );
  }

  /// Net production of one tank over a period:
  /// `(final − initial) − blendIn + blendOut`.
  ///
  /// A self-blend (A→A) is both in and out, so it cancels exactly and
  /// cannot invent product. Destination/source matching is normalized,
  /// so case or spacing differences cannot drop one side.
  static double netProductionLiters({
    required String tankName,
    required double initialVolumeLiters,
    required double finalVolumeLiters,
    required List<BlendMovement> movements,
  }) {
    for (final v in [initialVolumeLiters, finalVolumeLiters]) {
      if (!v.isFinite || v < 0) {
        throw const EngineException(
          'invalid_volume',
          'Initial/final volumes must be finite and non-negative.',
        );
      }
    }
    final key = TransferEngine.normalizeTankKey(tankName);
    var blendIn = 0.0;
    var blendOut = 0.0;
    for (final m in movements) {
      if (!m.quantityLiters.isFinite || m.quantityLiters < 0) {
        throw const EngineException(
          'invalid_movement',
          'Blend movement quantity must be finite and non-negative.',
        );
      }
      if (TransferEngine.normalizeTankKey(m.toTankName) == key) {
        blendIn += m.quantityLiters;
      }
      if (TransferEngine.normalizeTankKey(m.fromTankName) == key) {
        blendOut += m.quantityLiters;
      }
    }
    return (finalVolumeLiters - initialVolumeLiters) - blendIn + blendOut;
  }
}
