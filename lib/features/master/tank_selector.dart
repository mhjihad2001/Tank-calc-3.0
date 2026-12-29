import 'package:material_ui/material_ui.dart';

import '../../domain/entities/tank.dart';

/// Tank dropdown used by calculators; only tanks with calibration
/// are selectable for calculation.
class TankSelector extends StatelessWidget {
  const TankSelector({
    super.key,
    required this.tanks,
    required this.selectedId,
    required this.onChanged,
  });

  final List<Tank> tanks;
  final String? selectedId;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final usable = tanks.where((t) => t.hasCalibration).toList();
    if (usable.isEmpty) {
      return const Text(
        'No tank with a calibration table yet. '
        'Add one in Tank Master / Calibration Editor.',
      );
    }
    final value = usable.any((t) => t.id == selectedId)
        ? selectedId
        : usable.first.id;
    return DropdownButtonFormField<String>(
      isExpanded: true,
      initialValue: value,
      decoration: const InputDecoration(labelText: 'Tank'),
      items: [
        for (final t in usable)
          DropdownMenuItem(value: t.id, child: Text(t.name)),
      ],
      onChanged: onChanged,
    );
  }
}
