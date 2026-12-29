import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/entities/tank.dart';
import '../master/tank_selector.dart';

/// Dip → Volume against real tank calibration data from the database.
class DipVolumeScreen extends StatefulWidget {
  const DipVolumeScreen({super.key});

  @override
  State<DipVolumeScreen> createState() => _DipVolumeScreenState();
}

class _DipVolumeScreenState extends State<DipVolumeScreen> {
  final _dip = TextEditingController(text: '4,500');
  String? _tankId;
  String? _error;
  double? _volume;
  double? _ullage;
  double? _percent;

  @override
  void dispose() {
    _dip.dispose();
    super.dispose();
  }

  void _calculate(Tank? tank) {
    if (tank == null || !tank.hasCalibration) return;
    try {
      final table = tank.calibrationTable!;
      final dip = NumberParser.parse(_dip.text);
      final volume = table.volumeAtDip(dip);
      setState(() {
        _error = null;
        _volume = volume;
        _ullage = table.ullageAtDip(dip);
        _percent = table.maxVolumeLiters == 0
            ? 0
            : volume / table.maxVolumeLiters * 100;
      });
    } on EngineException catch (e) {
      setState(() {
        _error = e.message;
        _volume = null;
        _ullage = null;
        _percent = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final services = AppServices.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Dip → Volume')),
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
                          'Range ${Formatters.mm(tank.calibrationTable!.minDipMm)}'
                          ' – ${Formatters.mm(tank.calibrationTable!.maxDipMm)}'
                          ' • Capacity ${Formatters.liters(tank.calibrationTable!.maxVolumeLiters)}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                      const SizedBox(height: 16),
                      TextField(
                        controller: _dip,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Dip (mm)',
                          hintText: 'e.g. 4,500',
                          errorText: _error,
                          suffixIcon: const Icon(Icons.straighten),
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
              if (_volume != null)
                Card(
                  color: theme.colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Volume',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                        Text(
                          Formatters.liters(_volume!),
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ullage: ${Formatters.liters(_ullage!)} • '
                          '${_percent!.toStringAsFixed(1)}% full',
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
                'Real calibration data from the local database. '
                'Out-of-range dips are errors, never silently clamped.',
                style: theme.textTheme.bodySmall,
              ),
            ],
          );
        },
      ),
    );
  }
}
