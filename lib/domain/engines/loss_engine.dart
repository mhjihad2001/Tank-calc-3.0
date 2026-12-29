import 'coefficient_table.dart';
import 'dual_correction.dart';
import 'engine_exception.dart';
import 'vcf_engine.dart';

enum LossMode {
  natural('NORMAL', 'Natural'),
  temp30('TEMP_30C', '30 °C corrected');

  const LossMode(this.code, this.label);
  final String code;
  final String label;

  static LossMode fromCode(String? code) =>
      values.firstWhere((v) => v.code == code, orElse: () => LossMode.natural);
}

class BlendingLineInput {
  const BlendingLineInput({
    required this.amountLiters,
    this.destinationTankName,
  });

  final double amountLiters;
  final String? destinationTankName;
}

class LossTankInput {
  const LossTankInput({
    required this.tankName,
    required this.initialTovLiters,
    required this.finalTovLiters,
    this.receivingLiters = 0,
    this.deliveryLiters = 0,
    this.blendingLines = const [],
    this.productName,
    this.density,
    this.densityRefTemp = DensityRefTemp.at15,
    this.initialTempC,
    this.finalTempC,
  });

  final String tankName;
  final double initialTovLiters;
  final double finalTovLiters;

  /// Feed tanks only.
  final double receivingLiters;

  /// Product/blending tanks only.
  final double deliveryLiters;
  final List<BlendingLineInput> blendingLines;
  final String? productName;

  /// Required in TEMP_30C mode (kg/L or kg/m³), with both temperatures.
  /// Missing values are an error — never 750 kg/m³ / 25 °C defaults.
  final double? density;
  final DensityRefTemp densityRefTemp;
  final double? initialTempC;
  final double? finalTempC;
}

enum LossFlag { noFeed, green, amber, red, gain }

class LossTankResult {
  const LossTankResult({
    required this.input,
    required this.netQuantityLiters,
    required this.blendedInLiters,
    required this.blendingOutLiters,
    required this.initialCorrectedLiters,
    required this.finalCorrectedLiters,
  });

  final LossTankInput input;

  /// Feed: consumed. Product/blending: net produced.
  final double netQuantityLiters;
  final double blendedInLiters;
  final double blendingOutLiters;

  /// 30 °C corrected TOVs in TEMP_30C mode, else natural TOVs.
  final double initialCorrectedLiters;
  final double finalCorrectedLiters;
}

class LossDualSummary {
  const LossDualSummary({
    required this.astmFeed,
    required this.astmProduct,
    required this.vccFeed,
    required this.vccProduct,
    required this.vcf30Feed,
    required this.vcf30Product,
  });

  final double astmFeed;
  final double astmProduct;
  final double vccFeed;
  final double vccProduct;
  final double vcf30Feed;
  final double vcf30Product;

  double get astmLoss => astmFeed - astmProduct;
  double get vccLoss => vccFeed - vccProduct;
  double get vcf30Loss => vcf30Feed - vcf30Product;
  double get deviationAstmVsVccLiters => astmLoss - vccLoss;
}

class LossResult {
  const LossResult({
    required this.feedTanks,
    required this.productTanks,
    required this.blendingTanks,
    required this.totalFeed,
    required this.totalProduct,
    required this.loss,
    required this.lossPercent,
    required this.yieldPercent,
    required this.flag,
    required this.warnings,
    required this.dualSummary,
  });

  final List<LossTankResult> feedTanks;
  final List<LossTankResult> productTanks;
  final List<LossTankResult> blendingTanks;
  final double totalFeed;
  final double totalProduct;

  /// totalFeed - totalProduct (negative = gain).
  final double loss;
  final double lossPercent;
  final double yieldPercent;
  final LossFlag flag;
  final List<String> warnings;
  final LossDualSummary? dualSummary;

