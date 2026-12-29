import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/engines/transfer_engine.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/tank.dart';

/// Tank Transfer: before/after readings for source and destination,
/// quantity out/in and gain/loss difference. The Dip/Volume toggle is
/// authoritative — a stale value in the other mode is ignored.
class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  List<Tank> _tanks = const [];
  List<Product> _products = const [];
  List<TransferLog> _logs = const [];
  String? _sourceId;
  String? _destId;
  String? _productName;
  ReadingMode _mode = ReadingMode.dip;
  final _srcBefore = TextEditingController();
  final _srcAfter = TextEditingController();
  final _dstBefore = TextEditingController();
  final _dstAfter = TextEditingController();
  final _remarks = TextEditingController();
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final tanks = await services.repository.listTanks();
    final products = await services.repository.listProducts();
    final logs = await services.operations.listTransferLogs();
    if (!mounted) return;
    setState(() {
      _tanks = tanks;
      _products = products;
      _logs = logs;
      _sourceId = tanks.isNotEmpty ? tanks.first.id : null;
      _destId = tanks.length > 1 ? tanks[1].id : _sourceId;
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('transfer', ''))?.payloadJson;
    if (payload != null && mounted) _applyDraft(payload);
  }

  void _applyDraft(String payloadJson) {
    try {
      final d = jsonDecode(payloadJson) as Map<String, dynamic>;
      setState(() {
        if (_tanks.any((t) => t.id == d['sourceId'])) {
          _sourceId = d['sourceId'] as String;
        }
        if (_tanks.any((t) => t.id == d['destId'])) {
          _destId = d['destId'] as String;
        }
        _productName = d['productName'] as String?;
        _mode = ReadingMode.fromCode(d['mode'] as String?);
        _srcBefore.text = '${d['srcBefore'] ?? ''}';
        _srcAfter.text = '${d['srcAfter'] ?? ''}';
        _dstBefore.text = '${d['dstBefore'] ?? ''}';
        _dstAfter.text = '${d['dstAfter'] ?? ''}';
        _remarks.text = '${d['remarks'] ?? ''}';
      });
    } on FormatException {
      // Corrupt draft: start fresh.
    }
  }

  void _autosaveDraft() {
    unawaited(
      AppServices.of(context).operations.saveDraft(
        SavedDraft(
          id: 'draft-transfer',
          moduleKey: 'transfer',
          moduleTitle: 'Tank Transfer',
          payloadJson: jsonEncode({
            'sourceId': _sourceId,
            'destId': _destId,
            'productName': _productName,
            'mode': _mode.code,
            'srcBefore': _srcBefore.text,
            'srcAfter': _srcAfter.text,
            'dstBefore': _dstBefore.text,
            'dstAfter': _dstAfter.text,
            'remarks': _remarks.text,
          }),
        ),
      ),
    );
  }

  Tank? get _source => _tanks.where((t) => t.id == _sourceId).firstOrNull;
  Tank? get _dest => _tanks.where((t) => t.id == _destId).firstOrNull;

  TankReading _reading(Tank? tank, TextEditingController c) {
    final value = NumberParser.tryParse(c.text.trim());
    // Both fields are populated from the same box across mode flips in
    // a real session; the engine honours only the selected mode.
    return TankReading(
      mode: _mode,
      dipMm: _mode == ReadingMode.dip ? value : null,
      volumeLiters: _mode == ReadingMode.volume ? value : null,
      table: (tank?.hasCalibration ?? false) ? tank!.calibrationTable : null,
    );
  }

  (TransferResult?, String?) _calculate() {
    final source = _source;
    final dest = _dest;
    if (source == null || dest == null) return (null, 'Select both tanks.');
    try {
      final result = TransferEngine.calculate(
        TransferInput(
          sourceTankId: source.id,
          sourceTankName: source.name,
          destTankId: dest.id,
          destTankName: dest.name,
          sourceBefore: _reading(source, _srcBefore),
          sourceAfter: _reading(source, _srcAfter),
          destBefore: _reading(dest, _dstBefore),
          destAfter: _reading(dest, _dstAfter),
          destCapacityLiters: dest.maxVolumeLiters,
        ),
      );
      return (result, null);
    } on EngineException catch (e) {
      return (null, e.message);
    }
  }

  Future<void> _save() async {
    final (result, error) = _calculate();
    if (result == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error ?? 'Invalid transfer.')));
      return;
    }
    final source = _source!;
    final dest = _dest!;
    double? dipOf(TextEditingController c) =>
        _mode == ReadingMode.dip ? NumberParser.tryParse(c.text.trim()) : null;
    final log = TransferLog(
      id: 'transfer-${DateTime.now().microsecondsSinceEpoch}',
      dateTime: DateTime.now(),
      sourceTankId: source.id,
      sourceTankName: source.name,
      destTankId: dest.id,
      destTankName: dest.name,
      productName: _productName,
      mode: _mode,
      sourceBeforeDipMm: dipOf(_srcBefore),
      sourceAfterDipMm: dipOf(_srcAfter),
      sourceBeforeVolumeLiters: result.sourceBeforeVolumeLiters,
      sourceAfterVolumeLiters: result.sourceAfterVolumeLiters,
      destBeforeDipMm: dipOf(_dstBefore),
      destAfterDipMm: dipOf(_dstAfter),
      destBeforeVolumeLiters: result.destBeforeVolumeLiters,
      destAfterVolumeLiters: result.destAfterVolumeLiters,
      quantityOutLiters: result.quantityOutLiters,
      quantityInLiters: result.quantityInLiters,
      differenceLiters: result.differenceLiters,
      remarks: _remarks.text.trim(),
    );
    final ops = AppServices.of(context).operations;
    await ops.saveTransferLog(log);
    final logs = await ops.listTransferLogs();
    if (!mounted) return;
    setState(() => _logs = logs);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Transfer saved: out ${Formatters.liters(result.quantityOutLiters)}, '
          'in ${Formatters.liters(result.quantityInLiters)}.',
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (final c in [_srcBefore, _srcAfter, _dstBefore, _dstAfter, _remarks]) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _tankDropdown(String label, String? value, ValueChanged<String?> on) {
    return DropdownButtonFormField<String>(
      isExpanded: true,
      initialValue: _tanks.any((t) => t.id == value) ? value : null,
      decoration: InputDecoration(labelText: label),
      items: [
        for (final t in _tanks)
          DropdownMenuItem(value: t.id, child: Text(t.name)),
      ],
      onChanged: (v) {
        on(v);
        _autosaveDraft();
      },
    );
  }

  Widget _readingField(String label, TextEditingController c) {
    return TextField(
      controller: c,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: '$label (${_mode == ReadingMode.dip ? 'mm' : 'L'})',
      ),
      onChanged: (_) {
        setState(() {});
        _autosaveDraft();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Tank Transfer')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final (result, error) = _calculate();
    return Scaffold(
      appBar: AppBar(title: const Text('Tank Transfer')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_tanks.length < 2)
            const Text('Add at least two tanks in Tank Master first.'),
          Row(
            children: [
              Expanded(
                child: _tankDropdown(
                  'Source tank',
                  _sourceId,
                  (v) => setState(() => _sourceId = v),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _tankDropdown(
                  'Destination tank',
                  _destId,
                  (v) => setState(() => _destId = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String?>(
            isExpanded: true,
            initialValue: _productName,
            decoration: const InputDecoration(labelText: 'Product'),
            items: [
              const DropdownMenuItem(value: null, child: Text('—')),
              for (final p in _products)
                DropdownMenuItem(value: p.name, child: Text(p.name)),
            ],
            onChanged: (v) {
              setState(() => _productName = v);
              _autosaveDraft();
            },
          ),
          const SizedBox(height: 12),
          SegmentedButton<ReadingMode>(
            segments: const [
              ButtonSegment(value: ReadingMode.dip, label: Text('Dip (mm)')),
              ButtonSegment(
                value: ReadingMode.volume,
                label: Text('Volume (L)'),
              ),
            ],
            selected: {_mode},
            onSelectionChanged: (s) {
              setState(() => _mode = s.first);
              _autosaveDraft();
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _readingField('Source before', _srcBefore)),
              const SizedBox(width: 12),
              Expanded(child: _readingField('Source after', _srcAfter)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _readingField('Dest. before', _dstBefore)),
              const SizedBox(width: 12),
              Expanded(child: _readingField('Dest. after', _dstAfter)),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _remarks,
            decoration: const InputDecoration(labelText: 'Remarks'),
            onChanged: (_) => _autosaveDraft(),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: result == null
                  ? Text(
                      error ?? '',
                      style: TextStyle(color: theme.colorScheme.error),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quantity out: '
                          '${Formatters.liters(result.quantityOutLiters)}',
                        ),
                        Text(
                          'Quantity in: '
                          '${Formatters.liters(result.quantityInLiters)}',
                        ),
                        Text(
                          'Difference: '
                          '${Formatters.liters(result.differenceLiters)}'
                          '${result.differencePercent == null ? '' : ' (${result.differencePercent!.toStringAsFixed(2)}%)'}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        if (result.destUllageAfterLiters != null)
                          Text(
                            'Destination ullage after: '
                            '${Formatters.liters(result.destUllageAfterLiters!)}',
                          ),
                        for (final w in result.warnings)
                          Text(
                            w,
                            style: TextStyle(color: theme.colorScheme.error),
                          ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: result == null ? null : _save,
            icon: const Icon(Icons.save),
            label: const Text('Save transfer log'),
          ),
          const SizedBox(height: 24),
          Text(
            'Transfer logs',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (_logs.isEmpty) const Text('No transfer logs yet.'),
          for (final log in _logs)
            ListTile(
              title: Text('${log.sourceTankName} → ${log.destTankName}'),
              subtitle: Text(
                '${log.dateTime.toIso8601String().substring(0, 16)}'
                '${log.productName == null ? '' : ' • ${log.productName}'}'
                '\nOut ${Formatters.liters(log.quantityOutLiters)} • '
                'In ${Formatters.liters(log.quantityInLiters)} • '
                'Diff ${Formatters.liters(log.differenceLiters)}'
                '${log.remarks.isEmpty ? '' : '\n${log.remarks}'}',
              ),
              isThreeLine: true,
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Delete log',
                onPressed: () async {
                  final ops = AppServices.of(context).operations;
                  await ops.deleteTransferLog(log.id);
                  final logs = await ops.listTransferLogs();
                  if (mounted) setState(() => _logs = logs);
                },
              ),
            ),
        ],
      ),
    );
  }
}
