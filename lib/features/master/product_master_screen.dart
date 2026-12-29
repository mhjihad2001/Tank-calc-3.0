import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/engines/vcf_engine.dart';
import '../../domain/entities/product.dart';

class ProductMasterScreen extends StatelessWidget {
  const ProductMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = AppServices.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Product Master')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(context, null),
        icon: const Icon(Icons.add),
        label: const Text('Add product'),
      ),
      body: StreamBuilder<List<Product>>(
        stream: services.repository.watchProducts(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final products = snapshot.data!;
          if (products.isEmpty) {
            return const Center(child: Text('No products yet. Add one.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: products.length,
            itemBuilder: (context, i) {
              final p = products[i];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text(p.shortCode)),
                  title: Row(
                    children: [
                      Flexible(child: Text(p.name)),
                      if (p.isDemo) ...[
                        const SizedBox(width: 8),
                        const Chip(
                          label: Text('Demo'),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ],
                  ),
                  subtitle: Text(
                    '${p.category.label} • '
                    '${p.density15KgM3 == null ? 'density not set' : 'density15 ${p.density15KgM3!.toStringAsFixed(0)} kg/m³'}'
                    ' • ${p.erpReportGroup}',
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) {
                      if (action == 'edit') _edit(context, p);
                      if (action == 'delete') _delete(context, p);
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'edit', child: Text('Edit')),
                      PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                  ),
                  onTap: () => _edit(context, p),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _delete(BuildContext context, Product p) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete product?'),
        content: Text('Delete "${p.name}"? Tanks using it will be unlinked.'),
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
      final repo = AppServices.of(context).repository;
      await repo.deleteProduct(p.id);
    }
  }

  Future<void> _edit(BuildContext context, Product? existing) async {
    final saved = await showDialog<Product>(
      context: context,
      builder: (_) => _ProductEditDialog(existing: existing),
    );
    if (saved != null && context.mounted) {
      await AppServices.of(context).repository.saveProduct(saved);
    }
  }
}

class _ProductEditDialog extends StatefulWidget {
  const _ProductEditDialog({required this.existing});
  final Product? existing;

  @override
  State<_ProductEditDialog> createState() => _ProductEditDialogState();
}

class _ProductEditDialogState extends State<_ProductEditDialog> {
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _code = TextEditingController(
    text: widget.existing?.shortCode ?? '',
  );
  late final _density = TextEditingController(
    text: widget.existing?.density15KgM3?.toString() ?? '',
  );
  late final _group = TextEditingController(
    text: widget.existing?.erpReportGroup ?? 'Other',
  );
  late ProductCategory _category =
      widget.existing?.category ?? ProductCategory.product;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _code.dispose();
    _density.dispose();
    _group.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    final code = _code.text.trim();
    if (name.isEmpty || code.isEmpty) {
      setState(() => _error = 'Name and short code are required.');
      return;
    }
    double? density;
    if (_density.text.trim().isNotEmpty) {
      final parsed = NumberParser.tryParse(_density.text);
      if (parsed == null) {
        setState(() => _error = 'Density is not a valid number.');
        return;
      }
      try {
        density = VcfEngine.normalizeDensityKgM3(parsed);
      } on EngineException catch (e) {
        setState(() => _error = e.message);
        return;
      }
    }
    final existing = widget.existing;
    Navigator.pop(
      context,
      Product(
        id: existing?.id ?? 'prod-${DateTime.now().microsecondsSinceEpoch}',
        name: name,
        shortCode: code,
        category: _category,
        density15KgM3: density,
        colorHex: existing?.colorHex ?? '#1565C0',
        isActive: existing?.isActive ?? true,
        isDemo: existing?.isDemo ?? false,
        erpReportGroup: _group.text.trim().isEmpty
            ? 'Other'
            : _group.text.trim(),
        sortOrder: existing?.sortOrder ?? 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? 'Add product' : 'Edit product'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              decoration: InputDecoration(
                labelText: 'Product name',
                errorText: _error,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _code,
              decoration: const InputDecoration(labelText: 'Short code'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<ProductCategory>(
              isExpanded: true,
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: [
                for (final c in ProductCategory.values)
                  DropdownMenuItem(value: c, child: Text(c.label)),
              ],
              onChanged: (v) => setState(() => _category = v ?? _category),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _density,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Density at 15 °C (kg/m³ or kg/L)',
                hintText: 'e.g. 745 or 0.745',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _group,
              decoration: const InputDecoration(labelText: 'ERP report group'),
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
