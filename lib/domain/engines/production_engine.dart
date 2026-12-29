import '../entities/operations.dart' show ReadingMode;
import 'calibration_engine.dart';
import 'coefficient_table.dart';
import 'engine_exception.dart';

enum TankRole {
  feed('FEED', 'Feed / raw'),
  product('PRODUCT', 'Product'),
  blending('BLENDING', 'Blending'),
  excluded('EXCLUDED', 'Excluded');

  const TankRole(this.code, this.label);
  final String code;
  final String label;

  static TankRole fromCode(String? code) =>
      values.firstWhere((v) => v.code == code, orElse: () => TankRole.product);
}

enum CalculationBasis {
  natural('NATURAL', 'Natural'),
  at30('AT_30C', '30 °C');

  const CalculationBasis(this.code, this.label);
  final String code;
  final String label;
}

/// Which linear table (if any) corrects a tank to the 30 °C basis.
enum CoefficientSource {
  none('NONE'),
  vccByDensity30('VCC_BY_DENSITY30'),
  vcf30ByDensity15('VCF30_BY_DENSITY15');

  const CoefficientSource(this.code);
  final String code;

  static CoefficientSource fromCode(String? code) => values.firstWhere(
    (v) => v.code == code,
    orElse: () => CoefficientSource.none,
  );
}

/// One tank line of a production report day. Opening = previous day
/// closing, closing = today. The selected [mode] is authoritative for
/// BOTH readings: in dip mode the volume fields are ignored even when
/// they still hold stale values (old-app bug), and vice versa.
class ProductionTankInput {
  const ProductionTankInput({
    required this.tankName,
    required this.role,
    this.groupCode = 'Other',
    this.mode = ReadingMode.volume,
    this.openingDipMm,
    this.closingDipMm,
    this.openingVolumeLiters,
    this.closingVolumeLiters,
    this.calibrationRows = const [],
    this.receivedLiters = 0,
    this.deliveredLiters = 0,
    this.internalUsedLiters = 0,
    this.blendingOutLiters = 0,
    this.adjustmentLiters = 0,
    this.tempC,
    this.density15KgL,
    this.density30KgL,
    this.coefficientSource,
    this.maxVolumeLiters,
  });

  final String tankName;
  final TankRole role;

  /// ERP/product group, e.g. LN, Diesel, MS.
  final String groupCode;
  final ReadingMode mode;
  final double? openingDipMm;
  final double? closingDipMm;
  final double? openingVolumeLiters;
  final double? closingVolumeLiters;
  final List<CalibrationRow> calibrationRows;

  /// Feed tanks: quantity received into the tank during the period.
  /// Counted for every feed tank — no tank (e.g. T-508) is special-cased.
  final double receivedLiters;

  /// Product/blending tanks: delivered out + internal use + blended out.
  final double deliveredLiters;
  final double internalUsedLiters;
  final double blendingOutLiters;
  final double adjustmentLiters;

  /// Required on the 30 °C basis (with the matching density).
  final double? tempC;
  final double? density15KgL;
  final double? density30KgL;

  /// Null = default by role (feed: VCF30 by density15, product/blending:
  /// VCC by density30), as in the old app.
  final CoefficientSource? coefficientSource;

  /// Nameplate capacity if known; never invented.
  final double? maxVolumeLiters;
}

class ProductionTankResult {
  const ProductionTankResult({
    required this.input,
    required this.openingVolume,
    required this.closingVolume,
    required this.change,
    required this.processedOrProduced,
    required this.coefficient,
    required this.ullageLiters,
    required this.errors,
  });

  final ProductionTankInput input;

  /// Null when the reading could not be resolved (see [errors]) —
  /// never a silent zero.
  final double? openingVolume;
  final double? closingVolume;
  final double? change;

  /// Feed: processed = opening - closing + received.
  /// Product: produced = change + delivered + internal + blending out.
  /// Blending: produced = change + delivered + internal.
  final double? processedOrProduced;
  final double? coefficient;

  /// Null when capacity is unknown (no invented 100,000 L).
  final double? ullageLiters;
  final List<String> errors;

