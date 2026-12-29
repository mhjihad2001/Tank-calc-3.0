import 'calibration_engine.dart';
import 'engine_exception.dart';

/// Input for one tank of a bulk dip matrix.
class BulkDipInput {
  const BulkDipInput({
    required this.tankId,
    required this.tankName,
    this.productName,
    this.table,
    this.dipMm,
    this.waterDipMm,
  });

  final String tankId;
  final String tankName;
  final String? productName;

  /// Null when the tank has no calibration table.
  final CalibrationTable? table;
  final double? dipMm;
  final double? waterDipMm;
}

class BulkDipRowResult {
  const BulkDipRowResult({
    required this.input,
    required this.status,
    this.volumeLiters,
    this.waterVolumeLiters,
    this.netVolumeLiters,
    this.message,
  });

  final BulkDipInput input;

  /// ok | missing_dip | missing_calibration | out_of_range | invalid
  final String status;
  final double? volumeLiters;
  final double? waterVolumeLiters;
  final double? netVolumeLiters;
  final String? message;

  bool get isOk => status == 'ok';
}

class BulkDipResult {
  const BulkDipResult({
    required this.rows,
    required this.netTotalsByProduct,
    required this.grandNetTotalLiters,
  });

  final List<BulkDipRowResult> rows;

  /// Net litres per product name ('Unassigned' when unknown). Only
  /// `ok` rows contribute; flagged rows are never silently zeroed in.
  final Map<String, double> netTotalsByProduct;
  final double grandNetTotalLiters;

  int get flaggedCount => rows.where((r) => !r.isOk).length;
  bool get isComplete => flaggedCount == 0;
}

/// Bulk dip matrix calculation: many tanks, one dip each.
///
/// A tank without calibration, without a dip, or with a dip outside its
/// table is FLAGGED with a null volume and excluded from totals — the
/// operator sees exactly which tanks are missing instead of a total
/// that quietly treats them as zero.
abstract final class BulkDipEngine {
  static BulkDipResult calculate(List<BulkDipInput> inputs) {
    final rows = <BulkDipRowResult>[];
    final totals = <String, double>{};
    var grand = 0.0;

    for (final input in inputs) {
      final dip = input.dipMm;
      if (dip == null) {
        rows.add(
          BulkDipRowResult(
            input: input,
            status: 'missing_dip',
            message: 'No dip entered for ${input.tankName}.',
          ),
        );
        continue;
      }
      if (!dip.isFinite || dip < 0) {
        rows.add(
          BulkDipRowResult(
            input: input,
            status: 'invalid',
            message:
                'Dip for ${input.tankName} must be a finite, '
                'non-negative number.',
          ),
        );
        continue;
      }
      final table = input.table;
      if (table == null) {
        rows.add(
          BulkDipRowResult(
            input: input,
            status: 'missing_calibration',
            message:
                '${input.tankName} has no calibration table; '
                'volume not calculated.',
          ),
        );
        continue;
      }
      try {
        final volume = table.volumeAtDip(dip);
        var waterVolume = 0.0;
        final waterDip = input.waterDipMm;
        if (waterDip != null) {
          if (!waterDip.isFinite || waterDip < 0) {
            throw const EngineException(
              'invalid_water_dip',
              'Water dip must be a finite, non-negative number.',
            );
          }
          if (waterDip > dip) {
            throw EngineException(
              'water_above_product',
              'Water dip ($waterDip mm) is above product dip ($dip mm) '
                  'for ${input.tankName}.',
            );
          }
          waterVolume = waterDip == 0 ? 0 : table.volumeAtDip(waterDip);
        }
        final net = volume - waterVolume;
        rows.add(
          BulkDipRowResult(
            input: input,
            status: 'ok',
            volumeLiters: volume,
            waterVolumeLiters: waterVolume,
            netVolumeLiters: net,
          ),
        );
        final product = (input.productName?.trim().isNotEmpty ?? false)
            ? input.productName!.trim()
            : 'Unassigned';
        totals[product] = (totals[product] ?? 0) + net;
        grand += net;
      } on EngineException catch (e) {
        rows.add(
          BulkDipRowResult(
            input: input,
            status: e.code == 'dip_out_of_range' ? 'out_of_range' : 'invalid',
            message: e.message,
          ),
        );
      }
    }
    return BulkDipResult(
      rows: rows,
      netTotalsByProduct: totals,
      grandNetTotalLiters: grand,
    );
  }
}
