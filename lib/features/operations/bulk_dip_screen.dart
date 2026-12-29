import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/bulk_dip_engine.dart';
import '../../domain/engines/csv_export.dart';
import '../process/process_common.dart' show ReportExportButton;
import '../../domain/engines/report_document.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/tank.dart';

/// Bulk Dip Matrix: one dip per tank for a date, volumes + product
/// totals computed live. Tanks without calibration/dip are flagged,
/// never silently counted as zero. Inputs autosave as a draft.
class BulkDipScreen extends StatefulWidget {
  const BulkDipScreen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<BulkDipScreen> createState() => _BulkDipScreenState();
}

class _BulkDipScreenState extends State<BulkDipScreen> {
  List<Tank> _tanks = const [];
  Map<String, Product> _products = const {};
  List<BulkDipSheet> _sheets = const [];
  final _dateController = TextEditingController();
  final _titleController = TextEditingController();
  final Map<String, TextEditingController> _dipControllers = {};
  final Map<String, TextEditingController> _waterControllers = {};
  String? _editingSheetId;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _dateController.text =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final tanks = await services.repository.listTanks();
    final products = await services.repository.listProducts();
    final sheets = await services.operations.listBulkDipSheets();
    if (!mounted) return;
    setState(() {
      _tanks = tanks;
      _products = {for (final p in products) p.id: p};
      _sheets = sheets;
      for (final t in tanks) {
        _dipControllers.putIfAbsent(t.id, TextEditingController.new);
        _waterControllers.putIfAbsent(t.id, TextEditingController.new);
      }
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('bulk_matrix', ''))?.payloadJson;
    if (payload != null && mounted) _applyDraft(payload);
  }

  void _applyDraft(String payloadJson) {
    try {
      final data = jsonDecode(payloadJson) as Map<String, dynamic>;
      setState(() {
        if (data['dateStr'] is String) _dateController.text = data['dateStr'];
        if (data['title'] is String) _titleController.text = data['title'];
        _editingSheetId = data['sheetId'] as String?;
        final dips = data['dips'];
        if (dips is Map) {
          dips.forEach((k, v) => _dipControllers['$k']?.text = '$v');
        }
        final water = data['waterDips'];
        if (water is Map) {
          water.forEach((k, v) => _waterControllers['$k']?.text = '$v');
        }
      });
    } on FormatException {
      // Corrupt draft: start fresh rather than crash.
    }
  }

  void _autosaveDraft() {
    final payload = jsonEncode({
      'dateStr': _dateController.text,
      'title': _titleController.text,
      'sheetId': _editingSheetId,
      'dips': {
        for (final e in _dipControllers.entries)
          if (e.value.text.trim().isNotEmpty) e.key: e.value.text.trim(),
      },
      'waterDips': {
        for (final e in _waterControllers.entries)
          if (e.value.text.trim().isNotEmpty) e.key: e.value.text.trim(),
      },
    });
    unawaited(
      AppServices.of(context).operations.saveDraft(
        SavedDraft(
          id: 'draft-bulk_matrix',
          moduleKey: 'bulk_matrix',
          moduleTitle: 'Bulk Dip Matrix',
          payloadJson: payload,
        ),
      ),
    );
  }

  double? _parseField(TextEditingController c) {
    final text = c.text.trim();
    if (text.isEmpty) return null;
    return NumberParser.tryParse(text) ?? double.nan;
  }

  BulkDipResult _calculate() => BulkDipEngine.calculate([
    for (final t in _tanks)
      BulkDipInput(
        tankId: t.id,
        tankName: t.name,
        productName: _products[t.productId]?.name,
        table: t.hasCalibration ? t.calibrationTable : null,
        dipMm: _parseField(_dipControllers[t.id]!),
        waterDipMm: _parseField(_waterControllers[t.id]!),
      ),
  ]);