  bool get isValid => errors.isEmpty;
}

enum ErpRowType { standard, blending, consumedAsFeed, rawSplit }

/// One ERP report row definition.
class ErpRowConfigInput {
  const ErpRowConfigInput({
    required this.itemCode,
    required this.itemName,
    this.rowType = ErpRowType.standard,
    this.assignedTankNames = const [],
    this.tankSplits = const {},
    this.productionOverrideLiters,
    this.physicalStockLiters,
    this.blendedInLiters = 0,
  });

  final String itemCode;
  final String itemName;
  final ErpRowType rowType;
  final List<String> assignedTankNames;

  /// Raw-material rows: tank name -> split percent of that tank.
  /// Across all raw rows, a tank's splits must sum to 100%.
  final Map<String, double> tankSplits;

  /// When set, ERP production is this figure (not derived from stock),
  /// so [ErpRowResult.difference] is a real, non-forced difference.
  final double? productionOverrideLiters;

  /// Physical (measured) closing stock; defaults to tank closing sum.
  final double? physicalStockLiters;

  /// Blending rows: components blended into the assigned tanks.
  final double blendedInLiters;
}

class ErpRowResult {
  const ErpRowResult({
    required this.config,
    required this.openingStock,
    required this.productionOrReceived,
    required this.usedForBlending,
    required this.delivered,
    required this.internalUse,
    required this.closingStock,
    required this.physicalStock,
    required this.difference,
    required this.productionDerived,
  });

  final ErpRowConfigInput config;
  final double openingStock;
  final double productionOrReceived;
  final double usedForBlending;
  final double delivered;
  final double internalUse;

  /// Book closing = opening + production - blending - delivered - internal.
  final double closingStock;
  final double physicalStock;

  /// closingStock - physicalStock. NOT forced to zero: with a
  /// production override or an independent physical stock it shows the
  /// real ERP difference (the old app hardcoded 0 for standard rows).
  final double difference;

  /// True when production was derived from stock movement (difference
  /// is then zero by construction and labelled as such).
  final bool productionDerived;

  bool get hasDifference => difference.abs() > 0.5;
}

class ProductionResult {
  const ProductionResult({
    required this.basis,
    required this.tanks,
    required this.totalFeed,
    required this.totalProductA,
    required this.totalChangeB,
    required this.lossA,
    required this.lossPercentA,
    required this.lossB,
    required this.lossPercentB,
    required this.groupProduction,
    required this.erpRows,
    required this.warnings,
  });

  final CalculationBasis basis;
  final List<ProductionTankResult> tanks;
  final double totalFeed;

  /// Option A: product-group production excluding blending tanks.
  final double totalProductA;

  /// Option B: stock change of product+blending tanks + delivered/internal.
  final double totalChangeB;
  final double lossA;
  final double lossPercentA;
  final double lossB;
  final double lossPercentB;

  /// groupCode -> production litres (product + blending groups).
  final Map<String, double> groupProduction;
  final List<ErpRowResult> erpRows;
  final List<String> warnings;

  bool get isBlocked => tanks.any((t) => !t.isValid);
}

