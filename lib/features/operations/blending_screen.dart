import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/blending_engine.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/entities/operations.dart';
import '../../domain/entities/tank.dart';

class _ComponentRow {
  _ComponentRow({
    String name = '',
    String source = '',
    String ratio = '',
    String density = '',
  }) : name = TextEditingController(text: name),
       source = TextEditingController(text: source),
       ratio = TextEditingController(text: ratio),
       density = TextEditingController(text: density);

  final TextEditingController name;
  final TextEditingController source;
  final TextEditingController ratio;
  final TextEditingController density;

  void dispose() {
    name.dispose();
    source.dispose();
    ratio.dispose();
    density.dispose();
  }
}

/// Product Blending: component ratios → quantities and resulting
/// density for a target volume in a destination tank. A component
/// drawn from the destination itself is flagged as recirculation and
/// excluded from net new volume.
class BlendingScreen extends StatefulWidget {
  const BlendingScreen({super.key, this.initialDraftPayload});

  final String? initialDraftPayload;

  @override
  State<BlendingScreen> createState() => _BlendingScreenState();
}

class _BlendingScreenState extends State<BlendingScreen> {
  List<Tank> _tanks = const [];
  List<BlendProgram> _programs = const [];
  String? _destTankId;
  String? _editingProgramId;
  final _nameController = TextEditingController();
  final _targetController = TextEditingController();
  final List<_ComponentRow> _rows = [_ComponentRow(), _ComponentRow()];
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final services = AppServices.of(context);
    final tanks = await services.repository.listTanks();
    final programs = await services.operations.listBlendPrograms();
    if (!mounted) return;
    setState(() {
      _tanks = tanks;
      _programs = programs;
      _destTankId = tanks.isNotEmpty ? tanks.first.id : null;
      _loaded = true;
    });
    final payload =
        widget.initialDraftPayload ??
        (await services.operations.getDraft('blending', ''))?.payloadJson;
    if (payload != null && mounted) _applyDraft(payload);
  }

  void _applyDraft(String payloadJson) {
    try {
      final d = jsonDecode(payloadJson) as Map<String, dynamic>;
      setState(() {
        _nameController.text = '${d['name'] ?? ''}';
        _targetController.text = '${d['targetVolume'] ?? ''}';
        _editingProgramId = d['programId'] as String?;
        if (_tanks.any((t) => t.id == d['destTankId'])) {
          _destTankId = d['destTankId'] as String;
        }
        final comps = d['components'];
        if (comps is List && comps.isNotEmpty) {
          for (final r in _rows) {
            r.dispose();
          }
          _rows
            ..clear()
            ..addAll([
              for (final c in comps.whereType<Map>())
                _ComponentRow(
                  name: '${c['name'] ?? ''}',
                  source: '${c['source'] ?? ''}',
                  ratio: '${c['ratio'] ?? ''}',
                  density: '${c['density'] ?? ''}',
                ),
            ]);
        }
      });
    } on FormatException {
      // Corrupt draft: start fresh.
    }
  }

  void _autosaveDraft() {
    unawaited(
      AppServices.of(context).operations.saveDraft(
        SavedDraft(
          id: 'draft-blending',
          moduleKey: 'blending',
          moduleTitle: 'Product Blending',
          payloadJson: jsonEncode({
            'name': _nameController.text,
            'targetVolume': _targetController.text,
            'programId': _editingProgramId,
            'destTankId': _destTankId,
            'components': [
              for (final r in _rows)
                {
                  'name': r.name.text,
                  'source': r.source.text,
                  'ratio': r.ratio.text,
                  'density': r.density.text,
                },
            ],
          }),
        ),
      ),
    );
  }

  Tank? get _destTank => _tanks.where((t) => t.id == _destTankId).firstOrNull;

  (BlendPlanResult?, String?) _calculate() {
    final target = NumberParser.tryParse(_targetController.text.trim());
    if (target == null) return (null, 'Enter a target volume (L).');
    try {
      final result = BlendingEngine.plan(
        destinationTankName: _destTank?.name ?? '',
        targetVolumeLiters: target,
        components: [
          for (final r in _rows)
            BlendComponentInput(
              name: r.name.text.trim(),
              sourceTankName: r.source.text.trim().isEmpty
                  ? null
                  : r.source.text.trim(),
              ratioPercent: NumberParser.tryParse(r.ratio.text.trim()) ?? 0,
              density15KgM3: NumberParser.tryParse(r.density.text.trim()),
            ),
        ],
      );
      return (result, null);
    } on EngineException catch (e) {
      return (null, e.message);
    }
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Give the blend program a name.')),
      );
      return;
    }
    final (result, error) = _calculate();
    if (result == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error ?? 'Invalid blend.')));
      return;
    }
    final program = BlendProgram(
      id: _editingProgramId ?? 'blend-${DateTime.now().microsecondsSinceEpoch}',
      name: name,
      tankId: _destTank?.id,
      tankName: _destTank?.name ?? '',
      targetVolumeLiters: result.targetVolumeLiters,
      targetDensity15KgM3: result.resultingDensity15KgM3,
      components: [
        for (var i = 0; i < result.components.length; i++)
          BlendComponent(
            id: 'comp-$i',
            name: result.components[i].input.name,
            sourceTankName: result.components[i].input.sourceTankName,
            ratioPercent: result.components[i].input.ratioPercent,
            density15KgM3: result.components[i].input.density15KgM3,
            quantityLiters: result.components[i].quantityLiters,
          ),
      ],
    );
    final ops = AppServices.of(context).operations;
    await ops.saveBlendProgram(program);
    _editingProgramId = program.id;
    final programs = await ops.listBlendPrograms();
    if (!mounted) return;
    setState(() => _programs = programs);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Blend program "$name" saved.')));
  }

  void _loadProgram(BlendProgram program) {
    setState(() {
      _editingProgramId = program.id;
      _nameController.text = program.name;
      _targetController.text = program.targetVolumeLiters == null
          ? ''
          : Formatters.number(program.targetVolumeLiters!);
      if (_tanks.any((t) => t.id == program.tankId)) {
        _destTankId = program.tankId;
      }
      for (final r in _rows) {
        r.dispose();
      }
      _rows
        ..clear()
        ..addAll([
          for (final c in program.components)
            _ComponentRow(
              name: c.name,
              source: c.sourceTankName ?? '',
              ratio: c.ratioPercent == 0
                  ? ''
                  : Formatters.number(c.ratioPercent),
              density: c.density15KgM3 == null
                  ? ''
                  : Formatters.number(c.density15KgM3!),
            ),
          if (program.components.isEmpty) _ComponentRow(),
        ]);
    });
    _autosaveDraft();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    for (final r in _rows) {
      r.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (!_loaded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Product Blending')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final (result, error) = _calculate();
    return Scaffold(
      appBar: AppBar(title: const Text('Product Blending')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Program name'),
            onChanged: (_) => _autosaveDraft(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: _tanks.any((t) => t.id == _destTankId)
                      ? _destTankId
                      : null,
                  decoration: const InputDecoration(
                    labelText: 'Destination tank',
                  ),
                  items: [
                    for (final t in _tanks)
                      DropdownMenuItem(value: t.id, child: Text(t.name)),
                  ],
                  onChanged: (v) {
                    setState(() => _destTankId = v);
                    _autosaveDraft();
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _targetController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Target volume (L)',
                  ),
                  onChanged: (_) {
                    setState(() {});
                    _autosaveDraft();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Components (ratios must add up to 100%)',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          for (var i = 0; i < _rows.length; i++)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _rows[i].name,
                            decoration: const InputDecoration(
                              labelText: 'Component name',
                            ),
                            onChanged: (_) {
                              setState(() {});
                              _autosaveDraft();
                            },
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          tooltip: 'Remove component',
                          onPressed: _rows.length <= 1
                              ? null
                              : () {
                                  setState(() {
                                    _rows.removeAt(i).dispose();
                                  });
                                  _autosaveDraft();
                                },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _rows[i].source,
                            decoration: const InputDecoration(
                              labelText: 'Source tank',
                            ),
                            onChanged: (_) {
                              setState(() {});
                              _autosaveDraft();
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _rows[i].ratio,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Ratio %',
                            ),
                            onChanged: (_) {
                              setState(() {});
                              _autosaveDraft();
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _rows[i].density,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Density15 kg/m³',
                            ),
                            onChanged: (_) {
                              setState(() {});
                              _autosaveDraft();
                            },
                          ),
                        ),
                      ],
                    ),
                    if (result != null && i < result.components.length)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            'Quantity: ${Formatters.liters(result.components[i].quantityLiters)}'
                            '${result.components[i].isSelfBlend ? ' (self-blend, recirculation)' : ''}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          TextButton.icon(
            onPressed: () {
              setState(() => _rows.add(_ComponentRow()));
              _autosaveDraft();
            },
            icon: const Icon(Icons.add),
            label: const Text('Add component'),
          ),
          const SizedBox(height: 8),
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
                          'Target: ${Formatters.liters(result.targetVolumeLiters)}'
                          ' • Net new: ${Formatters.liters(result.netNewVolumeLiters)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          result.resultingDensity15KgM3 == null
                              ? 'Resulting density: — (component density missing)'
                              : 'Resulting density15: '
                                    '${result.resultingDensity15KgM3!.toStringAsFixed(1)} kg/m³',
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
            label: const Text('Save blend program'),
          ),
          const SizedBox(height: 24),
          Text(
            'Saved programs',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (_programs.isEmpty) const Text('No blend programs yet.'),
          for (final program in _programs)
            ListTile(
              title: Text(program.name),
              subtitle: Text(
                '${program.tankName} • ${program.components.length} components'
                '${program.targetVolumeLiters == null ? '' : ' • ${Formatters.liters(program.targetVolumeLiters!)}'}',
              ),
              onTap: () => _loadProgram(program),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Delete program',
                onPressed: () async {
                  final ops = AppServices.of(context).operations;
                  await ops.deleteBlendProgram(program.id);
                  final programs = await ops.listBlendPrograms();
                  if (mounted) setState(() => _programs = programs);
                },
              ),
            ),
        ],
      ),
    );
  }
}
