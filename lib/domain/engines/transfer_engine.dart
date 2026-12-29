import '../entities/operations.dart';
import 'calibration_engine.dart';
import 'engine_exception.dart';

/// One tank reading. [mode] decides which value is authoritative; the
/// other may hold a stale value from before the operator flipped the
/// toggle and is IGNORED (regression: the old app let a stale volume
/// win over a freshly entered dip).
class TankReading {
  const TankReading({
    required this.mode,
    this.dipMm,
    this.volumeLiters,
    this.table,
  });

  final ReadingMode mode;
  final double? dipMm;
  final double? volumeLiters;
  final CalibrationTable? table;

  /// Resolved volume in litres, honouring [mode] only.
  double resolveVolumeLiters(String label) {
    switch (mode) {
      case ReadingMode.dip:
        final dip = dipMm;
        if (dip == null || !dip.isFinite || dip < 0) {
          throw EngineException(
            'invalid_dip',
            '$label dip must be a finite, non-negative number.',
          );
        }
        final t = table;
        if (t == null) {
          throw EngineException(
            'missing_calibration',
            '$label tank has no calibration table; '
                'enter the reading as volume instead.',
          );
        }
        return t.volumeAtDip(dip);
      case ReadingMode.volume:
        final vol = volumeLiters;
        if (vol == null || !vol.isFinite || vol < 0) {
          throw EngineException(
            'invalid_volume',
            '$label volume must be a finite, non-negative number.',
          );
        }
        return vol;
    }
  }
}

class TransferInput {
  const TransferInput({
    required this.sourceTankId,
    required this.sourceTankName,
    required this.destTankId,
    required this.destTankName,
    required this.sourceBefore,
    required this.sourceAfter,
    required this.destBefore,
    required this.destAfter,
    this.destCapacityLiters,
  });

  final String sourceTankId;
  final String sourceTankName;
  final String destTankId;
  final String destTankName;
  final TankReading sourceBefore;
  final TankReading sourceAfter;
  final TankReading destBefore;
  final TankReading destAfter;

  /// Nameplate capacity of the destination if known; when null the
  /// calibration table maximum (if any) is the ullage limit. Capacity
  /// is never invented.
  final double? destCapacityLiters;
}

class TransferResult {
  const TransferResult({
    required this.sourceBeforeVolumeLiters,
    required this.sourceAfterVolumeLiters,
    required this.destBeforeVolumeLiters,
    required this.destAfterVolumeLiters,
    required this.quantityOutLiters,
    required this.quantityInLiters,
    required this.differenceLiters,
    required this.differencePercent,
    required this.destUllageAfterLiters,
    required this.warnings,
  });

  final double sourceBeforeVolumeLiters;
  final double sourceAfterVolumeLiters;
  final double destBeforeVolumeLiters;
  final double destAfterVolumeLiters;
  final double quantityOutLiters;
  final double quantityInLiters;

  /// In − out. Negative means product was lost in transfer.
  final double differenceLiters;
  final double? differencePercent;

  /// Empty space left in destination after transfer, when a capacity
  /// or calibration maximum is known.
  final double? destUllageAfterLiters;
  final List<String> warnings;
}

/// Tank-to-tank transfer calculation with strict validation.
abstract final class TransferEngine {
  static String normalizeTankKey(String name) =>
      name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  static TransferResult calculate(TransferInput input) {
    if (input.sourceTankId == input.destTankId ||
        normalizeTankKey(input.sourceTankName) ==
            normalizeTankKey(input.destTankName)) {
      throw const EngineException(
        'same_tank_transfer',
        'Source and destination are the same tank; '
            'a transfer needs two different tanks.',
      );
    }
    final srcBefore = input.sourceBefore.resolveVolumeLiters('Source before');
    final srcAfter = input.sourceAfter.resolveVolumeLiters('Source after');
    final dstBefore = input.destBefore.resolveVolumeLiters(
      'Destination before',
    );
    final dstAfter = input.destAfter.resolveVolumeLiters('Destination after');

    final quantityOut = srcBefore - srcAfter;
    final quantityIn = dstAfter - dstBefore;
    if (quantityOut < 0) {
      throw const EngineException(
        'source_gained',
        'Source tank volume increased during transfer; '
            'check the before/after readings.',
      );
    }
    if (quantityIn < 0) {
      throw const EngineException(
        'dest_lost',
        'Destination tank volume decreased during transfer; '
            'check the before/after readings.',
      );
    }
    if (quantityOut == 0 && quantityIn == 0) {
      throw const EngineException(
        'zero_transfer',
        'No quantity moved: before and after readings are identical.',
      );
    }

    final capacity =
        input.destCapacityLiters ?? input.destAfter.table?.maxVolumeLiters;
    double? ullage;
    if (capacity != null) {
      if (!capacity.isFinite || capacity <= 0) {
        throw const EngineException(
          'invalid_capacity',
          'Destination capacity must be a positive number.',
        );
      }
      ullage = capacity - dstAfter;
      if (ullage < 0) {
        throw EngineException(
          'dest_overfill',
          'Destination would hold $dstAfter L, above its '
              'capacity of $capacity L.',
        );
      }
    }

    final difference = quantityIn - quantityOut;
    final warnings = <String>[
      if (quantityOut == 0)
        'Source shows no quantity out but destination gained '
            '$quantityIn L.',
      if (quantityIn == 0)
        'Destination shows no quantity in but source lost '
            '$quantityOut L.',
      if (ullage != null && capacity != null && ullage < capacity * 0.02)
        'Destination is nearly full after transfer '
            '(ullage ${ullage.toStringAsFixed(0)} L).',
    ];

    return TransferResult(
      sourceBeforeVolumeLiters: srcBefore,
      sourceAfterVolumeLiters: srcAfter,
      destBeforeVolumeLiters: dstBefore,
      destAfterVolumeLiters: dstAfter,
      quantityOutLiters: quantityOut,
      quantityInLiters: quantityIn,
      differenceLiters: difference,
      differencePercent: quantityOut > 0
          ? difference / quantityOut * 100
          : null,
      destUllageAfterLiters: ullage,
      warnings: warnings,
    );
  }
}
