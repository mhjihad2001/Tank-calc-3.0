import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/entities/tank.dart';
import '../master/tank_selector.dart';

class VolumeDipScreen extends StatefulWidget {
  const VolumeDipScreen({super.key});

  @override
  State<VolumeDipScreen> createState() => _VolumeDipScreenState();
}

class _VolumeDipScreenState extends State<VolumeDipScreen> {
  final _volume = TextEditingController(text: '500,000');
  String? _tankId;
  String? _error;
  double? _dip;
  double? _percent;

  @override
  void dispose() {
    _volume.dispose();
    super.dispose();
  }

  void _calculate(Tank? tank) {
    if (tank == null || !tank.hasCalibration) return;
    try {
      final table = tank.calibrationTable!;
      final volume = NumberParser.parse(_volume.text);
      setState(() {
        _error = null;
        _dip = table.dipAtVolume(volume);
        _percent = table.maxVolumeLiters == 0
            ? 0
            : volume / table.maxVolumeLiters * 100;
      });
    } on EngineException catch (e) {
      setState(() {
        _error = e.message;
        _dip = null;
        _percent = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final services = AppServices.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Volume → Dip')),
      body: StreamBuilder<List<Tank>>(
        stream: services.repository.watchTanks(),
        builder: (context, snapshot) {
          final tanks = snapshot.data ?? const <Tank>[];
          final usable = tanks.where((t) => t.hasCalibration).toList();
          final tank = usable.isEmpty
              ? null
              : usable.firstWhere(
                  (t) => t.id == _tankId,
                  orElse: () => usable.first,
                );
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TankSelector(
                        tanks: tanks,
                        selectedId: tank?.id,
                        onChanged: (id) {
                          setState(() => _tankId = id);
                          _calculate(
                            usable.where((t) => t.id == id).firstOrNull,
                          );
                        },
                      ),
                      if (tank != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Range ${Formatters.liters(tank.calibrationTable!.minVolumeLiters)}'
                          ' – ${Formatters.liters(tank.calibrationTable!.maxVolumeLiters)}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                      const SizedBox(height: 16),
                      TextField(
                        controller: _volume,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Target volume (L)',
                          errorText: _error,
                        ),
                        onChanged: (_) => _calculate(tank),
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: tank == null ? null : () => _calculate(tank),
                        icon: const Icon(Icons.calculate_outlined),
                        label: const Text('Calculate'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (_dip != null)
                Card(
                  color: theme.colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Required dip',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                        Text(
                          Formatters.mm(_dip!),
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${_percent!.toStringAsFixed(1)}% of calibration max',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                'Out-of-range volumes are reported as errors, '
                'never silently clamped to the tank top.',
                style: theme.textTheme.bodySmall,
              ),
            ],
          );
        },
      ),
    );
  }
}
