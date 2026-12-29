import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../domain/engines/cru_engine.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import 'process_common.dart';

class _BedRow {
  _BedRow(this.id, String name, double weight, double tin, double tout)
    : name = TextEditingController(text: name),
      weight = TextEditingController(text: '$weight'),
      tin = TextEditingController(text: '$tin'),
      tout = TextEditingController(text: '$tout');

  final String id;
  final TextEditingController name;
  final TextEditingController weight;
  final TextEditingController tin;
  final TextEditingController tout;
}

/// CRU WAIT: reactor bed WAIT/WABT, SOR WAIT + activity loss
/// (Fig 22 + corrections), change estimator, WHSV/MABP tools.
class CruScreen extends StatefulWidget {
  const CruScreen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<CruScreen> createState() => _CruScreenState();
}

class _CruScreenState extends State<CruScreen> {
  List<_BedRow> _beds = [];
  List<CruRecord> _records = const [];
  CruLookupTables _tables = const CruLookupTables();
  PressureUnit _pressureUnit = PressureUnit.barG;
  final _ron = TextEditingController();
  final _an = TextEditingController();
  final _pressure = TextEditingController();
  final _whsv = TextEditingController();
  final _mabp = TextEditingController();
  final _actualWait = TextEditingController();
  final _feedRate = TextEditingController();
  final _sg = TextEditingController();
  FeedRateUnit _feedUnit = FeedRateUnit.tonnesPerHour;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final beds = await services.process.listCruBeds();
    final records = await services.process.listCruRecords();
    final tablesJson = await services.process.getCruTablesJson();
    if (!mounted) return;
    setState(() {
      _beds = beds.isEmpty
          ? [
              _BedRow('bed-1', 'R-301', 10, 490, 430),
              _BedRow('bed-2', 'R-302', 15, 495, 435),
              _BedRow('bed-3', 'R-303', 20, 500, 440),
            ]
          : [
              for (final b in beds)
                _BedRow(
                  b.id,
                  b.name,
                  b.catalystWeightTonnes,
                  b.inletTempC,
                  b.outletTempC,
                ),
            ];
      _records = records;
      if (tablesJson != null) {
        try {
          final decoded = jsonDecode(tablesJson);
          if (decoded is Map<String, dynamic>) {
            _tables = CruLookupTables.fromJson(decoded);
          }
        } on FormatException {
          // Keep defaults.
        }
      }
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('cru_wait', ''))?.payloadJson;
    if (payload != null && mounted) {
      try {
        final d = jsonDecode(payload) as Map<String, dynamic>;
        setState(() {
          _ron.text = '${d['ron'] ?? ''}';
          _an.text = '${d['an'] ?? ''}';
          _pressure.text = '${d['pressure'] ?? ''}';
          _pressureUnit = PressureUnit.fromCode(d['pressureUnit'] as String?);
          _whsv.text = '${d['whsv'] ?? ''}';
          _mabp.text = '${d['mabp'] ?? ''}';
          _actualWait.text = '${d['actualWait'] ?? ''}';
          _feedRate.text = '${d['feedRate'] ?? ''}';
          _sg.text = '${d['sg'] ?? ''}';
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
          id: 'draft-cru',
          moduleKey: 'cru_wait',
          moduleTitle: 'CRU WAIT',
          payloadJson: jsonEncode({
            'ron': _ron.text,
            'an': _an.text,
            'pressure': _pressure.text,
            'pressureUnit': _pressureUnit.code,
            'whsv': _whsv.text,
            'mabp': _mabp.text,
            'actualWait': _actualWait.text,
            'feedRate': _feedRate.text,
            'sg': _sg.text,
          }),
        ),
      ),
    );
    setState(() {});
  }

  List<CruBedInput> get _bedInputs => [
    for (final b in _beds)
      CruBedInput(
        name: b.name.text.trim(),
        catalystWeightTonnes: parseNumOr0(b.weight),
        inletTempC: parseNumOr0(b.tin),
        outletTempC: parseNumOr0(b.tout),
      ),
  ];

  ({double? wait, double? wabt, String? error}) _bedResult() {
    try {
      return (
        wait: CruEngine.wait(_bedInputs),
        wabt: CruEngine.wabt(_bedInputs),
        error: null,
      );
    } on EngineException catch (e) {
      return (wait: null, wabt: null, error: e.message);
    }
  }

  ({SorResult? result, String? error}) _sorResult(double? actualWait) {
    final ron = parseNum(_ron);
    final an = parseNum(_an);
    final pressure = parseNum(_pressure);
    final whsv = parseNum(_whsv);
    final mabp = parseNum(_mabp);
    if ([ron, an, pressure, whsv, mabp, actualWait].contains(null)) {
      return (result: null, error: null);
    }
    try {
      return (
        result: CruEngine.sorWaitAndActivity(
          ron: ron!,
          an: an!,
          pressure: pressure!,
          pressureUnit: _pressureUnit,
          whsv: whsv!,
          mabp: mabp!,
          actualWait: actualWait!,
          tables: _tables,
        ),
        error: null,
      );
    } on EngineException catch (e) {
      return (result: null, error: e.message);
    }
  }

  double? _whsvTool() {
    final feed = parseNum(_feedRate);
    final sg = parseNum(_sg);
    final catalyst = _bedInputs.fold(0.0, (s, b) => s + b.catalystWeightTonnes);
    if (feed == null || sg == null || catalyst <= 0) return null;
    try {
      return CruEngine.whsv(
        feedRate: feed,
        feedUnit: _feedUnit,
        specificGravity: sg,
        catalystTonnes: catalyst,
      );
    } on EngineException {
      return null;
    }
  }

  Future<void> _saveBeds() async {
    final services = AppServices.of(context);
    for (var i = 0; i < _beds.length; i++) {
      final b = _beds[i];
      await services.process.saveCruBed(
        CruBed(
          id: b.id,
          name: b.name.text.trim().isEmpty
              ? 'Bed ${i + 1}'
              : b.name.text.trim(),
          catalystWeightTonnes: parseNumOr0(b.weight),
          inletTempC: parseNumOr0(b.tin),
          outletTempC: parseNumOr0(b.tout),
          sortOrder: i,
        ),
      );
    }
    if (mounted) showSnack(context, 'Reactor beds saved.');
  }

  Future<void> _saveRecord(SorResult sor, double actualWait) async {
    final services = AppServices.of(context);
    await services.process.saveCruRecord(
      CruRecord(
        id: 'cru-${DateTime.now().millisecondsSinceEpoch}',
        dateTime: nowDateTimeStr(),
        ronClear: parseNum(_ron),
        actualWait: actualWait,
        correctedSorWait: sor.correctedSorWait,
        activityLoss: sor.activityLoss,
        payloadJson: jsonEncode({
          'dateTime': nowDateTimeStr(),
          'ronClear': parseNum(_ron),
          'anIndex': parseNum(_an),
          'pressureVal': parseNum(_pressure),
          'pressureUnit': _pressureUnit.code,
          'whsv': parseNum(_whsv),
          'mabp': parseNum(_mabp),
          'actualWait': actualWait,
          'sorWaitBase': sor.sorWaitBase,
          'pressCorr': sor.pressureCorrection,
          'whsvCorr': sor.whsvCorrection,
          'mabpCorr': sor.mabpCorrection,
          'correctedSorWait': sor.correctedSorWait,
          'activityLoss': sor.activityLoss,
        }),
      ),
    );
    final records = await services.process.listCruRecords();
    if (!mounted) return;
    setState(() => _records = records);
    showSnack(context, 'CRU activity record saved.');
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('CRU WAIT')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final beds = _bedResult();
    final actualWait = parseNum(_actualWait) ?? beds.wait;
    final sor = _sorResult(actualWait);
    final whsvTool = _whsvTool();
    return Scaffold(
      appBar: AppBar(title: const Text('CRU WAIT')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            title: 'Reactor beds',
            children: [
              for (var i = 0; i < _beds.length; i++) ...[
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: NumField(
                        controller: _beds[i].name,
                        label: 'Bed',
                        onChanged: (_) => _autosave(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: NumField(
                        controller: _beds[i].weight,
                        label: 'Catalyst (t)',
                        onChanged: (_) => _autosave(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: NumField(
                        controller: _beds[i].tin,
                        label: 'Tin (°C)',
                        onChanged: (_) => _autosave(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: NumField(
                        controller: _beds[i].tout,
                        label: 'Tout (°C)',
                        onChanged: (_) => _autosave(),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () => setState(() => _beds.removeAt(i)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: () => setState(
                      () => _beds.add(
                        _BedRow(
                          'bed-${DateTime.now().millisecondsSinceEpoch}',
                          'Bed ${_beds.length + 1}',
                          10,
                          490,
                          430,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text('Add bed'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _saveBeds,
                    child: const Text('Save beds'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (beds.error != null)
                Text(beds.error!, style: const TextStyle(color: Colors.red))
              else
                Text(
                  'WAIT ${beds.wait!.toStringAsFixed(1)} °C · '
                  'WABT ${beds.wabt!.toStringAsFixed(1)} °C',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
            ],
          ),
          SectionCard(
            title: 'SOR WAIT & activity',
            children: [
              Row(
                children: [
                  Expanded(
                    child: NumField(
                      controller: _ron,
                      label: 'RON clear',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _an,
                      label: 'A+0.85N (vol%)',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: NumField(
                      controller: _pressure,
                      label: 'Pressure',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<PressureUnit>(
                      initialValue: _pressureUnit,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Unit',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        for (final u in PressureUnit.values)
                          DropdownMenuItem(value: u, child: Text(u.label)),
                      ],
                      onChanged: (v) {
                        if (v != null) _pressureUnit = v;
                        _autosave();
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: NumField(
                      controller: _whsv,
                      label: 'WHSV (hr⁻¹)',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _mabp,
                      label: 'MABP (°C)',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _actualWait,
                      label: 'Actual WAIT (blank = beds)',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                ],
              ),
              if (sor.error != null) ...[
                const SizedBox(height: 8),
                Text(sor.error!, style: const TextStyle(color: Colors.red)),
              ],
              if (sor.result != null) ...[
                const SizedBox(height: 12),
                _line(
                  'SOR WAIT base (Fig 22)',
                  '${sor.result!.sorWaitBase.toStringAsFixed(1)} °C',
                ),
                _line(
                  'Pressure correction',
                  '${sor.result!.pressureCorrection.toStringAsFixed(1)} °C',
                ),
                _line(
                  'WHSV correction',
                  '${sor.result!.whsvCorrection.toStringAsFixed(1)} °C',
                ),
                _line(
                  'MABP correction',
                  '${sor.result!.mabpCorrection.toStringAsFixed(1)} °C',
                ),
                _line(
                  'Corrected SOR WAIT',
                  '${sor.result!.correctedSorWait.toStringAsFixed(1)} °C',
                ),
                _line(
                  'Activity loss',
                  '${sor.result!.activityLoss.toStringAsFixed(1)} °C',
                ),
                for (final w in sor.result!.warnings)
                  Text(w, style: const TextStyle(color: Colors.orange)),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: actualWait == null
                      ? null
                      : () => _saveRecord(sor.result!, actualWait),
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Save activity record'),
                ),
              ],
            ],
          ),
          SectionCard(
            title: 'WHSV tool',
            children: [
              Row(
                children: [
                  Expanded(
                    child: NumField(
                      controller: _feedRate,
                      label: 'Feed rate',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<FeedRateUnit>(
                      initialValue: _feedUnit,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Unit',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        for (final u in FeedRateUnit.values)
                          DropdownMenuItem(value: u, child: Text(u.label)),
                      ],
                      onChanged: (v) {
                        if (v != null) _feedUnit = v;
                        _autosave();
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _sg,
                      label: 'SG (0.75 or 750)',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                ],
              ),
              if (whsvTool != null) ...[
                const SizedBox(height: 8),
                Text(
                  'WHSV ${whsvTool.toStringAsFixed(3)} hr⁻¹ '
                  '(catalyst ${_bedInputs.fold(0.0, (s, b) => s + b.catalystWeightTonnes).toStringAsFixed(1)} t)',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ],
          ),
          if (_records.isNotEmpty)
            SectionCard(
              title: 'Activity records',
              children: [
                for (final r in _records)
                  ListTile(
                    dense: true,
                    title: Text(r.dateTime),
                    subtitle: Text(
                      'RON ${r.ronClear ?? '—'} · Actual WAIT '
                      '${r.actualWait?.toStringAsFixed(1) ?? '—'} °C · '
                      'SOR ${r.correctedSorWait?.toStringAsFixed(1) ?? '—'} °C · '
                      'Loss ${r.activityLoss?.toStringAsFixed(1) ?? '—'} °C',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final services = AppServices.of(context);
                        if (!await confirmDelete(context, 'this record')) {
                          return;
                        }
                        if (!context.mounted) return;
                        await services.process.deleteCruRecord(r.id);
                        final records = await services.process.listCruRecords();
                        if (mounted) setState(() => _records = records);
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
}
