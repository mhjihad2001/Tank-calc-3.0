import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/n2_engine.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import '../../domain/entities/tank.dart';
import 'process_common.dart';

/// N2 Water Column: height -> volume interpolation on the tank's N2
/// table (imported from backup calibration.n2 or pasted here).
class N2Screen extends StatefulWidget {
  const N2Screen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<N2Screen> createState() => _N2ScreenState();
}

class _N2ScreenState extends State<N2Screen> {
  List<Tank> _tanks = const [];
  Map<String, List<List<double>>> _rowsByTank = const {};
  List<N2Reading> _readings = const [];
  String? _tankName;
  final _height = TextEditingController();
  bool _loaded = false;

  List<N2Row> get _table => [
    for (final pair in _rowsByTank[_tankName] ?? const <List<double>>[])
      N2Row(heightMm: pair[0], volume: pair[1]),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final tanks = await services.repository.listTanks();
    final rows = await services.process.listN2RowsByTank();
    final readings = await services.process.listN2Readings();
    if (!mounted) return;
    final names = <String>{for (final t in tanks) t.name, ...rows.keys}.toList()
      ..sort();
    setState(() {
      _tanks = tanks;
      _rowsByTank = rows;
      _readings = readings;
      _tankName = names.firstOrNull;
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('n2_column', ''))?.payloadJson;
    if (payload != null && mounted) {
      try {
        final d = jsonDecode(payload) as Map<String, dynamic>;
        setState(() {
          if (names.contains(d['tankName'])) {
            _tankName = d['tankName'] as String;
          }
          _height.text = '${d['height'] ?? ''}';
        });
      } on FormatException {
        // Corrupt draft: start fresh.
      }
    }
  }

  void _autosave() {
    unawaited(
      AppServices.of(context).operations.saveDraft(
        SavedDraft(
          id: 'draft-n2',
          moduleKey: 'n2_column',
          moduleTitle: 'N2 Water Column',
          payloadJson: jsonEncode({
            'tankName': _tankName,
            'height': _height.text,
          }),
        ),
      ),
    );
    setState(() {});
  }

  ({N2Result? result, String? error}) _compute() {
    final height = parseNum(_height);
    if (height == null || _tankName == null) {
      return (result: null, error: null);
    }
    try {
      return (result: N2Engine.volumeAtHeight(_table, height), error: null);
    } on EngineException catch (e) {
      return (result: null, error: e.message);
    }
  }

  Future<void> _editTable() async {
    final tankName = _tankName;
    if (tankName == null) return;
    final controller = TextEditingController(
      text: [
        for (final pair in _rowsByTank[tankName] ?? const <List<double>>[])
          '${pair[0]}, ${pair[1]}',
      ].join('\n'),
    );
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('N2 table — $tankName'),
        content: TextField(
          controller: controller,
          maxLines: 12,
          decoration: const InputDecoration(
            hintText: 'height_mm, volume\n0, 0\n100, 1250',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save table'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final rows = <List<double>>[];
    for (final line in controller.text.split('\n')) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;
      final parts = trimmed.split(RegExp(r'[,;\t ]+'));
      if (parts.length < 2) continue;
      final h = NumberParser.tryParse(parts[0]);
      final v = NumberParser.tryParse(parts[1]);
      if (h != null && v != null) rows.add([h, v]);
    }
    try {
      N2Engine.validateTable([
        for (final pair in rows) N2Row(heightMm: pair[0], volume: pair[1]),
      ]);
    } on EngineException catch (e) {
      if (mounted) showSnack(context, e.message);
      return;
    }
    if (!mounted) return;
    final services = AppServices.of(context);
    await services.process.saveN2Rows(tankName, rows);
    final updated = await services.process.listN2RowsByTank();
    if (!mounted) return;
    setState(() => _rowsByTank = updated);
    showSnack(context, 'N2 table saved (${rows.length} rows).');
  }

  Future<void> _saveReading(N2Result result) async {
    final services = AppServices.of(context);
    await services.process.saveN2Reading(
      N2Reading(
        id: 'n2-${DateTime.now().millisecondsSinceEpoch}',
        tankName: _tankName ?? '',
        heightMm: parseNumOr0(_height),
        volume: result.volume,
        dateTime: nowDateTimeStr(),
        payloadJson: jsonEncode({
          'tankName': _tankName,
          'heightMm': parseNumOr0(_height),
          'volume': result.volume,
          'dateTime': nowDateTimeStr(),
        }),
      ),
    );
    final readings = await services.process.listN2Readings();
    if (!mounted) return;
    setState(() => _readings = readings);
    showSnack(context, 'N2 reading saved.');
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('N2 Water Column')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final names = <String>{
      for (final t in _tanks) t.name,
      ..._rowsByTank.keys,
    }.toList()..sort();
    final (:result, :error) = _compute();
    return Scaffold(
      appBar: AppBar(title: const Text('N2 Water Column')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            title: 'Tank & height',
            children: [
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _tankName,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'N2 tank',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        for (final name in names)
                          DropdownMenuItem(value: name, child: Text(name)),
                      ],
                      onChanged: (v) {
                        _tankName = v;
                        _autosave();
                      },
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit N2 table',
                    icon: const Icon(Icons.table_chart_outlined),
                    onPressed: _tankName == null ? null : _editTable,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _table.isEmpty
                    ? 'No N2 table for this tank yet — paste one with the '
                          'table button or import a backup.'
                    : 'Table: ${_table.length} rows, '
                          '${_table.first.heightMm}–${_table.last.heightMm} mm.',
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 12),
              NumField(
                controller: _height,
                label: 'Water column height (mm)',
                onChanged: (_) => _autosave(),
              ),
            ],
          ),
          if (error != null) WarningsBox(warnings: [error]),
          if (result != null)
            SectionCard(
              title: 'Result',
              children: [
                Text(
                  'N2 volume: ${Formatters.number(result.volume)}',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(result.breakdown),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => _saveReading(result),
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Save reading'),
                ),
              ],
            ),
          if (_readings.isNotEmpty)
            SectionCard(
              title: 'Saved readings',
              children: [
                for (final r in _readings)
                  ListTile(
                    dense: true,
                    title: Text('${r.tankName} — ${r.dateTime}'),
                    subtitle: Text(
                      '${Formatters.number(r.heightMm)} mm → '
                      '${Formatters.number(r.volume)}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final services = AppServices.of(context);
                        if (!await confirmDelete(context, 'this reading')) {
                          return;
                        }
                        if (!context.mounted) return;
                        await services.process.deleteN2Reading(r.id);
                        final readings = await services.process
                            .listN2Readings();
                        if (mounted) setState(() => _readings = readings);
                      },
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
