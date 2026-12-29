import 'package:material_ui/material_ui.dart';

import '../features/dip_volume/dip_volume_screen.dart';
import '../features/home/home_screen.dart';
import '../features/home/module_catalog.dart';
import '../features/master/tank_master_screen.dart';

/// Responsive shell: bottom navigation on phones, navigation rail on
/// wide screens (tablet/desktop/web).
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  static const List<NavigationDestination> _destinations = [
    NavigationDestination(
      icon: Icon(Icons.dashboard_outlined),
      selectedIcon: Icon(Icons.dashboard),
      label: 'Dashboard',
    ),
    NavigationDestination(
      icon: Icon(Icons.straighten_outlined),
      selectedIcon: Icon(Icons.straighten),
      label: 'Dip → Volume',
    ),
    NavigationDestination(
      icon: Icon(Icons.storage_outlined),
      selectedIcon: Icon(Icons.storage),
      label: 'Tanks',
    ),
    NavigationDestination(
      icon: Icon(Icons.map_outlined),
      selectedIcon: Icon(Icons.map),
      label: 'Roadmap',
    ),
  ];

  Widget get _body => switch (_index) {
    0 => const HomeScreen(),
    1 => const DipVolumeScreen(),
    2 => const TankMasterScreen(),
    _ => const _RoadmapScreen(),
  };

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 720;
        if (!wide) {
          return Scaffold(
            body: _body,
            bottomNavigationBar: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              destinations: _destinations,
            ),
          );
        }
        return Scaffold(
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: _index,
                onDestinationSelected: (i) => setState(() => _index = i),
                labelType: NavigationRailLabelType.all,
                leading: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Icon(Icons.oil_barrel, size: 36),
                ),
                destinations: [
                  for (final d in _destinations)
                    NavigationRailDestination(
                      icon: d.icon,
                      selectedIcon: d.selectedIcon,
                      label: Text(d.label),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: _body),
            ],
          ),
        );
      },
    );
  }
}

class _RoadmapScreen extends StatelessWidget {
  const _RoadmapScreen();

  static const List<(int, String, String)> _steps = [
    (
      1,
      'Shell, engines, Dip → Volume slice',
      'Flutter project, theme, navigation, calibration/VCF/parser '
          'engines with tests.',
    ),
    (
      2,
      'Master data & core calculators',
      'Tank/Product master, calibration editor, Volume → Dip, '
          'ASTM VCF screen, local database, old-backup import.',
    ),
    (3, 'Operations', 'Bulk dip matrix, transfers, blending, drafts.'),
    (
      4,
      'Reports & process engineering',
      'Production & ERP, process loss, injection, solution, '
          'CRU WAIT, N2 column, CSV export.',
    ),
    (
      5,
      'System & release',
      'Backup/cloud sync with checksum, settings, security, '
          'CI gates, signed releases per platform.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Rebuild Roadmap')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (step, title, detail) in _steps)
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('$step')),
                title: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(detail),
                trailing: step == 4
                    ? Chip(
                        label: const Text('This build'),
                        labelStyle: theme.textTheme.labelSmall,
                      )
                    : null,
              ),
            ),
          const SizedBox(height: 16),
          Text(
            'Modules in the catalog: '
            '${moduleCatalog.fold<int>(0, (sum, g) => sum + g.modules.length)} '
            'across ${moduleCatalog.length} groups.',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
