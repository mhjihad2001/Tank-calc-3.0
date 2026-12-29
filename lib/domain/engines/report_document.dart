import '../entities/operations.dart';
import 'loss_engine.dart';
import 'production_engine.dart';

/// Format-neutral report model. CSV, PDF and Excel exports are all
/// rendered from the same [ReportDocument], so the three formats can
/// never disagree about the numbers. Cell values stay typed
/// (double/int/String/null) until the renderer formats them — Excel
/// gets real numeric cells, PDF/CSV get formatted text.
class ReportSection {
  const ReportSection({
    required this.heading,
    required this.headers,
    required this.rows,
  });

  final String heading;
  final List<String> headers;
  final List<List<Object?>> rows;
}

class ReportDocument {
  const ReportDocument({
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.sections,
    this.warnings = const [],
    this.fileStem = 'tank-calc-report',
  });

  final String title;

  /// Date / period / basis line shown under the title.
  final String subtitle;

  /// Label → value totals shown as a summary block.
  final List<(String, Object?)> summary;
  final List<ReportSection> sections;
  final List<String> warnings;

  /// Base file name (no extension) for share/save.
  final String fileStem;
}

abstract final class ReportDocuments {
  static ReportDocument production(
    ProductionResult result, {
    String dateStr = '',
  }) {
    return ReportDocument(
      title: 'Production & ERP Report',
      subtitle: [
        if (dateStr.isNotEmpty) 'Date: $dateStr',
        'Basis: ${result.basis.label}',
      ].join('  •  '),
      fileStem: 'production-report${dateStr.isEmpty ? '' : '-$dateStr'}',
      summary: [
        ('Total feed (L)', result.totalFeed),
        ('Total product A (L)', result.totalProductA),
        ('Loss A (L)', result.lossA),
        ('Loss A %', result.lossPercentA),
        ('Total change B (L)', result.totalChangeB),
        ('Loss B (L)', result.lossB),
        ('Loss B %', result.lossPercentB),
      ],
      sections: [
        ReportSection(
          heading: 'Tank movements',
          headers: const [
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
          rows: [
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
          ],
        ),
        if (result.erpRows.isNotEmpty)
          ReportSection(
            heading: 'ERP reconciliation',
            headers: const [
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
            rows: [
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
            ],
          ),
      ],
      warnings: result.warnings,
    );
  }

  static ReportDocument loss(LossResult result, {String period = ''}) {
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
    return ReportDocument(
      title: 'Process Loss Report',
      subtitle: [
        if (period.isNotEmpty) 'Period: $period',
        'Flag: ${result.flagLabel}',
      ].join('  •  '),
      fileStem: 'process-loss-report',
      summary: [
        ('Total feed (L)', result.totalFeed),
        ('Total product (L)', result.totalProduct),
        ('Loss (L)', result.loss),
        ('Loss %', result.lossPercent),
        ('Yield %', result.yieldPercent),
        ('Flag', result.flagLabel),
      ],
      sections: [
        ReportSection(
          heading: 'Tank balance',
          headers: const [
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
          rows: [
            for (final t in result.feedTanks) tankRow('Feed', t),
            for (final t in result.productTanks) tankRow('Product', t),
            for (final t in result.blendingTanks) tankRow('Blending', t),
          ],
        ),
        if (result.dualSummary != null)
          ReportSection(
            heading: 'Dual-method comparison',
            headers: const ['Method', 'Feed (L)', 'Product (L)', 'Loss (L)'],
            rows: [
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
          ),
      ],
      warnings: result.warnings,
    );
  }

  static ReportDocument bulkDip(BulkDipSheet sheet) {
    double totalNet = 0;
    var flagged = 0;
    for (final e in sheet.entries) {
      if (e.isOk && e.netVolumeLiters != null) {
        totalNet += e.netVolumeLiters!;
      } else {
        flagged++;
      }
    }
    return ReportDocument(
      title: 'Bulk Dip Sheet',
      subtitle: [
        'Date: ${sheet.dateStr}',
        if (sheet.title.isNotEmpty) sheet.title,
      ].join('  •  '),
      fileStem: 'bulk-dip-sheet-${sheet.dateStr}',
      summary: [
        ('Tanks', sheet.entries.length),
        ('Total net volume (L)', totalNet),
        ('Flagged tanks (excluded from total)', flagged),
      ],
      sections: [
        ReportSection(
          heading: 'Tank dips',
          headers: const [
            'Tank',
            'Product',
            'Dip (mm)',
            'Water dip (mm)',
            'Volume (L)',
            'Water volume (L)',
            'Net volume (L)',
            'Status',
          ],
          rows: [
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
          ],
        ),
      ],
      warnings: [
        if (flagged > 0)
          '$flagged tank(s) flagged (missing dip/calibration or '
              'out of range) and excluded from the total.',
      ],
    );
  }
}