/// Daily production & ERP calculation, ported from the old
/// ProductionReportEngine core balance with its bugs removed:
/// mode-authoritative readings, received counted for every feed tank,
/// missing calibration/density/temp flagged (not zero/defaulted),
/// ERP difference real, split percentages validated.
abstract final class ProductionEngine {
  static String normalizeTankName(String name) =>
      name.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  static ProductionResult compute({
    required List<ProductionTankInput> tanks,
    CalculationBasis basis = CalculationBasis.natural,
    List<ErpRowConfigInput> erpRows = const [],
    List<DensityCoefficientRow> vccTable = CoefficientTable.defaultVcc,
    List<DensityCoefficientRow> vcf30Table = CoefficientTable.defaultVcf30,
  }) {
    final warnings = <String>[];

    // Same tank twice (by normalized name) double-counts stock.
    final seen = <String, int>{};
    for (final t in tanks) {
      final key = normalizeTankName(t.tankName);
      seen[key] = (seen[key] ?? 0) + 1;
    }
    seen.forEach((key, count) {
      if (count > 1) {
        warnings.add(
          'Tank "$key" appears $count times in the report — '
          'its stock would be double-counted.',
        );
      }
    });

    final results = [
      for (final t in tanks) _computeTank(t, basis, vccTable, vcf30Table),
    ];
    for (final r in results) {
      warnings.addAll(r.errors);
    }

    double sumRole(TankRole role, double? Function(ProductionTankResult) pick) {
      var total = 0.0;
      for (final r in results) {
        if (r.input.role == role) total += pick(r) ?? 0;
      }
      return total;
    }

    final totalFeed = sumRole(TankRole.feed, (r) => r.processedOrProduced);

    final groupProduction = <String, double>{};
    for (final r in results) {
      if (r.input.role == TankRole.product ||
          r.input.role == TankRole.blending) {
        groupProduction[r.input.groupCode] =
            (groupProduction[r.input.groupCode] ?? 0) +
            (r.processedOrProduced ?? 0);
      }
    }

    final totalProductA = sumRole(
      TankRole.product,
      (r) => r.processedOrProduced,
    );
    var totalChangeB = 0.0;
    for (final r in results) {
      if (r.input.role == TankRole.product ||
          r.input.role == TankRole.blending) {
        totalChangeB +=
            (r.change ?? 0) +
            r.input.deliveredLiters +
            r.input.internalUsedLiters;
      }
    }

    double pct(double loss) => totalFeed > 0 ? loss / totalFeed * 100 : 0;

    final erp = _computeErpRows(results, erpRows, warnings);

    return ProductionResult(
      basis: basis,
      tanks: results,
      totalFeed: totalFeed,
      totalProductA: totalProductA,
      totalChangeB: totalChangeB,
      lossA: totalFeed - totalProductA,
      lossPercentA: pct(totalFeed - totalProductA),
      lossB: totalFeed - totalChangeB,
      lossPercentB: pct(totalFeed - totalChangeB),
      groupProduction: groupProduction,
      erpRows: erp,
      warnings: warnings,
    );
  }

