import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/csv_export.dart';
import '../../domain/engines/dual_correction.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/loss_engine.dart';
import '../../domain/engines/report_document.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import '../../domain/entities/tank.dart';
import 'process_common.dart';

class _Row {
  _Row(this.tank, this.section);
  final Tank tank;
  String section; // feed | product | blending | excluded
  final initial = TextEditingController();
  final finalTov = TextEditingController();
  final receiving = TextEditingController();
  final delivery = TextEditingController();
  final blendingOut = TextEditingController();
  final blendingDest = TextEditingController();
  final density = TextEditingController();
  final initialTemp = TextEditingController();
  final finalTemp = TextEditingController();

  Map<String, dynamic> toDraft() => {
    'tankId': tank.id,
    'section': section,
    'initial': initial.text,
    'final': finalTov.text,
    'receiving': receiving.text,
    'delivery': delivery.text,
    'blendingOut': blendingOut.text,
    'blendingDest': blendingDest.text,
    'density': density.text,
    'initialTemp': initialTemp.text,
    'finalTemp': finalTemp.text,
  };

  void applyDraft(Map<String, dynamic> d) {
    section = '${d['section'] ?? section}';
    initial.text = '${d['initial'] ?? ''}';
    finalTov.text = '${d['final'] ?? ''}';
    receiving.text = '${d['receiving'] ?? ''}';
    delivery.text = '${d['delivery'] ?? ''}';
    blendingOut.text = '${d['blendingOut'] ?? ''}';
    blendingDest.text = '${d['blendingDest'] ?? ''}';
    density.text = '${d['density'] ?? ''}';
    initialTemp.text = '${d['initialTemp'] ?? ''}';
    finalTemp.text = '${d['finalTemp'] ?? ''}';
  }
}

/// Process Loss: feed vs product yield audit, natural or TEMP_30C
/// (ASTM/VCC/VCF30 dual comparison), CSV export, saved reports.
class LossScreen extends StatefulWidget {
  const LossScreen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<LossScreen> createState() => _LossScreenState();
}

class _LossScreenState extends State<LossScreen> {
  List<_Row> _rows = const [];
  List<LossReportRecord> _reports = const [];
  LossMode _mode = LossMode.natural;
  TempCorrectionMethod _method = TempCorrectionMethod.vcfAstm;
  final _start = TextEditingController(text: '${todayStr()} 10:00');
  final _end = TextEditingController(text: '${todayStr()} 10:00');
  final _threshold = TextEditingController(text: '1.5');
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final tanks = await services.repository.listTanks();
    final reports = await services.process.listLossReports();
    if (!mounted) return;
    setState(() {
      _rows = [
        for (final t in tanks)
          _Row(t, switch (t.type) {
            TankType.feed => 'feed',
            TankType.blending => 'blending',
            TankType.n2Storage => 'excluded',
            TankType.product => 'product',
          }),
      ];
      _reports = reports;
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('process_loss', ''))?.payloadJson;
    if (payload != null && mounted) _applyDraft(payload);
  }

  void _applyDraft(String payloadJson) {
    try {
      final d = jsonDecode(payloadJson) as Map<String, dynamic>;
      setState(() {
        _start.text = '${d['start'] ?? _start.text}';
        _end.text = '${d['end'] ?? _end.text}';
        _threshold.text = '${d['threshold'] ?? _threshold.text}';
        _mode = LossMode.fromCode(d['mode'] as String?);
        _method = TempCorrectionMethod.fromCode(d['method'] as String?);
        final rows = d['rows'];
        if (rows is List) {
          for (final raw in rows.whereType<Map<String, dynamic>>()) {
            _rows
                .where((r) => r.tank.id == raw['tankId'])
                .firstOrNull
                ?.applyDraft(raw);
          }
        }
      });
    } on FormatException {
      // Corrupt draft: start fresh.
    }
  }

  void _autosave() {
    unawaited(
      AppServices.of(context).operations.saveDraft(
        SavedDraft(
          id: 'draft-loss',
          moduleKey: 'process_loss',
          moduleTitle: 'Process Loss',
          payloadJson: jsonEncode({
            'start': _start.text,
            'end': _end.text,
            'threshold': _threshold.text,
            'mode': _mode.code,
            'method': _method.code,
            'rows': [for (final r in _rows) r.toDraft()],
          }),
        ),
      ),
    );
    setState(() {});
  }

