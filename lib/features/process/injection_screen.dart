import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/injection_engine.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import 'process_common.dart';

/// Chemical Injection: wt-ppm dosing from basis stream rate, chemical
/// density/active fraction/element factor and dosing-tank level drop.
/// Chemicals and dosing tanks are master data in the DB.
class InjectionScreen extends StatefulWidget {
  const InjectionScreen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<InjectionScreen> createState() => _InjectionScreenState();
}

class _InjectionScreenState extends State<InjectionScreen> {
  List<Chemical> _chemicals = const [];
  List<DosingTank> _dosingTanks = const [];
  List<InjectionRecord> _records = const [];
  String? _chemicalId;
  String? _dosingTankId;
  final _basis = TextEditingController();
  final _doseLHr = TextEditingController();
  final _mmPerDay = TextEditingController();
  bool _loaded = false;

  Chemical? get _chemical =>
      _chemicals.where((c) => c.id == _chemicalId).firstOrNull;
  DosingTank? get _dosingTank =>
      _dosingTanks.where((t) => t.id == _dosingTankId).firstOrNull;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final chemicals = await services.process.listChemicals();
    final dosingTanks = await services.process.listDosingTanks();
    final records = await services.process.listInjectionRecords();
    if (!mounted) return;
    setState(() {
      _chemicals = chemicals;
      _dosingTanks = dosingTanks;
      _records = records;
      _chemicalId = chemicals.firstOrNull?.id;
      _dosingTankId = dosingTanks.firstOrNull?.id;
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('injection', ''))?.payloadJson;
    if (payload != null && mounted) {
      try {
        final d = jsonDecode(payload) as Map<String, dynamic>;
        setState(() {
          if (_chemicals.any((c) => c.id == d['chemicalId'])) {
            _chemicalId = d['chemicalId'] as String;
          }
          if (_dosingTanks.any((t) => t.id == d['dosingTankId'])) {
            _dosingTankId = d['dosingTankId'] as String;
          }
          _basis.text = '${d['basis'] ?? ''}';
          _doseLHr.text = '${d['doseLHr'] ?? ''}';
          _mmPerDay.text = '${d['mmPerDay'] ?? ''}';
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
          id: 'draft-injection',
          moduleKey: 'injection',
          moduleTitle: 'Chemical Injection',
          payloadJson: jsonEncode({
            'chemicalId': _chemicalId,
            'dosingTankId': _dosingTankId,
            'basis': _basis.text,
            'doseLHr': _doseLHr.text,
            'mmPerDay': _mmPerDay.text,
          }),
        ),
      ),
    );
    setState(() {});
  }

  double? get _litresPerMm {
    final tank = _dosingTank;
    if (tank == null) return null;
    try {
      return InjectionEngine.litresPerMm(
        diameterMm: tank.diameterMm,
        overrideLitresPerMm: tank.overrideLitresPerMm,
      );
    } on EngineException {
      return null;
    }
  }

  ({double? ppm, String? status, String? error, double? doseLHr}) _compute() {
    final chem = _chemical;
    final basis = parseNum(_basis);
    if (chem == null) {
      return (ppm: null, status: null, error: null, doseLHr: null);
    }
    if (basis == null) {
      return (ppm: null, status: null, error: null, doseLHr: null);
    }
    try {
      var dose = parseNum(_doseLHr);
      final mm = parseNum(_mmPerDay);
      final lpm = _litresPerMm;
      if (dose == null && mm != null && lpm != null) {
        dose = InjectionEngine.litersPerHourFromMmPerDay(
          mmPerDay: mm,
          litresPerMmValue: lpm,
        );
      }
      if (dose == null) {
        return (ppm: null, status: null, error: null, doseLHr: null);
      }
      final ppm = InjectionEngine.wtPpm(
        doseLitersPerHour: dose,
        basisStreamKgHr: basis,
        densityKgL: chem.densityKgL,
        activeFractionPercent: chem.activeFractionPercent,
        elementFactor: chem.elementFactor,
      );
      final status = chem.maxPpm > 0
          ? InjectionEngine.statusFor(
              wtPpmValue: ppm,
              minPpm: chem.minPpm,
              maxPpm: chem.maxPpm,
            )
          : null;
      return (ppm: ppm, status: status, error: null, doseLHr: dose);
    } on EngineException catch (e) {
      return (ppm: null, status: null, error: e.message, doseLHr: null);
    }
  }

  double? _required(double ppm) {
    final chem = _chemical;
    final basis = parseNum(_basis);
    if (chem == null || basis == null) return null;
    try {
      return InjectionEngine.requiredLitersPerHour(
        targetWtPpm: ppm,
        basisStreamKgHr: basis,
        densityKgL: chem.densityKgL,
        activeFractionPercent: chem.activeFractionPercent,
        elementFactor: chem.elementFactor,
      );
    } on EngineException {
      return null;
    }
  }

  Future<void> _addChemical() async {
    final name = TextEditingController();
    final density = TextEditingController();
    final active = TextEditingController(text: '100');
    final element = TextEditingController(text: '1');
    final target = TextEditingController();
    final min = TextEditingController();
    final max = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add chemical'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              NumField(controller: name, label: 'Name'),
              const SizedBox(height: 8),
              NumField(controller: density, label: 'Density (kg/L or kg/m³)'),
              const SizedBox(height: 8),
              NumField(controller: active, label: 'Active fraction %'),
              const SizedBox(height: 8),
              NumField(controller: element, label: 'Element factor (0–1)'),
              const SizedBox(height: 8),
              NumField(controller: target, label: 'Target wt-ppm'),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: NumField(controller: min, label: 'Min ppm'),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(controller: max, label: 'Max ppm'),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      final densityKgL = InjectionEngine.normalizeDensityKgL(
        parseNum(density) ?? 0,
      );
      final chemical = Chemical(
        id: 'chem-${DateTime.now().millisecondsSinceEpoch}',
        name: name.text.trim(),
        densityKgL: densityKgL,
        activeFractionPercent: parseNumOr0(active),
        elementFactor: parseNum(element) ?? 1,
        targetWtPpm: parseNumOr0(target),
        minPpm: parseNumOr0(min),
        maxPpm: parseNumOr0(max),
      );
      if (chemical.name.isEmpty) {
        showSnack(context, 'Chemical name is required.');
        return;
      }
      await AppServices.of(context).process.saveChemical(chemical);
      await _load();
      if (mounted) setState(() => _chemicalId = chemical.id);
    } on EngineException catch (e) {
      if (mounted) showSnack(context, e.message);
    }
  }