  static ProductionTankResult _computeTank(
    ProductionTankInput input,
    CalculationBasis basis,
    List<DensityCoefficientRow> vccTable,
    List<DensityCoefficientRow> vcf30Table,
  ) {
    final errors = <String>[];
    if (input.role == TankRole.excluded) {
      return ProductionTankResult(
        input: input,
        openingVolume: 0,
        closingVolume: 0,
        change: 0,
        processedOrProduced: 0,
        coefficient: null,
        ullageLiters: null,
        errors: const [],
      );
    }

    double? resolveReading(double? dip, double? volume, String label) {
      // Mode is authoritative; the other field is ignored entirely.
      if (input.mode == ReadingMode.dip) {
        if (dip == null) {
          errors.add('${input.tankName}: $label dip is required in dip mode.');
          return null;
        }
        if (input.calibrationRows.length < 2) {
          errors.add(
            '${input.tankName}: no calibration table for $label dip '
            '$dip mm — volume not guessed.',
          );
          return null;
        }
        try {
          return CalibrationTable(input.calibrationRows).volumeAtDip(dip);
        } on EngineException catch (e) {
          errors.add('${input.tankName}: $label dip invalid (${e.message})');
          return null;
        }
      }
      if (volume == null) {
        errors.add(
          '${input.tankName}: $label volume is required in volume mode.',
        );
        return null;
      }
      if (!volume.isFinite || volume < 0) {
        errors.add('${input.tankName}: $label volume must be non-negative.');
        return null;
      }
      return volume;
    }

    var opening = resolveReading(
      input.openingDipMm,
      input.openingVolumeLiters,
      'opening',
    );
    var closing = resolveReading(
      input.closingDipMm,
      input.closingVolumeLiters,
      'closing',
    );
    if (closing != null) closing += input.adjustmentLiters;

    double? coefficient;
    if (basis == CalculationBasis.at30 && opening != null && closing != null) {
      final source =
          input.coefficientSource ??
          switch (input.role) {
            TankRole.feed => CoefficientSource.vcf30ByDensity15,
            _ => CoefficientSource.vccByDensity30,
          };
      if (source != CoefficientSource.none) {
        final density = source == CoefficientSource.vcf30ByDensity15
            ? input.density15KgL
            : input.density30KgL;
        final densityLabel = source == CoefficientSource.vcf30ByDensity15
            ? 'density @15'
            : 'density @30';
        if (density == null || input.tempC == null) {
          errors.add(
            '${input.tankName}: $densityLabel and temperature are required '
            'for the 30 °C basis — no default substituted.',
          );
          opening = null;
          closing = null;
        } else {
          try {
            final lookup = CoefficientTable.find(
              density,
              source == CoefficientSource.vcf30ByDensity15
                  ? vcf30Table
                  : vccTable,
              label: source == CoefficientSource.vcf30ByDensity15
                  ? 'VCF30 table'
                  : 'VCC table',
            );
            coefficient = lookup.coefficient;
            if (lookup.outOfRange) {
              errors.add(
                '${input.tankName}: $densityLabel $density kg/L is outside '
                'the coefficient table range; edge coefficient used.',
              );
            }
            opening = CoefficientTable.volumeAt30(
              naturalVolume: opening,
              tempC: input.tempC!,
              coefficient: coefficient,
            );
            closing = CoefficientTable.volumeAt30(
              naturalVolume: closing,
              tempC: input.tempC!,
              coefficient: coefficient,
            );
          } on EngineException catch (e) {
            errors.add('${input.tankName}: ${e.message}');
            opening = null;
            closing = null;
          }
        }
      }
    }

    final change = (opening != null && closing != null)
        ? closing - opening
        : null;
    double? processed;
    if (change != null) {
      processed = switch (input.role) {
        TankRole.feed => -change + input.receivedLiters,
        TankRole.product =>
          change +
              input.deliveredLiters +
              input.internalUsedLiters +
              input.blendingOutLiters,
        TankRole.blending =>
          change + input.deliveredLiters + input.internalUsedLiters,
        TankRole.excluded => 0,
      };
    }

    double? ullage;
    if (closing != null) {
      final capacity =
          input.maxVolumeLiters ??
          (input.calibrationRows.length >= 2
              ? CalibrationTable(input.calibrationRows).maxVolumeLiters
              : null);
      if (capacity != null) ullage = capacity - closing;
    }

    return ProductionTankResult(
      input: input,
      openingVolume: opening,
      closingVolume: closing,
      change: change,
      processedOrProduced: processed,
      coefficient: coefficient,
      ullageLiters: ullage,
      errors: errors,
    );
  }