  String get flagLabel => switch (flag) {
    LossFlag.noFeed => 'NO FEED',
    LossFlag.green => 'GREEN (Normal)',
    LossFlag.amber => 'AMBER (Elevated)',
    LossFlag.red => 'RED (High Loss)',
    LossFlag.gain => 'RED (Gain — check inputs)',
  };
}

/// Process-loss balance, ported from the old LossEngine with fixes:
/// self-blend cancels exactly (old code invented product), destination
/// matching is case/space-insensitive (old code counted blending-out
/// without blending-in on a case mismatch), a large gain flags RED
/// (old code flagged -50% loss GREEN), and TEMP_30C requires real
/// density/temperature (old code silently used 750 kg/m³ / 25 °C).
abstract final class LossEngine {
  static String _key(String name) =>
      name.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  static LossResult compute({
    required List<LossTankInput> feedTanks,
    required List<LossTankInput> productTanks,
    List<LossTankInput> blendingTanks = const [],
    LossMode mode = LossMode.natural,
    double lossThresholdPercent = 1.5,
    TempCorrectionMethod method = TempCorrectionMethod.vcfAstm,
    VcfTableType tableType = VcfTableType.table54B,
    List<DensityCoefficientRow> vccTable = CoefficientTable.defaultVcc,
    List<DensityCoefficientRow> vcf30Table = CoefficientTable.defaultVcf30,
  }) {
    if (!lossThresholdPercent.isFinite || lossThresholdPercent < 0) {
      throw const EngineException(
        'invalid_threshold',
        'Loss threshold must be a non-negative percent.',
      );
    }
    final warnings = <String>[];

    void validateTank(LossTankInput t) {
      for (final (label, value) in [
        ('initial TOV', t.initialTovLiters),
        ('final TOV', t.finalTovLiters),
        ('receiving', t.receivingLiters),
        ('delivery', t.deliveryLiters),
      ]) {
        if (!value.isFinite || value < 0) {
          throw EngineException(
            'invalid_loss_input',
            '${t.tankName}: $label must be a non-negative number.',
          );
        }
      }
      for (final line in t.blendingLines) {
        if (!line.amountLiters.isFinite || line.amountLiters < 0) {
          throw EngineException(
            'invalid_blending_amount',
            '${t.tankName}: blending amount must be non-negative '
                '(got ${line.amountLiters}); not clamped to zero.',
          );
        }
      }
      if (mode == LossMode.temp30 &&
          (t.density == null ||
              t.initialTempC == null ||
              t.finalTempC == null)) {
        throw EngineException(
          'missing_correction_input',
          '${t.tankName}: density and initial/final temperatures are '
              'required in TEMP_30C mode — no defaults substituted.',
        );
      }
    }

    for (final t in [...feedTanks, ...productTanks, ...blendingTanks]) {
      validateTank(t);
    }

    // Blended-in map with normalized destination matching. A self-blend
    // (A -> A) counts as both out and in, so it cancels exactly.
    final destinations = <String, String>{
      for (final t in [...productTanks, ...blendingTanks])
        _key(t.tankName): t.tankName,
    };
    final blendedIn = <String, double>{};
    final graph = <String, Set<String>>{};
    for (final t in productTanks) {
      for (final line in t.blendingLines) {
        final dest = line.destinationTankName?.trim();
        if (dest == null || dest.isEmpty) {
          if (line.amountLiters > 0) {
            warnings.add(
              '${t.tankName}: blending line of ${line.amountLiters} L has '
              'no destination; counted as blending-out only.',
            );
          }
          continue;
        }
        if (_key(dest) == _key(t.tankName)) {
          warnings.add(
            '${t.tankName}: self-blend of ${line.amountLiters} L '
            'recirculates within the same tank and nets to zero.',
          );
        } else {
          graph.putIfAbsent(_key(t.tankName), () => {}).add(_key(dest));
        }
        if (destinations.containsKey(_key(dest))) {
          blendedIn[_key(dest)] =
              (blendedIn[_key(dest)] ?? 0) + line.amountLiters;
        } else {
          warnings.add(
            'Destination tank "$dest" for blend from ${t.tankName} is not '
            'a running product/blending tank in this period.',
          );
        }
      }
    }

    // Circular blending detection (A -> B -> A).
    final visited = <String>{};
    final stack = <String>{};
    void detectCycle(String node, List<String> path) {
      visited.add(node);
      stack.add(node);
      for (final next in graph[node] ?? const <String>{}) {
        if (!visited.contains(next)) {
          detectCycle(next, [...path, next]);
        } else if (stack.contains(next)) {
          warnings.add(
            'Circular blending detected: ${path.join(' -> ')} -> $next',
          );
        }
      }
      stack.remove(node);
    }

    for (final node in graph.keys) {
      if (!visited.contains(node)) detectCycle(node, [node]);
    }

    // Dual-method sums (TEMP_30C only).
    var astmFeed = 0.0, vccFeed = 0.0, vcf30Feed = 0.0;
    var astmProd = 0.0, vccProd = 0.0, vcf30Prod = 0.0;

    ({double initial, double final_}) corrected(LossTankInput t) {
      if (mode == LossMode.natural) {
        return (initial: t.initialTovLiters, final_: t.finalTovLiters);
      }
      final init = DualCorrection.calculate(
        observedVolume: t.initialTovLiters,
        observedTempC: t.initialTempC!,
        density: t.density!,
        densityRefTemp: t.densityRefTemp,
        tableType: tableType,
        vccTable: vccTable,
        vcf30Table: vcf30Table,
        selectedMethod: method,
      );
      final fin = DualCorrection.calculate(
        observedVolume: t.finalTovLiters,
        observedTempC: t.finalTempC!,
        density: t.density!,
        densityRefTemp: t.densityRefTemp,
        tableType: tableType,
        vccTable: vccTable,
        vcf30Table: vcf30Table,
        selectedMethod: method,
      );
      warnings.addAll(
        [...init.warnings, ...fin.warnings].map((w) => '${t.tankName}: $w'),
      );
      return (initial: init.selectedVolume30, final_: fin.selectedVolume30);
    }

    // For dual sums we need per-method corrected volumes; recompute via
    // DualCorrection directly where needed.
    double methodVolume(
      LossTankInput t,
      double tov,
      double? temp,
      TempCorrectionMethod m,
    ) {
      if (mode == LossMode.natural) return tov;
      return DualCorrection.calculate(
        observedVolume: tov,
        observedTempC: temp!,
        density: t.density!,
        densityRefTemp: t.densityRefTemp,
        tableType: tableType,
        vccTable: vccTable,
        vcf30Table: vcf30Table,
        selectedMethod: m,
      ).selectedVolume30;
    }

    final feedResults = <LossTankResult>[];
    for (final t in feedTanks) {
      final c = corrected(t);
      final net = c.initial - c.final_ + t.receivingLiters;
      feedResults.add(
        LossTankResult(
          input: t,
          netQuantityLiters: net,
          blendedInLiters: 0,
          blendingOutLiters: 0,
          initialCorrectedLiters: c.initial,
          finalCorrectedLiters: c.final_,
        ),
      );
      if (mode == LossMode.temp30) {
        astmFeed +=
            methodVolume(
              t,
              t.initialTovLiters,
              t.initialTempC,
              TempCorrectionMethod.vcfAstm,
            ) -
            methodVolume(
              t,
              t.finalTovLiters,
              t.finalTempC,
              TempCorrectionMethod.vcfAstm,
            ) +
            t.receivingLiters;
        vccFeed +=
            methodVolume(
              t,
              t.initialTovLiters,
              t.initialTempC,
              TempCorrectionMethod.vccTable,
            ) -
            methodVolume(
              t,
              t.finalTovLiters,
              t.finalTempC,
              TempCorrectionMethod.vccTable,
            ) +
            t.receivingLiters;
        vcf30Feed +=
            methodVolume(
              t,
              t.initialTovLiters,
              t.initialTempC,
              TempCorrectionMethod.vcf30Table,
            ) -
            methodVolume(
              t,
              t.finalTovLiters,
              t.finalTempC,
              TempCorrectionMethod.vcf30Table,
            ) +
            t.receivingLiters;
      }
    }

    List<LossTankResult> processProducts(
      List<LossTankInput> tanks, {
      required bool isBlendingTank,
    }) {
      final out = <LossTankResult>[];
      for (final t in tanks) {
        final c = corrected(t);
        final inAmt = blendedIn[_key(t.tankName)] ?? 0;
        final outAmt = isBlendingTank
            ? 0.0
            : t.blendingLines.fold(0.0, (s, l) => s + l.amountLiters);
        final net = c.final_ - (c.initial + inAmt) + outAmt + t.deliveryLiters;
        out.add(
          LossTankResult(
            input: t,
            netQuantityLiters: net,
            blendedInLiters: inAmt,
            blendingOutLiters: outAmt,
            initialCorrectedLiters: c.initial,
            finalCorrectedLiters: c.final_,
          ),
        );
        if (mode == LossMode.temp30) {
          double netFor(TempCorrectionMethod m) =>
              methodVolume(t, t.finalTovLiters, t.finalTempC, m) -
              (methodVolume(t, t.initialTovLiters, t.initialTempC, m) + inAmt) +
              outAmt +
              t.deliveryLiters;
          astmProd += netFor(TempCorrectionMethod.vcfAstm);
          vccProd += netFor(TempCorrectionMethod.vccTable);
          vcf30Prod += netFor(TempCorrectionMethod.vcf30Table);
        }
      }
      return out;
    }

    final productResults = processProducts(productTanks, isBlendingTank: false);
    final blendingResults = processProducts(
      blendingTanks,
      isBlendingTank: true,
    );

    final totalFeed = feedResults.fold(0.0, (s, r) => s + r.netQuantityLiters);
    final totalProduct =
        productResults.fold(0.0, (s, r) => s + r.netQuantityLiters) +
        blendingResults.fold(0.0, (s, r) => s + r.netQuantityLiters);
    final loss = totalFeed - totalProduct;
    final lossPercent = totalFeed > 0 ? loss / totalFeed * 100 : 0.0;
    final yieldPercent = totalFeed > 0 ? totalProduct / totalFeed * 100 : 0.0;

    final flag = switch (true) {
      _ when totalFeed <= 0 => LossFlag.noFeed,
      // A gain beyond the threshold magnitude is as alarming as a loss:
      // product cannot be created. Old code flagged this GREEN.
      _ when lossPercent < -lossThresholdPercent => LossFlag.gain,
      _ when lossPercent <= lossThresholdPercent => LossFlag.green,
      _ when lossPercent <= lossThresholdPercent * 1.5 => LossFlag.amber,
      _ => LossFlag.red,
    };
    if (flag == LossFlag.gain) {
      warnings.add(
        'Gain of ${(-lossPercent).toStringAsFixed(2)}% exceeds the '
        '$lossThresholdPercent% threshold — check readings, receipts '
        'and blending destinations.',
      );
    }

    return LossResult(
      feedTanks: feedResults,
      productTanks: productResults,
      blendingTanks: blendingResults,
      totalFeed: totalFeed,
      totalProduct: totalProduct,
      loss: loss,
      lossPercent: lossPercent,
      yieldPercent: yieldPercent,
      flag: flag,
      warnings: warnings,
      dualSummary: mode == LossMode.temp30
          ? LossDualSummary(
              astmFeed: astmFeed,
              astmProduct: astmProd,
              vccFeed: vccFeed,
              vccProduct: vccProd,
              vcf30Feed: vcf30Feed,
              vcf30Product: vcf30Prod,
            )
          : null,
    );
  }
}
