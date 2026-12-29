import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/engines/vcf_engine.dart';
import '../../domain/entities/product.dart';

class VcfScreen extends StatefulWidget {
  const VcfScreen({super.key});

  @override
  State<VcfScreen> createState() => _VcfScreenState();
}

class _VcfScreenState extends State<VcfScreen> {
  final _density = TextEditingController(text: '745');
  final _temp = TextEditingController(text: '32');
  final _volume = TextEditingController(text: '100,000');
  VcfTableType _table = VcfTableType.table54B;
  String? _productId;
  String? _error;
  VcfResult? _result;
  double? _vol15;
  double? _vol30;
  double? _density30;

  @override
  void dispose() {
    _density.dispose();
    _temp.dispose();
    _volume.dispose();
    super.dispose();
  }

  void _calculate() {
    try {
      final density = NumberParser.parse(_density.text);
      final temp = NumberParser.parse(_temp.text);
      final volume = _volume.text.trim().isEmpty
          ? null
          : NumberParser.parse(_volume.text);
      final result = VcfEngine.calculate(
        density15: density,
        observedTempC: temp,
        tableType: _table,
      );
      setState(() {
        _error = null;
        _result = result;
        _density30 = VcfEngine.density15To30(density, tableType: _table);
        _vol15 = volume == null
            ? null
            : VcfEngine.volumeAt15(
                observedVolume: volume,
                density15: density,
                observedTempC: temp,
                tableType: _table,
              );
        _vol30 = volume == null
            ? null
            : VcfEngine.volumeAt30(
                observedVolume: volume,
                density15: density,
                observedTempC: temp,
                tableType: _table,
              );
      });
    } on EngineException catch (e) {
      setState(() {
        _error = e.message;
        _result = null;
        _vol15 = _vol30 = _density30 = null;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _calculate());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final services = AppServices.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('ASTM VCF Calc')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StreamBuilder<List<Product>>(
                    stream: services.repository.watchProducts(),
                    builder: (context, snapshot) {
                      final products = (snapshot.data ?? const <Product>[])
                          .where((p) => p.density15KgM3 != null)
                          .toList();
                      if (products.isEmpty) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: DropdownButtonFormField<String?>(
                          isExpanded: true,
                          initialValue: _productId,
                          decoration: const InputDecoration(
                            labelText: 'Product (fills density)',
                          ),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('— manual —'),
                            ),
                            for (final p in products)
                              DropdownMenuItem(
                                value: p.id,
                                child: Text(
                                  '${p.name} (${p.density15KgM3!.toStringAsFixed(0)} kg/m³)',
                                ),
                              ),
                          ],
                          onChanged: (id) {
                            setState(() => _productId = id);
                            final p = products
                                .where((e) => e.id == id)
                                .firstOrNull;
                            if (p != null) {
                              _density.text = p.density15KgM3!.toStringAsFixed(
                                0,
                              );
                              _calculate();
                            }
                          },
                        ),
                      );
                    },
                  ),
                  DropdownButtonFormField<VcfTableType>(
                    isExpanded: true,
                    initialValue: _table,
                    decoration: const InputDecoration(labelText: 'ASTM table'),
                    items: [
                      for (final t in VcfTableType.values)
                        DropdownMenuItem(value: t, child: Text(t.label)),
                    ],
                    onChanged: (v) {
                      setState(() => _table = v ?? _table);
                      _calculate();
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _density,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Density at 15 °C (kg/m³ or kg/L)',
                    ),
                    onChanged: (_) => _calculate(),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _temp,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Observed temperature (°C)',
                    ),
                    onChanged: (_) => _calculate(),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _volume,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Observed volume (L, optional)',
                      errorText: _error,
                    ),
                    onChanged: (_) => _calculate(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (_result != null)
            Card(
              color: theme.colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'VCF to 15 °C',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    Text(
                      _result!.vcf.toStringAsFixed(4),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_result!.bandName} • α15 '
                      '${_result!.alpha15.toStringAsFixed(6)} • '
                      'density30 ${_density30!.toStringAsFixed(1)} kg/m³',
                    ),
                    if (_vol15 != null) ...[
                      const SizedBox(height: 8),
                      Text('Volume at 15 °C: ${Formatters.liters(_vol15!)}'),
                      Text('Volume at 30 °C: ${Formatters.liters(_vol30!)}'),
                    ],
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            'Invalid density/temperature is an error — no silent '
            '750 kg/m³ or 25 °C defaults like the old app.',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