  Future<void> _saveSheet() async {
    final dateStr = _dateController.text.trim();
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(dateStr)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Date must be yyyy-MM-dd.')));
      return;
    }
    final result = _calculate();
    final sheet = BulkDipSheet(
      id: _editingSheetId ?? 'bulk-${DateTime.now().microsecondsSinceEpoch}',
      dateStr: dateStr,
      title: _titleController.text.trim(),
      entries: [
        for (final row in result.rows)
          BulkDipEntry(
            tankId: row.input.tankId,
            tankName: row.input.tankName,
            productName: row.input.productName,
            dipMm: row.input.dipMm,
            waterDipMm: row.input.waterDipMm,
            volumeLiters: row.volumeLiters,
            waterVolumeLiters: row.waterVolumeLiters,
            netVolumeLiters: row.netVolumeLiters,
            status: row.status,
          ),
      ],
    );
    final ops = AppServices.of(context).operations;
    await ops.saveBulkDipSheet(sheet);
    _editingSheetId = sheet.id;
    final sheets = await ops.listBulkDipSheets();
    if (!mounted) return;
    setState(() => _sheets = sheets);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Sheet saved for $dateStr '
          '(${result.flaggedCount} flagged tank(s)).',
        ),
      ),
    );
  }

  BulkDipSheet _currentSheet() {
    final result = _calculate();
    return BulkDipSheet(
      id: _editingSheetId ?? 'bulk-export',
      dateStr: _dateController.text.trim(),
      title: _titleController.text.trim(),
      entries: [
        for (final row in result.rows)
          BulkDipEntry(
            tankId: row.input.tankId,
            tankName: row.input.tankName,
            productName: row.input.productName,
            dipMm: row.input.dipMm,
            waterDipMm: row.input.waterDipMm,
            volumeLiters: row.volumeLiters,
            waterVolumeLiters: row.waterVolumeLiters,
            netVolumeLiters: row.netVolumeLiters,
            status: row.status,
          ),
      ],
    );
  }

  void _loadSheet(BulkDipSheet sheet) {
    setState(() {
      _editingSheetId = sheet.id;
      _dateController.text = sheet.dateStr;
      _titleController.text = sheet.title;
      for (final c in _dipControllers.values) {
        c.clear();
      }
      for (final c in _waterControllers.values) {
        c.clear();
      }
      for (final e in sheet.entries) {
        if (e.dipMm != null) {
          _dipControllers[e.tankId]?.text = Formatters.number(e.dipMm!);
        }
        if (e.waterDipMm != null) {
          _waterControllers[e.tankId]?.text = Formatters.number(e.waterDipMm!);
        }
      }
    });
    _autosaveDraft();
  }

  @override
  void dispose() {
    _dateController.dispose();
    _titleController.dispose();
    for (final c in _dipControllers.values) {
      c.dispose();
    }
    for (final c in _waterControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Bulk Dip Matrix')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final result = _calculate();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bulk Dip Matrix'),
        actions: [
          ReportExportButton(
            document: ReportDocuments.bulkDip(_currentSheet()),
            csv: CsvExport.bulkDipSheet(_currentSheet()),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _dateController,
                  decoration: const InputDecoration(
                    labelText: 'Date (yyyy-MM-dd)',
                  ),
                  onChanged: (_) => _autosaveDraft(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title (optional)',
                  ),
                  onChanged: (_) => _autosaveDraft(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_tanks.isEmpty)
            const Text('No tanks yet. Add tanks in Tank Master first.'),
          for (final row in result.rows)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            row.input.tankName,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Chip(
                          label: Text(
                            row.isOk ? 'OK' : row.status.replaceAll('_', ' '),
                          ),
                          visualDensity: VisualDensity.compact,
                          labelStyle: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                    Text(
                      row.input.productName ?? 'No product linked',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _dipControllers[row.input.tankId],
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Dip (mm)',
                            ),
                            onChanged: (_) {
                              setState(() {});
                              _autosaveDraft();
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _waterControllers[row.input.tankId],
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Water dip (mm)',
                            ),
                            onChanged: (_) {
                              setState(() {});
                              _autosaveDraft();
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (row.isOk)
                      Text(
                        'Volume ${Formatters.liters(row.volumeLiters!)}'
                        '${(row.waterVolumeLiters ?? 0) > 0 ? ' • Water ${Formatters.liters(row.waterVolumeLiters!)}' : ''}'
                        ' • Net ${Formatters.liters(row.netVolumeLiters!)}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    else
                      Text(
                        row.message ?? row.status,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Totals (net)',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  for (final e in result.netTotalsByProduct.entries)
                    Text('${e.key}: ${Formatters.liters(e.value)}'),
                  Text(
                    'Grand total: '
                    '${Formatters.liters(result.grandNetTotalLiters)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (result.flaggedCount > 0)
                    Text(
                      '${result.flaggedCount} tank(s) flagged and excluded '
                      'from totals.',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _saveSheet,
            icon: const Icon(Icons.save),
            label: const Text('Save sheet'),
          ),
          const SizedBox(height: 24),
          Text(
            'Saved sheets',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (_sheets.isEmpty) const Text('No saved sheets yet.'),
          for (final sheet in _sheets)
            ListTile(
              title: Text(
                '${sheet.dateStr}${sheet.title.isEmpty ? '' : ' — ${sheet.title}'}',
              ),
              subtitle: Text(
                '${sheet.entries.length} tanks, '
                '${sheet.entries.where((e) => e.isOk).length} OK',
              ),
              onTap: () => _loadSheet(sheet),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Delete sheet',
                onPressed: () async {
                  final ops = AppServices.of(context).operations;
                  await ops.deleteBulkDipSheet(sheet.id);
                  final sheets = await ops.listBulkDipSheets();
                  if (mounted) setState(() => _sheets = sheets);
                },
              ),
            ),
        ],
      ),
    );
  }
}