  LossTankInput _input(_Row r) => LossTankInput(
    tankName: r.tank.name,
    initialTovLiters: parseNumOr0(r.initial),
    finalTovLiters: parseNumOr0(r.finalTov),
    receivingLiters: parseNumOr0(r.receiving),
    deliveryLiters: parseNumOr0(r.delivery),
    blendingLines: parseNumOr0(r.blendingOut) > 0
        ? [
            BlendingLineInput(
              amountLiters: parseNumOr0(r.blendingOut),
              destinationTankName: r.blendingDest.text.trim().isEmpty
                  ? null
                  : r.blendingDest.text.trim(),
            ),
          ]
        : const [],
    density: parseNum(r.density),
    initialTempC: parseNum(r.initialTemp),
    finalTempC: parseNum(r.finalTemp),
  );

  ({LossResult? result, String? error}) _compute() {
    try {
      final result = LossEngine.compute(
        feedTanks: [
          for (final r in _rows.where((r) => r.section == 'feed')) _input(r),
        ],
        productTanks: [
          for (final r in _rows.where((r) => r.section == 'product')) _input(r),
        ],
        blendingTanks: [
          for (final r in _rows.where((r) => r.section == 'blending'))
            _input(r),
        ],
        mode: _mode,
        lossThresholdPercent: parseNumOr0(_threshold),
        method: _method,
      );
      return (result: result, error: null);
    } on EngineException catch (e) {
      return (result: null, error: e.message);
    }
  }

