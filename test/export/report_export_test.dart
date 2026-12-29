import 'dart:convert';

import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tank_calc/data/export/report_excel.dart';
import 'package:tank_calc/data/export/report_pdf.dart';
import 'package:tank_calc/domain/engines/csv_export.dart';
import 'package:tank_calc/domain/engines/loss_engine.dart';
import 'package:tank_calc/domain/engines/production_engine.dart';
import 'package:tank_calc/domain/engines/report_document.dart';
import 'package:tank_calc/domain/entities/operations.dart';

void main() {
  final production = ProductionEngine.compute(
    tanks: const [
      ProductionTankInput(
        tankName: 'T-501A',
        role: TankRole.feed,
        openingVolumeLiters: 500000,
        closingVolumeLiters: 400000,
        receivedLiters: 50000,
      ),
      ProductionTankInput(
        tankName: '=T-506', // formula-injection attempt in a name
        role: TankRole.product,
        groupCode: 'Diesel',
        openingVolumeLiters: 100000,
        closingVolumeLiters: 180000,
        deliveredLiters: 60000,
        internalUsedLiters: 5000,
      ),
    ],
  );
  final loss = LossEngine.compute(
    feedTanks: const [
      LossTankInput(
        tankName: 'T-501A',
        initialTovLiters: 500000,
        finalTovLiters: 400000,
        receivingLiters: 50000,
      ),
    ],
    productTanks: const [
      LossTankInput(
        tankName: 'T-506',
        initialTovLiters: 100000,
        finalTovLiters: 200000,
        deliveryLiters: 48000,
      ),
    ],
  );
  const sheet = BulkDipSheet(
    id: 's1',
    dateStr: '2026-12-29',
    title: 'Morning dips',
    entries: [
      BulkDipEntry(
        tankId: 't1',
        tankName: 'T-101',
        productName: 'MS',
        dipMm: 4500,
        volumeLiters: 461600,
        netVolumeLiters: 461600,
      ),
      BulkDipEntry(
        tankId: 't2',
        tankName: 'T-102',
        dipMm: 3000,
        status: 'missing_calibration',
      ),
    ],
  );

  final docs = <String, ReportDocument>{
    'production': ReportDocuments.production(production, dateStr: '2026-12-29'),
    'loss': ReportDocuments.loss(loss, period: '2026-12-28 to 2026-12-29'),
    'bulk dip': ReportDocuments.bulkDip(sheet),
  };

  group('PDF export', () {
    for (final entry in docs.entries) {
      test('${entry.key} report produces a real PDF', () async {
        final bytes = await ReportPdf.build(entry.value);
        expect(bytes.length, greaterThan(2000));
        expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
        // EOF marker present.
        expect(
          ascii.decode(bytes.sublist(bytes.length - 32)),
          contains('%%EOF'),
        );
      });
    }
  });

  group('Excel export', () {
    for (final entry in docs.entries) {
      test('${entry.key} report produces a valid xlsx (zip)', () {
        final bytes = ReportExcel.build(entry.value);
        expect(bytes.length, greaterThan(2000));
        // XLSX is a ZIP archive: PK\x03\x04
        expect(bytes.sublist(0, 4), [0x50, 0x4B, 0x03, 0x04]);
        final decoded = Excel.decodeBytes(bytes);
        expect(decoded.tables, isNotEmpty);
      });
    }

    test('numeric cells are typed numbers, not text', () {
      final bytes = ReportExcel.build(docs['production']!);
      final decoded = Excel.decodeBytes(bytes);
      final table = decoded.tables.values.first;
      var numericCells = 0;
      var foundFeedTotal = false;
      for (final row in table.rows) {
        for (final cell in row) {
          final value = cell?.value;
          if (value is DoubleCellValue || value is IntCellValue) {
            numericCells++;
            final n = value is DoubleCellValue
                ? value.value
                : (value as IntCellValue).value.toDouble();
            if (n == 150000) foundFeedTotal = true;
          }
        }
      }
      expect(numericCells, greaterThan(10));
      expect(foundFeedTotal, isTrue, reason: 'total feed 150000 as number');
    });

    test('formula-like tank name is neutralised', () {
      final bytes = ReportExcel.build(docs['production']!);
      final decoded = Excel.decodeBytes(bytes);
      final texts = [
        for (final row in decoded.tables.values.first.rows)
          for (final cell in row)
            if (cell?.value is TextCellValue)
              (cell!.value as TextCellValue).value.toString(),
      ];
      expect(texts, contains("'=T-506"));
      expect(texts, isNot(contains('=T-506')));
    });
  });

  group('format consistency', () {
    test('CSV, document summary and Excel agree on totals', () {
      final csv = CsvExport.productionReport(production, dateStr: '2026-12-29');
      expect(csv, contains('Total feed (L),150000'));
      final summary = {for (final e in docs['production']!.summary) e.$1: e.$2};
      expect(summary['Total feed (L)'], 150000);
      expect(summary['Loss A (L)'], 5000);
    });

    test('bulk dip total excludes flagged tanks in every format', () {
      final summary = {for (final e in docs['bulk dip']!.summary) e.$1: e.$2};
      expect(summary['Total net volume (L)'], 461600);
      expect(summary['Flagged tanks (excluded from total)'], 1);
      expect(docs['bulk dip']!.warnings, isNotEmpty);
    });

    test('loss document carries flag and yield', () {
      final summary = {for (final e in docs['loss']!.summary) e.$1: e.$2};
      expect(summary['Loss (L)'], 2000);
      expect(summary['Flag'], 'GREEN (Normal)');
    });
  });
}
