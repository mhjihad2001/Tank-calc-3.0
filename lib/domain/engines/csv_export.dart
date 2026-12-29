import '../entities/operations.dart';
import 'loss_engine.dart';
import 'production_engine.dart';

/// CSV generation with proper quoting and spreadsheet formula-injection
/// guarding: a cell whose text starts with `=`, `+`, `-`, `@`, tab or
/// carriage return is prefixed with an apostrophe so Excel/Sheets show
/// it as text instead of executing it (tank/product names are
/// operator-controlled text).
abstract final class CsvExport {
  static String escapeCell(Object? value) {
    if (value == null) return '';
    var text = switch (value) {
      double v => v.isFinite ? _number(v) : '',
      _ => '$value',
    };
    if (text.isNotEmpty && '=+-@\t\r'.contains(text[0])) {
      text = "'$text";
    }
    if (text.contains(',') ||
        text.contains('"') ||
        text.contains('\n') ||
        text.contains('\r')) {
      text = '"${text.replaceAll('"', '""')}"';
    }
    return text;
  }

  static String _number(double v) {
    if (v == v.roundToDouble() && v.abs() < 1e15) {
      return v.toStringAsFixed(0);
    }
    return v
        .toStringAsFixed(4)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  static String rows(List<List<Object?>> rows) =>
      rows.map((r) => r.map(escapeCell).join(',')).join('\r\n');

  static String productionReport(
    ProductionResult result, {
    String dateStr = '',
  }) {
    final out = <List<Object?>>[
      ['Production & ERP report', dateStr, 'Basis', result.basis.label],
      [],
      [
        'Tank',
        'Role',
        'Group',
        'Opening (L)',
        'Closing (L)',
        'Change (L)',
        'Received (L)',
        'Delivered (L)',
        'Internal (L)',
        'Blending out (L)',
        'Processed/Produced (L)',
        'Ullage (L)',
        'Status',
      ],
      for (final t in result.tanks)
        [
          t.input.tankName,
          t.input.role.label,
          t.input.groupCode,
          t.openingVolume,
          t.closingVolume,
          t.change,
          t.input.receivedLiters,
          t.input.deliveredLiters,
          t.input.internalUsedLiters,
          t.input.blendingOutLiters,
          t.processedOrProduced,
          t.ullageLiters,
          t.isValid ? 'OK' : t.errors.join('; '),
        ],
      [],
      ['Total feed (L)', result.totalFeed],
      ['Total product A (L)', result.totalProductA],
      ['Loss A (L)', result.lossA, 'Loss A %', result.lossPercentA],
      ['Total change B (L)', result.totalChangeB],
      ['Loss B (L)', result.lossB, 'Loss B %', result.lossPercentB],
      [],
      [
        'ERP item',
        'Name',
        'Opening (L)',
        'Production/Received (L)',
        'Used for blending (L)',
        'Delivered (L)',
        'Internal (L)',
        'Closing book (L)',
        'Physical (L)',
        'Difference (L)',
      ],
      for (final r in result.erpRows)
        [
          r.config.itemCode,
          r.config.itemName,
          r.openingStock,
          r.productionOrReceived,
          r.usedForBlending,
          r.delivered,
          r.internalUse,
          r.closingStock,
          r.physicalStock,
          r.difference,
        ],
      if (result.warnings.isNotEmpty) ...[
        [],
        ['Warnings'],
        for (final w in result.warnings) [w],
      ],
    ];
    return rows(out);
  }

  static String lossReport(LossResult result, {String period = ''}) {
    List<Object?> tankRow(String section, LossTankResult t) => [
      section,
      t.input.tankName,
      t.input.productName ?? '',
      t.initialCorrectedLiters,
      t.finalCorrectedLiters,
      t.input.receivingLiters,
      t.blendedInLiters,
      t.blendingOutLiters,
      t.input.deliveryLiters,
      t.netQuantityLiters,
    ];
    final out = <List<Object?>>[
      ['Process loss report', period, 'Flag', result.flagLabel],
      [],
      [
        'Section',
        'Tank',
        'Product',
        'Initial TOV (L)',
        'Final TOV (L)',
        'Receiving (L)',
        'Blended in (L)',
        'Blending out (L)',
        'Delivery (L)',
        'Net (L)',
      ],
      for (final t in result.feedTanks) tankRow('Feed', t),
      for (final t in result.productTanks) tankRow('Product', t),
      for (final t in result.blendingTanks) tankRow('Blending', t),
      [],
      ['Total feed (L)', result.totalFeed],
      ['Total product (L)', result.totalProduct],
      ['Loss (L)', result.loss, 'Loss %', result.lossPercent],
      ['Yield %', result.yieldPercent],
      if (result.dualSummary != null) ...[
        [],
        ['Method', 'Feed (L)', 'Product (L)', 'Loss (L)'],
        [
          'ASTM VCF',
          result.dualSummary!.astmFeed,
          result.dualSummary!.astmProduct,
          result.dualSummary!.astmLoss,
        ],
        [
          'VCC table',
          result.dualSummary!.vccFeed,
          result.dualSummary!.vccProduct,
          result.dualSummary!.vccLoss,
        ],
        [
          'VCF30 table',
          result.dualSummary!.vcf30Feed,
          result.dualSummary!.vcf30Product,
          result.dualSummary!.vcf30Loss,
        ],
      ],
      if (result.warnings.isNotEmpty) ...[
        [],
        ['Warnings'],
        for (final w in result.warnings) [w],
      ],
    ];
    return rows(out);
  }

  static String bulkDipSheet(BulkDipSheet sheet) {
    final out = <List<Object?>>[
      ['Bulk dip sheet', sheet.dateStr, sheet.title],
      [],
      [
        'Tank',
        'Product',
        'Dip (mm)',
        'Water dip (mm)',
        'Volume (L)',
        'Water volume (L)',
        'Net volume (L)',
        'Status',
      ],
      for (final e in sheet.entries)
        [
          e.tankName,
          e.productName ?? '',
          e.dipMm,
          e.waterDipMm,
          e.volumeLiters,
          e.waterVolumeLiters,
          e.netVolumeLiters,
          e.status,
        ],
    ];
    return rows(out);
  }
}