  Future<void> _save(LossResult result) async {
    final services = AppServices.of(context);
    await services.process.saveLossReport(
      LossReportRecord(
        id: 'loss-${DateTime.now().millisecondsSinceEpoch}',
        startTime: _start.text.trim(),
        endTime: _end.text.trim(),
        mode: _mode.code,
        totalFeedLiters: result.totalFeed,
        totalProductLiters: result.totalProduct,
        lossPercent: result.lossPercent,
        flag: result.flagLabel,
        payloadJson: jsonEncode({
          'startTime': _start.text.trim(),
          'endTime': _end.text.trim(),
          'mode': _mode.code,
          'method': _method.code,
          'threshold': parseNumOr0(_threshold),
          'rows': [for (final r in _rows) r.toDraft()],
          'totalFeed': result.totalFeed,
          'totalProduct': result.totalProduct,
          'loss': result.loss,
          'lossPercent': result.lossPercent,
          'yieldPercent': result.yieldPercent,
          'flag': result.flagLabel,
          'warnings': result.warnings,
        }),
      ),
    );
    final reports = await services.process.listLossReports();
    if (!mounted) return;
    setState(() => _reports = reports);
    showSnack(context, 'Loss report saved (${result.flagLabel}).');
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Process Loss')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final (:result, :error) = _compute();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Process Loss'),
        actions: [
          ReportExportButton(
            document: result == null
                ? null
                : ReportDocuments.loss(
                    result,
                    period: '${_start.text} to ${_end.text}',
                  ),
            csv: result == null
                ? ''
                : CsvExport.lossReport(
                    result,
                    period: '${_start.text} to ${_end.text}',
                  ),
          ),
          IconButton(
            tooltip: 'Save report',
            icon: const Icon(Icons.save_outlined),
            onPressed: result == null ? null : () => _save(result),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: NumField(
                  controller: _start,
                  label: 'Start (yyyy-MM-dd HH:mm)',
                  onChanged: (_) => _autosave(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: NumField(
                  controller: _end,
                  label: 'End (yyyy-MM-dd HH:mm)',
                  onChanged: (_) => _autosave(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              SegmentedButton<LossMode>(
                segments: const [
                  ButtonSegment(
                    value: LossMode.natural,
                    label: Text('Natural'),
                  ),
                  ButtonSegment(
                    value: LossMode.temp30,
                    label: Text('TEMP_30C'),
                  ),
                ],
                selected: {_mode},
                onSelectionChanged: (s) {
                  _mode = s.single;
                  _autosave();
                },
              ),
              const SizedBox(width: 12),
              Expanded(
                child: NumField(
                  controller: _threshold,
                  label: 'Loss threshold %',
                  onChanged: (_) => _autosave(),
                ),
              ),
            ],
          ),
          if (_mode == LossMode.temp30) ...[
            const SizedBox(height: 12),
            DropdownButtonFormField<TempCorrectionMethod>(
              initialValue: _method,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Correction method',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              items: [
                for (final m in TempCorrectionMethod.values)
                  DropdownMenuItem(value: m, child: Text(m.label)),
              ],
              onChanged: (v) {
                if (v != null) _method = v;
                _autosave();
              },
            ),
          ],
          const SizedBox(height: 12),
          if (_rows.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text('No tanks in Tank Master yet.'),
              ),
            ),
          for (final row in _rows) _rowCard(row),
          if (error != null) WarningsBox(warnings: [error]),
          if (result != null) ...[
            WarningsBox(warnings: result.warnings),
            SectionCard(
              title: 'Result — ${result.flagLabel}',
              children: [
                _line('Total feed', Formatters.liters(result.totalFeed)),
                _line('Total product', Formatters.liters(result.totalProduct)),
                _line(
                  'Loss',
                  '${Formatters.liters(result.loss)} '
                      '(${result.lossPercent.toStringAsFixed(2)}%)',
                ),
                _line('Yield', '${result.yieldPercent.toStringAsFixed(2)}%'),
                if (result.dualSummary != null) ...[
                  const Divider(),
                  const Text(
                    'Dual-method comparison (30 °C)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  _line(
                    'ASTM VCF loss',
                    Formatters.liters(result.dualSummary!.astmLoss),
                  ),
                  _line(
                    'VCC table loss',
                    Formatters.liters(result.dualSummary!.vccLoss),
                  ),
                  _line(
                    'VCF30 table loss',
                    Formatters.liters(result.dualSummary!.vcf30Loss),
                  ),
                  _line(
                    'Deviation ASTM vs VCC',
                    Formatters.liters(
                      result.dualSummary!.deviationAstmVsVccLiters,
                    ),
                  ),
                ],
              ],
            ),
          ],
          if (_reports.isNotEmpty)
            SectionCard(
              title: 'Saved loss reports',
              children: [
                for (final r in _reports)
                  ListTile(
                    dense: true,
                    title: Text('${r.startTime} → ${r.endTime}'),
                    subtitle: Text(
                      '${r.mode} · Loss ${r.lossPercent?.toStringAsFixed(2) ?? '—'}% · ${r.flag}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final services = AppServices.of(context);
                        if (!await confirmDelete(context, 'this loss report')) {
                          return;
                        }
                        if (!context.mounted) return;
                        await services.process.deleteLossReport(r.id);
                        final reports = await services.process
                            .listLossReports();
                        if (mounted) setState(() => _reports = reports);
                      },
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _line(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );

  Widget _rowCard(_Row row) {
    return SectionCard(
      title: row.tank.name,
      children: [
        DropdownButtonFormField<String>(
          initialValue: row.section,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Section',
            border: OutlineInputBorder(),
            isDense: true,
          ),
          items: const [
            DropdownMenuItem(value: 'feed', child: Text('Feed tank')),
            DropdownMenuItem(value: 'product', child: Text('Product tank')),
            DropdownMenuItem(value: 'blending', child: Text('Blending tank')),
            DropdownMenuItem(value: 'excluded', child: Text('Excluded')),
          ],
          onChanged: (v) {
            if (v != null) row.section = v;
            _autosave();
          },
        ),
        if (row.section != 'excluded') ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: NumField(
                  controller: row.initial,
                  label: 'Initial TOV (L)',
                  onChanged: (_) => _autosave(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: NumField(
                  controller: row.finalTov,
                  label: 'Final TOV (L)',
                  onChanged: (_) => _autosave(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              if (row.section == 'feed')
                Expanded(
                  child: NumField(
                    controller: row.receiving,
                    label: 'Receiving (L)',
                    onChanged: (_) => _autosave(),
                  ),
                ),
              if (row.section != 'feed')
                Expanded(
                  child: NumField(
                    controller: row.delivery,
                    label: 'Delivery (L)',
                    onChanged: (_) => _autosave(),
                  ),
                ),
              if (row.section == 'product') ...[
                const SizedBox(width: 8),
                Expanded(
                  child: NumField(
                    controller: row.blendingOut,
                    label: 'Blending out (L)',
                    onChanged: (_) => _autosave(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: NumField(
                    controller: row.blendingDest,
                    label: 'Blend destination tank',
                    onChanged: (_) => _autosave(),
                  ),
                ),
              ],
            ],
          ),
          if (_mode == LossMode.temp30) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: NumField(
                    controller: row.density,
                    label: 'Density @15 (kg/L or kg/m³)',
                    onChanged: (_) => _autosave(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: NumField(
                    controller: row.initialTemp,
                    label: 'Initial temp (°C)',
                    onChanged: (_) => _autosave(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: NumField(
                    controller: row.finalTemp,
                    label: 'Final temp (°C)',
                    onChanged: (_) => _autosave(),
                  ),
                ),
              ],
            ),
          ],
        ],
      ],
    );
  }
}