  Future<void> _addDosingTank() async {
    final name = TextEditingController();
    final diameter = TextEditingController();
    final height = TextEditingController();
    final override = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add dosing tank'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NumField(controller: name, label: 'Name'),
            const SizedBox(height: 8),
            NumField(controller: diameter, label: 'Diameter (mm)'),
            const SizedBox(height: 8),
            NumField(controller: height, label: 'Height (mm)'),
            const SizedBox(height: 8),
            NumField(
              controller: override,
              label: 'Litres/mm override (optional)',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final tank = DosingTank(
      id: 'dosing-${DateTime.now().millisecondsSinceEpoch}',
      name: name.text.trim(),
      diameterMm: parseNumOr0(diameter),
      heightMm: parseNumOr0(height),
      overrideLitresPerMm: parseNum(override),
      linkedChemicalName: _chemical?.name ?? '',
    );
    if (tank.name.isEmpty) {
      showSnack(context, 'Dosing tank name is required.');
      return;
    }
    await AppServices.of(context).process.saveDosingTank(tank);
    await _load();
    if (mounted) setState(() => _dosingTankId = tank.id);
  }

  Future<void> _saveRecord() async {
    final chem = _chemical;
    final computed = _compute();
    if (chem == null || computed.ppm == null) {
      showSnack(context, 'Enter basis stream and dose first.');
      return;
    }
    final lpm = _litresPerMm;
    final mmPerDay =
        parseNum(_mmPerDay) ??
        (lpm == null
            ? null
            : InjectionEngine.mmPerDayFromLitersPerHour(
                litersPerHour: computed.doseLHr!,
                litresPerMmValue: lpm,
              ));
    final services = AppServices.of(context);
    await services.process.saveInjectionRecord(
      InjectionRecord(
        id: 'inj-${DateTime.now().millisecondsSinceEpoch}',
        dateStr: todayStr(),
        chemicalName: chem.name,
        tankName: _dosingTank?.name ?? '',
        dosingLitersPerHour: computed.doseLHr,
        dosingMmPerDay: mmPerDay,
        basisStreamKgHr: parseNum(_basis),
        wtPpm: computed.ppm,
        status: computed.status ?? '',
        payloadJson: jsonEncode({
          'date': todayStr(),
          'chemicalName': chem.name,
          'tankName': _dosingTank?.name ?? '',
          'dosingLHr': computed.doseLHr,
          'dosingMmDay': mmPerDay,
          'basisStreamKgHr': parseNum(_basis),
          'wtPpm': computed.ppm,
          'status': computed.status ?? '',
        }),
      ),
    );
    final records = await services.process.listInjectionRecords();
    if (!mounted) return;
    setState(() => _records = records);
    showSnack(context, 'Injection record saved.');
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chemical Injection')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final computed = _compute();
    final chem = _chemical;
    final lpm = _litresPerMm;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chemical Injection'),
        actions: [
          IconButton(
            tooltip: 'Save daily record',
            icon: const Icon(Icons.save_outlined),
            onPressed: _saveRecord,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            title: 'Chemical & dosing tank',
            children: [
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _chemicalId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Chemical',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        for (final c in _chemicals)
                          DropdownMenuItem(value: c.id, child: Text(c.name)),
                      ],
                      onChanged: (v) {
                        _chemicalId = v;
                        _autosave();
                      },
                    ),
                  ),
                  IconButton(
                    tooltip: 'Add chemical',
                    icon: const Icon(Icons.add),
                    onPressed: _addChemical,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _dosingTankId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Dosing tank',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        for (final t in _dosingTanks)
                          DropdownMenuItem(value: t.id, child: Text(t.name)),
                      ],
                      onChanged: (v) {
                        _dosingTankId = v;
                        _autosave();
                      },
                    ),
                  ),
                  IconButton(
                    tooltip: 'Add dosing tank',
                    icon: const Icon(Icons.add),
                    onPressed: _addDosingTank,
                  ),
                ],
              ),
              if (chem != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Density ${chem.densityKgL} kg/L · active '
                    '${chem.activeFractionPercent}% · element factor '
                    '${chem.elementFactor} · target ${chem.targetWtPpm} ppm '
                    '(${chem.minPpm}–${chem.maxPpm})'
                    '${lpm == null ? '' : ' · ${lpm.toStringAsFixed(4)} L/mm'}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              if (_chemicals.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    'No chemicals yet — add one with + or import a backup.',
                  ),
                ),
            ],
          ),
          SectionCard(
            title: 'Dose',
            children: [
              NumField(
                controller: _basis,
                label: 'Basis stream rate (kg/hr)',
                onChanged: (_) => _autosave(),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: NumField(
                      controller: _doseLHr,
                      label: 'Dose (L/hr)',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _mmPerDay,
                      label: 'or level drop (mm/day)',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (computed.error != null) WarningsBox(warnings: [computed.error!]),
          if (computed.ppm != null)
            SectionCard(
              title: 'Result',
              children: [
                _line(
                  'Achieved',
                  '${computed.ppm!.toStringAsFixed(3)} wt-ppm'
                      '${computed.status == null ? '' : ' (${computed.status})'}',
                ),
                _line(
                  'Dose',
                  '${computed.doseLHr!.toStringAsFixed(3)} L/hr · '
                      '${Formatters.number(computed.doseLHr! * 24 * (chem?.densityKgL ?? 0))} kg/day',
                ),
                if (lpm != null)
                  _line(
                    'Level drop',
                    '${InjectionEngine.mmPerDayFromLitersPerHour(litersPerHour: computed.doseLHr!, litresPerMmValue: lpm).toStringAsFixed(2)} mm/day',
                  ),
                if (chem != null && chem.maxPpm > 0) ...[
                  const Divider(),
                  _line(
                    'Required for min ${chem.minPpm} ppm',
                    '${_required(chem.minPpm)?.toStringAsFixed(3) ?? '—'} L/hr',
                  ),
                  _line(
                    'Required for target ${chem.targetWtPpm} ppm',
                    '${_required(chem.targetWtPpm)?.toStringAsFixed(3) ?? '—'} L/hr',
                  ),
                  _line(
                    'Required for max ${chem.maxPpm} ppm',
                    '${_required(chem.maxPpm)?.toStringAsFixed(3) ?? '—'} L/hr',
                  ),
                ],
              ],
            ),
          if (_records.isNotEmpty)
            SectionCard(
              title: 'Daily injection records',
              children: [
                for (final r in _records)
                  ListTile(
                    dense: true,
                    title: Text('${r.dateStr} — ${r.chemicalName}'),
                    subtitle: Text(
                      '${r.tankName} · ${r.dosingLitersPerHour?.toStringAsFixed(3) ?? '—'} L/hr · '
                      '${r.wtPpm?.toStringAsFixed(2) ?? '—'} ppm ${r.status}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final services = AppServices.of(context);
                        if (!await confirmDelete(context, 'this record')) {
                          return;
                        }
                        if (!context.mounted) return;
                        await services.process.deleteInjectionRecord(r.id);
                        final records = await services.process
                            .listInjectionRecords();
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
