import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/export/report_excel.dart';
import '../../data/export/report_pdf.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/engines/report_document.dart';

/// Shared widgets/helpers for Step 4 process screens.
class NumField extends StatelessWidget {
  const NumField({
    super.key,
    required this.controller,
    required this.label,
    this.onChanged,
    this.helperText,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String>? onChanged;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        helperText: helperText,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
      onChanged: onChanged,
    );
  }
}

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class WarningsBox extends StatelessWidget {
  const WarningsBox({super.key, required this.warnings});

  final List<String> warnings;

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.errorContainer,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final w in warnings)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(w, style: theme.textTheme.bodySmall),
              ),
          ],
        ),
      ),
    );
  }
}

double? parseNum(TextEditingController c) =>
    NumberParser.tryParse(c.text.trim());

double parseNumOr0(TextEditingController c) => parseNum(c) ?? 0;

String todayStr() {
  final now = DateTime.now();
  return '${now.year.toString().padLeft(4, '0')}-'
      '${now.month.toString().padLeft(2, '0')}-'
      '${now.day.toString().padLeft(2, '0')}';
}

String nowDateTimeStr() {
  final now = DateTime.now();
  return '${todayStr()} ${now.hour.toString().padLeft(2, '0')}:'
      '${now.minute.toString().padLeft(2, '0')}';
}

Future<void> shareCsv(String csv, String subject) {
  return SharePlus.instance.share(ShareParams(text: csv, subject: subject));
}

enum ReportFormat { pdf, excel, csv }

/// Shares a report as a real file (PDF / .xlsx / .csv) through the
/// platform share sheet — works on Android, iOS, Windows and Web.
Future<void> shareReport(
  ReportDocument doc,
  ReportFormat format, {
  required String csv,
}) async {
  final (bytes, ext, mime) = switch (format) {
    ReportFormat.pdf => (await ReportPdf.build(doc), 'pdf', 'application/pdf'),
    ReportFormat.excel => (
      ReportExcel.build(doc),
      'xlsx',
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    ),
    ReportFormat.csv => (utf8.encode(csv), 'csv', 'text/csv'),
  };
  final fileName = '${doc.fileStem}.$ext';
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile.fromData(bytes, name: fileName, mimeType: mime)],
      subject: '${doc.title} (${ext.toUpperCase()})',
    ),
  );
}

/// App-bar export menu: PDF / Excel / CSV from one [ReportDocument].
class ReportExportButton extends StatelessWidget {
  const ReportExportButton({
    super.key,
    required this.document,
    required this.csv,
    this.enabled = true,
  });

  /// Null while the report cannot be computed yet.
  final ReportDocument? document;
  final String csv;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final doc = document;
    return PopupMenuButton<ReportFormat>(
      tooltip: 'Export report',
      icon: const Icon(Icons.ios_share_outlined),
      enabled: enabled && doc != null,
      onSelected: (format) async {
        if (doc == null) return;
        try {
          await shareReport(doc, format, csv: csv);
        } catch (e) {
          if (context.mounted) {
            showSnack(context, 'Export failed: $e');
          }
        }
      },
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: ReportFormat.pdf,
          child: ListTile(
            leading: Icon(Icons.picture_as_pdf_outlined),
            title: Text('Export PDF'),
            dense: true,
          ),
        ),
        PopupMenuItem(
          value: ReportFormat.excel,
          child: ListTile(
            leading: Icon(Icons.table_chart_outlined),
            title: Text('Export Excel (.xlsx)'),
            dense: true,
          ),
        ),
        PopupMenuItem(
          value: ReportFormat.csv,
          child: ListTile(
            leading: Icon(Icons.table_view_outlined),
            title: Text('Export CSV'),
            dense: true,
          ),
        ),
      ],
    );
  }
}

void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

Future<bool> confirmDelete(BuildContext context, String what) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Delete?'),
      content: Text('Delete $what? This cannot be undone.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  return ok == true;
}