  static List<ErpRowResult> _computeErpRows(
    List<ProductionTankResult> tanks,
    List<ErpRowConfigInput> configs,
    List<String> warnings,
  ) {
    final byName = {
      for (final r in tanks) normalizeTankName(r.input.tankName): r,
    };

    // A tank assigned to several non-split ERP rows double-counts.
    final assignmentCount = <String, int>{};
    for (final cfg in configs) {
      if (cfg.rowType == ErpRowType.rawSplit) continue;
      for (final name in cfg.assignedTankNames) {
        final key = normalizeTankName(name);
        assignmentCount[key] = (assignmentCount[key] ?? 0) + 1;
      }
    }
    assignmentCount.forEach((key, count) {
      if (count > 1) {
        warnings.add(
          'Tank "$key" is assigned to $count ERP rows — '
          'its stock would be double-counted in ERP.',
        );
      }
    });

    // Raw split percentages per tank must sum to 100 across rows.
    final splitTotals = <String, double>{};
    for (final cfg in configs) {
      cfg.tankSplits.forEach((tankName, pctValue) {
        if (!pctValue.isFinite || pctValue < 0 || pctValue > 100) {
          warnings.add(
            'ERP row ${cfg.itemCode}: split for $tankName is '
            '$pctValue% (must be 0–100).',
          );
        }
        final key = normalizeTankName(tankName);
        splitTotals[key] = (splitTotals[key] ?? 0) + pctValue;
      });
    }
    splitTotals.forEach((key, total) {
      if ((total - 100).abs() > 0.01) {
        warnings.add(
          'ERP splits for tank "$key" sum to '
          '${total.toStringAsFixed(1)}%, not 100%.',
        );
      }
    });

    final rows = <ErpRowResult>[];
    for (final cfg in configs) {
      if (cfg.rowType == ErpRowType.rawSplit) {
        var opening = 0.0;
        var received = 0.0;
        var processed = 0.0;
        var physical = 0.0;
        cfg.tankSplits.forEach((tankName, pctValue) {
          final tank = byName[normalizeTankName(tankName)];
          if (tank == null) {
            warnings.add(
              'ERP row ${cfg.itemCode}: split tank "$tankName" not in report.',
            );
            return;
          }
          final frac = pctValue / 100;
          opening += (tank.openingVolume ?? 0) * frac;
          received += tank.input.receivedLiters * frac;
          processed += (tank.processedOrProduced ?? 0) * frac;
          physical += (tank.closingVolume ?? 0) * frac;
        });
        final closing = opening + received - processed;
        final phys = cfg.physicalStockLiters ?? physical;
        rows.add(
          ErpRowResult(
            config: cfg,
            openingStock: opening,
            productionOrReceived: received,
            usedForBlending: 0,
            delivered: 0,
            internalUse: processed,
            closingStock: closing,
            physicalStock: phys,
            difference: closing - phys,
            productionDerived: false,
          ),
        );
        continue;
      }

      var opening = 0.0;
      var closingPhysical = 0.0;
      var delivered = 0.0;
      var internal = 0.0;
      var blendingOut = 0.0;
      for (final name in cfg.assignedTankNames) {
        final tank = byName[normalizeTankName(name)];
        if (tank == null) {
          warnings.add('ERP row ${cfg.itemCode}: tank "$name" not in report.');
          continue;
        }
        opening += tank.openingVolume ?? 0;
        closingPhysical += tank.closingVolume ?? 0;
        delivered += tank.input.deliveredLiters;
        internal += tank.input.internalUsedLiters;
        blendingOut += tank.input.blendingOutLiters;
      }
      final physical = cfg.physicalStockLiters ?? closingPhysical;

      switch (cfg.rowType) {
        case ErpRowType.standard:
          final derived =
              physical - opening + blendingOut + delivered + internal;
          final production = cfg.productionOverrideLiters ?? derived;
          final closing =
              opening + production - blendingOut - delivered - internal;
          rows.add(
            ErpRowResult(
              config: cfg,
              openingStock: opening,
              productionOrReceived: production,
              usedForBlending: blendingOut,
              delivered: delivered,
              internalUse: internal,
              closingStock: closing,
              physicalStock: physical,
              difference: closing - physical,
              productionDerived: cfg.productionOverrideLiters == null,
            ),
          );
        case ErpRowType.blending:
          final production = cfg.blendedInLiters;
          final balancing = opening + production - delivered - physical;
          final internalUse = cfg.productionOverrideLiters != null
              ? internal
              : balancing;
          final closing = opening + production - delivered - internalUse;
          rows.add(
            ErpRowResult(
              config: cfg,
              openingStock: opening,
              productionOrReceived: production,
              usedForBlending: 0,
              delivered: delivered,
              internalUse: internalUse,
              closingStock: closing,
              physicalStock: physical,
              difference: closing - physical,
              productionDerived: cfg.productionOverrideLiters == null,
            ),
          );
        case ErpRowType.consumedAsFeed:
          final consumed = opening - physical;
          rows.add(
            ErpRowResult(
              config: cfg,
              openingStock: opening,
              productionOrReceived: 0,
              usedForBlending: 0,
              delivered: 0,
              internalUse: consumed,
              closingStock: physical,
              physicalStock: physical,
              difference: 0,
              productionDerived: true,
            ),
          );
          if (consumed < 0) {
            warnings.add(
              'ERP row ${cfg.itemCode}: closing exceeds opening for a '
              'consumed-as-feed row (gain of ${-consumed} L) — check inputs.',
            );
          }
        case ErpRowType.rawSplit:
          break; // handled above
      }
    }
    return rows;
  }
}
