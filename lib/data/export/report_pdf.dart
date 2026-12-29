import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../domain/engines/report_document.dart';

/// Renders a [ReportDocument] as a print-ready PDF: teal/amber theme
/// matching the app, landscape A4 for wide tank tables, repeating
/// header rows, page numbers in the footer.
abstract final class ReportPdf {
  static const _teal = PdfColor.fromInt(0xFF0E5A5A);
  static const _amber = PdfColor.fromInt(0xFFF2A007);
  static const _lightRow = PdfColor.fromInt(0xFFF2F6F7);

  static String _cell(Object? value) {
    if (value == null) return '—';
    if (value is double) {
      if (!value.isFinite) return '—';
      final rounded = value.abs() >= 100
          ? value.toStringAsFixed(0)
          : value.toStringAsFixed(2);
      return _groupThousands(rounded);
    }
    return '$value';
  }

  static String _groupThousands(String number) {
    final parts = number.split('.');
    var intPart = parts[0];
    final sign = intPart.startsWith('-') ? '-' : '';
    if (sign.isNotEmpty) intPart = intPart.substring(1);
    final buf = StringBuffer(sign);
    for (var i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buf.write(',');
      buf.write(intPart[i]);
    }
    if (parts.length > 1) buf.write('.${parts[1]}');
    return buf.toString();
  }

  static Future<Uint8List> build(ReportDocument doc) async {
    final pdf = pw.Document(
      title: doc.title,
      author: 'Tank Calc',
      creator: 'Tank Calc 3.0',
    );
    final generated = DateTime.now();
    final generatedStr =
        '${generated.year.toString().padLeft(4, '0')}-'
        '${generated.month.toString().padLeft(2, '0')}-'
        '${generated.day.toString().padLeft(2, '0')} '
        '${generated.hour.toString().padLeft(2, '0')}:'
        '${generated.minute.toString().padLeft(2, '0')}';

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.fromLTRB(28, 24, 28, 32),
        footer: (context) => pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              'Tank Calc — generated $generatedStr',
              style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
            ),
            pw.Text(
              'Page ${context.pageNumber} of ${context.pagesCount}',
              style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
            ),
          ],
        ),
        build: (context) => [
          // Header band
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
            decoration: const pw.BoxDecoration(color: _teal),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      doc.title,
                      style: pw.TextStyle(
                        fontSize: 17,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.white,
                      ),
                    ),
                    if (doc.subtitle.isNotEmpty)
                      pw.Text(
                        doc.subtitle,
                        style: const pw.TextStyle(
                          fontSize: 10,
                          color: PdfColors.white,
                        ),
                      ),
                  ],
                ),
                pw.Text(
                  'TANK CALC',
                  style: pw.TextStyle(
                    fontSize: 13,
                    fontWeight: pw.FontWeight.bold,
                    color: _amber,
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 12),
          // Summary block
          if (doc.summary.isNotEmpty) ...[
            pw.Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                for (final (label, value) in doc.summary)
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: pw.BoxDecoration(
                      color: _lightRow,
                      border: pw.Border.all(color: _teal, width: 0.6),
                      borderRadius: pw.BorderRadius.circular(4),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          label,
                          style: const pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.grey700,
                          ),
                        ),
                        pw.Text(
                          _cell(value),
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            color: _teal,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            pw.SizedBox(height: 14),
          ],
          for (final section in doc.sections) ...[
            pw.Text(
              section.heading,
              style: pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
                color: _teal,
              ),
            ),
            pw.SizedBox(height: 6),
            pw.TableHelper.fromTextArray(
              headers: section.headers,
              data: [
                for (final row in section.rows)
                  [for (final cell in row) _cell(cell)],
              ],
              headerStyle: pw.TextStyle(
                fontSize: 8,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: const pw.BoxDecoration(color: _teal),
              cellStyle: const pw.TextStyle(fontSize: 8.5),
              cellAlignment: pw.Alignment.centerRight,
              cellAlignments: const {
                0: pw.Alignment.centerLeft,
                1: pw.Alignment.centerLeft,
              },
              oddRowDecoration: const pw.BoxDecoration(color: _lightRow),
              border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.4),
              cellPadding: const pw.EdgeInsets.symmetric(
                horizontal: 4,
                vertical: 3,
              ),
            ),
            pw.SizedBox(height: 14),
          ],
          if (doc.warnings.isNotEmpty) ...[
            pw.Text(
              'Warnings',
              style: pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.red800,
              ),
            ),
            pw.SizedBox(height: 4),
            for (final w in doc.warnings)
              pw.Bullet(
                text: w,
                style: const pw.TextStyle(fontSize: 9),
                bulletColor: PdfColors.red800,
              ),
          ],
        ],
      ),
    );
    return pdf.save();
  }
}
