import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/solution_engine.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/process.dart';
import 'process_common.dart';

/// Solution Making: batch dilution recipes by volume-% or weight-%
/// (kept distinct), presets and saved batches.
class SolutionScreen extends StatefulWidget {
  const SolutionScreen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<SolutionScreen> createState() => _SolutionScreenState();
}

class _SolutionScreenState extends State<SolutionScreen> {
  List<SolutionPreset> _presets = const [];
  List<SolutionBatch> _batches = const [];
  String? _presetId;
  StrengthBasis _basis = StrengthBasis.volume;
  final _neatName = TextEditingController(text: 'DMDS');
  final _neatDensity = TextEditingController(text: '1.06');
  final _solventName = TextEditingController(text: 'HN+LN');
  final _solventDensity = TextEditingController(text: '0.74');
  final _strength = TextEditingController(text: '16.5');
  final _purity = TextEditingController(text: '100');
  final _totalVolume = TextEditingController();
  final _tankName = TextEditingController();
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final presets = await services.process.listSolutionPresets();
    final batches = await services.process.listSolutionBatches();
    if (!mounted) return;
    setState(() {
      _presets = presets;
      _batches = batches;
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('solution', ''))?.payloadJson;
    if (payload != null && mounted) {
      try {
        final d = jsonDecode(payload) as Map<String, dynamic>;
        setState(() {
          _basis = StrengthBasis.fromCode(d['basis'] as String?);
          _neatName.text = '${d['neatName'] ?? _neatName.text}';
          _neatDensity.text = '${d['neatDensity'] ?? _neatDensity.text}';
          _solventName.text = '${d['solventName'] ?? _solventName.text}';
          _solventDensity.text =
              '${d['solventDensity'] ?? _solventDensity.text}';
          _strength.text = '${d['strength'] ?? _strength.text}';
          _purity.text = '${d['purity'] ?? _purity.text}';
          _totalVolume.text = '${d['totalVolume'] ?? ''}';
          _tankName.text = '${d['tankName'] ?? ''}';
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
          id: 'draft-solution',
          moduleKey: 'solution',
          moduleTitle: 'Solution Making',
          payloadJson: jsonEncode({
            'basis': _basis.code,
            'neatName': _neatName.text,
            'neatDensity': _neatDensity.text,
            'solventName': _solventName.text,
            'solventDensity': _solventDensity.text,
            'strength': _strength.text,
            'purity': _purity.text,
            'totalVolume': _totalVolume.text,
            'tankName': _tankName.text,
          }),
        ),
      ),
    );
    setState(() {});
  }

  ({SolutionResult? result, String? error}) _compute() {
    final total = parseNum(_totalVolume);
    if (total == null) return (result: null, error: null);
    try {
      return (
        result: SolutionEngine.forTotalVolume(
          totalVolumeLiters: total,
          strengthPercent: parseNumOr0(_strength),
          basis: _basis,
          neatDensityKgL: parseNumOr0(_neatDensity),
          solventDensityKgL: parseNumOr0(_solventDensity),
          purityPercent: parseNum(_purity) ?? 100,
        ),
        error: null,
      );
    } on EngineException catch (e) {
      return (result: null, error: e.message);
    }
  }

  void _applyPreset(SolutionPreset preset) {
    setState(() {
      _presetId = preset.id;
      _neatName.text = preset.neatChemicalName;
      _neatDensity.text = '${preset.neatDensityKgL}';
      _solventName.text = preset.solventName;
      _strength.text = '${preset.strengthPercent}';
      _basis = StrengthBasis.fromCode(preset.basis);
      _tankName.text = preset.defaultTankName;
    });
    _autosave();
  }

  Future<void> _savePreset() async {
    final preset = SolutionPreset(
      id: _presetId ?? 'preset-${DateTime.now().millisecondsSinceEpoch}',
      name: '${_neatName.text.trim()} ${_strength.text.trim()}%',
      neatChemicalName: _neatName.text.trim(),
      neatDensityKgL: parseNumOr0(_neatDensity),
      solventName: _solventName.text.trim(),
      strengthPercent: parseNumOr0(_strength),
      basis: _basis.code,
      defaultTankName: _tankName.text.trim(),
    );
    final services = AppServices.of(context);
    await services.process.saveSolutionPreset(preset);
    final presets = await services.process.listSolutionPresets();
    if (!mounted) return;
    setState(() {
      _presets = presets;
      _presetId = preset.id;
    });
    showSnack(context, 'Preset "${preset.name}" saved.');
  }

  Future<void> _saveBatch(SolutionResult result) async {
    final services = AppServices.of(context);
    await services.process.saveSolutionBatch(
      SolutionBatch(
        id: 'batch-${DateTime.now().millisecondsSinceEpoch}',
        dateTime: nowDateTimeStr(),
        presetName: '${_neatName.text.trim()} ${_strength.text.trim()}%',
        plannedStrengthPercent: parseNumOr0(_strength),
        actualStrengthPercent: _basis == StrengthBasis.volume
            ? result.strengthVolumePercent
            : result.strengthWeightPercent,
        neatVolumeLiters: result.neatVolumeLiters,
        solventVolumeLiters: result.solventVolumeLiters,
        totalVolumeLiters: result.totalVolumeLiters,
        tankName: _tankName.text.trim(),
        payloadJson: jsonEncode({
          'dateTime': nowDateTimeStr(),
          'presetName': '${_neatName.text.trim()} ${_strength.text.trim()}%',
          'plannedStrengthPercent': parseNumOr0(_strength),
          'neatVolumeL': result.neatVolumeLiters,
          'solventVolumeL': result.solventVolumeLiters,
          'totalVolumeL': result.totalVolumeLiters,
          'tankName': _tankName.text.trim(),
          'chemicalName': _neatName.text.trim(),
          'basis': _basis.code,
        }),
      ),
    );
    final batches = await services.process.listSolutionBatches();
    if (!mounted) return;
    setState(() => _batches = batches);
    showSnack(context, 'Solution batch saved.');
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Solution Making')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final (:result, :error) = _compute();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Solution Making'),
        actions: [
          IconButton(
            tooltip: 'Save preset',
            icon: const Icon(Icons.bookmark_add_outlined),
            onPressed: _savePreset,
          ),
          IconButton(
            tooltip: 'Save batch',
            icon: const Icon(Icons.save_outlined),
            onPressed: result == null ? null : () => _saveBatch(result),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_presets.isNotEmpty)
            SectionCard(
              title: 'Presets',
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    for (final p in _presets)
                      ChoiceChip(
                        label: Text(p.name),
                        selected: _presetId == p.id,
                        onSelected: (_) => _applyPreset(p),
                      ),
                  ],
                ),
              ],
            ),
          SectionCard(
            title: 'Recipe',
            children: [
              Row(
                children: [
                  Expanded(
                    child: NumField(
                      controller: _neatName,
                      label: 'Neat chemical',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _neatDensity,
                      label: 'Neat density (kg/L)',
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
                      controller: _solventName,
                      label: 'Solvent',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _solventDensity,
                      label: 'Solvent density (kg/L)',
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
                      controller: _strength,
                      label: 'Target strength %',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _purity,
                      label: 'Neat purity %',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SegmentedButton<StrengthBasis>(
                segments: const [
                  ButtonSegment(
                    value: StrengthBasis.volume,
                    label: Text('Volume %'),
                  ),
                  ButtonSegment(
                    value: StrengthBasis.weight,
                    label: Text('Weight %'),
                  ),
                ],
                selected: {_basis},
                onSelectionChanged: (s) {
                  _basis = s.single;
                  _autosave();
                },
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: NumField(
                      controller: _totalVolume,
                      label: 'Target total volume (L)',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NumField(
                      controller: _tankName,
                      label: 'Tank',
                      onChanged: (_) => _autosave(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (error != null) WarningsBox(warnings: [error]),
          if (result != null)
            SectionCard(
              title: 'Batch recipe',
              children: [
                _line(
                  'Neat ${_neatName.text}',
                  '${Formatters.liters(result.neatVolumeLiters)} '
                      '(${Formatters.number(result.neatMassKg)} kg)',
                ),
                _line(
                  'Solvent ${_solventName.text}',
                  '${Formatters.liters(result.solventVolumeLiters)} '
                      '(${Formatters.number(result.solventMassKg)} kg)',
                ),
                _line(
                  'Total',
                  '${Formatters.liters(result.totalVolumeLiters)} '
                      '(${Formatters.number(result.totalMassKg)} kg)',
                ),
                const Divider(),
                _line(
                  'Strength by volume',
                  '${result.strengthVolumePercent.toStringAsFixed(2)}%',
                ),
                _line(
                  'Strength by weight',
                  '${result.strengthWeightPercent.toStringAsFixed(2)}%',
                ),
              ],
            ),
          if (_batches.isNotEmpty)
            SectionCard(
              title: 'Saved batches',
              children: [
                for (final b in _batches)
                  ListTile(
                    dense: true,
                    title: Text('${b.dateTime} — ${b.presetName}'),
                    subtitle: Text(
                      'Neat ${b.neatVolumeLiters?.toStringAsFixed(1) ?? '—'} L · '
                      'Solvent ${b.solventVolumeLiters?.toStringAsFixed(1) ?? '—'} L · '
                      'Total ${b.totalVolumeLiters?.toStringAsFixed(1) ?? '—'} L · ${b.tankName}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final services = AppServices.of(context);
                        if (!await confirmDelete(context, 'this batch')) {
                          return;
                        }
                        if (!context.mounted) return;
                        await services.process.deleteSolutionBatch(b.id);
                        final batches = await services.process
                            .listSolutionBatches();
                        if (mounted) setState(() => _batches = batches);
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
