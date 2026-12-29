import 'dart:typed_data';

import 'package:excel/excel.dart';

import '../../domain/engines/report_document.dart';

/// Renders a [ReportDocument] as .xlsx with typed cells: numbers are
/// real numeric cells (summable in Excel), not text. Text cells that
/// would look like formulas (=, +, -, @) are neutralised the same way
/// as the CSV exporter.
abstract final class ReportExcel {
  static const _tealHex = 'FF0E5A5A';

  static CellValue? _cell(Object? value) {
    return switch (value) {
      null => null,
      int v => IntCellValue(v),
      double v => v.isFinite ? DoubleCellValue(v) : null,
      String v => TextCellValue(_guardFormula(v)),
      _ => TextCellValue(_guardFormula('$value')),
    };
  }

  static String _guardFormula(String text) {
    if (text.isNotEmpty && '=+-@\t\r'.contains(text[0])) {
      return "'$text";
    }
    return text;
  }

  static Uint8List build(ReportDocument doc) {
    final excel = Excel.createExcel();
    final defaultSheet = excel.getDefaultSheet() ?? 'Sheet1';
    final sheetName = _sheetName(doc.title);
    excel.rename(defaultSheet, sheetName);
    final sheet = excel[sheetName];

    final titleStyle = CellStyle(
      bold: true,
      fontSize: 14,
      fontColorHex: ExcelColor.fromHexString('FFFFFFFF'),
      backgroundColorHex: ExcelColor.fromHexString(_tealHex),
    );
    final headerStyle = CellStyle(
      bold: true,
      fontColorHex: ExcelColor.fromHexString('FFFFFFFF'),
      backgroundColorHex: ExcelColor.fromHexString(_tealHex),
    );
    final labelStyle = CellStyle(bold: true);
    final numberStyle = CellStyle(numberFormat: NumFormat.standard_3);
    final percentStyle = CellStyle(numberFormat: NumFormat.standard_2);

    void appendStyled(List<CellValue?> row, {CellStyle? style}) {
      final rowIndex = sheet.maxRows;
      sheet.appendRow(row);
      if (style != null) {
        for (var col = 0; col < row.length; col++) {
          sheet
                  .cell(
                    CellIndex.indexByColumnRow(
                      columnIndex: col,
                      rowIndex: rowIndex,
                    ),
                  )
                  .cellStyle =
              style;
        }
      }
    }

    appendStyled([TextCellValue(doc.title)], style: titleStyle);
    if (doc.subtitle.isNotEmpty) {
      sheet.appendRow([TextCellValue(doc.subtitle)]);
    }
    sheet.appendRow(const []);

    if (doc.summary.isNotEmpty) {
      appendStyled([TextCellValue('Summary')], style: labelStyle);
      for (final (label, value) in doc.summary) {
        final rowIndex = sheet.maxRows;
        sheet.appendRow([TextCellValue(label), _cell(value)]);
        sheet
                .cell(
                  CellIndex.indexByColumnRow(
                    columnIndex: 0,
                    rowIndex: rowIndex,
                  ),
                )
                .cellStyle =
            labelStyle;
        if (value is num) {
          sheet
              .cell(
                CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex),
              )
              .cellStyle = label.contains('%')
              ? percentStyle
              : numberStyle;
        }
      }
      sheet.appendRow(const []);
    }

    for (final section in doc.sections) {
      appendStyled([TextCellValue(section.heading)], style: labelStyle);
      appendStyled([
        for (final h in section.headers) TextCellValue(h),
      ], style: headerStyle);
      for (final row in section.rows) {
        final rowIndex = sheet.maxRows;
        sheet.appendRow([for (final cell in row) _cell(cell)]);
        for (var col = 0; col < row.length; col++) {
          if (row[col] is num) {
            sheet
                    .cell(
                      CellIndex.indexByColumnRow(
                        columnIndex: col,
                        rowIndex: rowIndex,
                      ),
                    )
                    .cellStyle =
                numberStyle;
          }
        }
      }
      sheet.appendRow(const []);
    }

    if (doc.warnings.isNotEmpty) {
      appendStyled([TextCellValue('Warnings')], style: labelStyle);
      for (final w in doc.warnings) {
        sheet.appendRow([TextCellValue(_guardFormula(w))]);
      }
    }

    // Reasonable column widths: first columns wider (names), rest numeric.
    sheet.setColumnWidth(0, 22);
    sheet.setColumnWidth(1, 20);
    for (var col = 2; col < 14; col++) {
      sheet.setColumnWidth(col, 16);
    }

    final bytes = excel.save();
    if (bytes == null) {
      throw StateError('Excel export produced no bytes');
    }
    return Uint8List.fromList(bytes);
  }

  static String _sheetName(String title) {
    var name = title.replaceAll(RegExp(r'[:\\/?*\[\]]'), ' ').trim();
    if (name.length > 31) name = name.substring(0, 31).trim();
    return name.isEmpty ? 'Report' : name;
  }
}
