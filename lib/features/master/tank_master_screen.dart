import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/tank.dart';
import '../security/pin_gate_dialog.dart';
import 'calibration_editor_screen.dart';

class TankMasterScreen extends StatelessWidget {
  const TankMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = AppServices.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Tank Master')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editTank(context, null),
        icon: const Icon(Icons.add),
        label: const Text('Add tank'),
      ),
      body: StreamBuilder<List<Tank>>(
        stream: services.repository.watchTanks(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final tanks = snapshot.data!;
          if (tanks.isEmpty) {
            return const Center(child: Text('No tanks yet. Add one.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: tanks.length,
            itemBuilder: (context, i) {
              final tank = tanks[i];
              final table = tank.hasCalibration ? tank.calibrationTable : null;
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.oil_barrel_outlined),
                  title: Row(
                    children: [
                      Flexible(child: Text(tank.name)),
                      if (tank.isDemo) ...[
                        const SizedBox(width: 8),
                        const Chip(
                          label: Text('Demo'),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ],
                  ),
                  subtitle: Text(
                    '${tank.type.label} • ${tank.shape.label} • '
                    '${tank.calibrationRows.length} calibration rows'
                    '${table == null ? ' • no calibration' : ' • max ${Formatters.liters(table.maxVolumeLiters)}'}',
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) async {
                      switch (action) {
                        case 'edit':
                          await _editTank(context, tank);
                        case 'calibration':
                          if (await ensureUnlocked(context) &&
                              context.mounted) {
                            await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    CalibrationEditorScreen(tank: tank),
                              ),
                            );
                          }
                        case 'delete':
                          await _deleteTank(context, tank);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'edit', child: Text('Edit tank')),
                      PopupMenuItem(
                        value: 'calibration',
                        child: Text('Calibration editor'),
                      ),
                      PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                  ),
                  onTap: () async {
                    if (await ensureUnlocked(context) && context.mounted) {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CalibrationEditorScreen(tank: tank),
                        ),
                      );
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _deleteTank(BuildContext context, Tank tank) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete tank?'),
        content: Text(
          'Delete "${tank.name}" and its ${tank.calibrationRows.length} '
          'calibration rows? This cannot be undone.',
        ),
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
    if (confirmed == true && context.mounted) {
      await AppServices.of(context).repository.deleteTank(tank.id);
    }
  }

  Future<void> _editTank(BuildContext context, Tank? existing) async {
    final services = AppServices.of(context);
    final products = await services.repository.listProducts();
    if (!context.mounted) return;
    final saved = await showDialog<Tank>(
      context: context,
      builder: (_) => _TankEditDialog(existing: existing, products: products),
    );
    if (saved != null) {
      await services.repository.saveTank(saved);
    }
  }
}

class _TankEditDialog extends StatefulWidget {
  const _TankEditDialog({required this.existing, required this.products});
  final Tank? existing;
  final List<Product> products;

  @override
  State<_TankEditDialog> createState() => _TankEditDialogState();
}

class _TankEditDialogState extends State<_TankEditDialog> {
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _maxVolume = TextEditingController(
    text: widget.existing?.maxVolumeLiters?.toString() ?? '',
  );
  late TankType _type = widget.existing?.type ?? TankType.product;
  late TankShape _shape = widget.existing?.shape ?? TankShape.vertical;
  late String? _productId = widget.existing?.productId;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _maxVolume.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'Tank name is required.');
      return;
    }
    double? maxVolume;
    if (_maxVolume.text.trim().isNotEmpty) {
      maxVolume = NumberParser.tryParse(_maxVolume.text);
      if (maxVolume == null || maxVolume <= 0) {
        setState(() => _error = 'Max volume must be a positive number.');
        return;
      }
    }
    final existing = widget.existing;
    Navigator.pop(
      context,
      Tank(
        id: existing?.id ?? 'tank-${DateTime.now().microsecondsSinceEpoch}',
        name: name,
        type: _type,
        shape: _shape,
        productId: _productId,
        maxVolumeLiters: maxVolume,
        isDemo: existing?.isDemo ?? false,
        sortOrder: existing?.sortOrder ?? 0,
        calibrationRows: existing?.calibrationRows ?? const [],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? 'Add tank' : 'Edit tank'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              decoration: InputDecoration(
                labelText: 'Tank name',
                errorText: _error,
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TankType>(
              isExpanded: true,
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Type'),
              items: [
                for (final t in TankType.values)
                  DropdownMenuItem(value: t, child: Text(t.label)),
              ],
              onChanged: (v) => setState(() => _type = v ?? _type),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TankShape>(
              isExpanded: true,
              initialValue: _shape,
              decoration: const InputDecoration(labelText: 'Shape'),
              items: [
                for (final s in TankShape.values)
                  DropdownMenuItem(value: s, child: Text(s.label)),
              ],
              onChanged: (v) => setState(() => _shape = v ?? _shape),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              isExpanded: true,
              initialValue: _productId,
              decoration: const InputDecoration(labelText: 'Product'),
              items: [
                const DropdownMenuItem(value: null, child: Text('— none —')),
                for (final p in widget.products)
                  DropdownMenuItem(value: p.id, child: Text(p.name)),
              ],
              onChanged: (v) => setState(() => _productId = v),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _maxVolume,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Max volume (L, optional)',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
