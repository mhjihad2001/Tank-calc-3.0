import 'package:material_ui/material_ui.dart';

/// One sub-module of the app (e.g. "Dip → Volume").
class AppModule {
  const AppModule({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.step,
    this.isReady = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;

  /// Roadmap step in which this module is delivered.
  final int step;

  /// True when the module has a working screen in this build.
  final bool isReady;
}

/// A group of modules, mirroring the old app's menu structure.
class ModuleGroup {
  const ModuleGroup({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.modules,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<AppModule> modules;
}

/// Single source of truth for the home dashboard and placeholders.
/// Step numbers match the roadmap in README.md.
const List<ModuleGroup> moduleCatalog = [
  ModuleGroup(
    title: 'Tank Farm & Volume Operations',
    subtitle: 'Dip gauging, matrix entry, transfers & blending',
    icon: Icons.oil_barrel_outlined,
    modules: [
      AppModule(
        id: 'dip_volume',
        title: 'Dip → Volume',
        subtitle: 'Single tank level & ullage',
        icon: Icons.straighten,
        step: 1,
        isReady: true,
      ),
      AppModule(
        id: 'volume_dip',
        title: 'Volume → Dip',
        subtitle: 'Inverse target dip lookup',
        icon: Icons.swap_vert,
        step: 2,
        isReady: true,
      ),
      AppModule(
        id: 'bulk_matrix',
        title: 'Bulk Dip Matrix',
        subtitle: 'Multi-tank Excel dip sheet',
        icon: Icons.grid_on,
        step: 3,
        isReady: true,
      ),
      AppModule(
        id: 'transfer',
        title: 'Tank Transfer',
        subtitle: 'Receive & delivery logs',
        icon: Icons.swap_horiz,
        step: 3,
        isReady: true,
      ),
      AppModule(
        id: 'blending',
        title: 'Product Blending',
        subtitle: 'Multi-stage blend programs',
        icon: Icons.blender_outlined,
        step: 3,
        isReady: true,
      ),
    ],
  ),
  ModuleGroup(
    title: 'Daily Reports & Reconciliation',
    subtitle: 'Shift production balance, ERP & process loss',
    icon: Icons.assessment_outlined,
    modules: [
      AppModule(
        id: 'production_erp',
        title: 'Production & ERP',
        subtitle: 'Natural, 30 °C & ERP PDF',
        icon: Icons.factory_outlined,
        step: 4,
        isReady: true,
      ),
      AppModule(
        id: 'process_loss',
        title: 'Process Loss',
        subtitle: 'Feed vs product yield audit',
        icon: Icons.trending_down,
        step: 4,
        isReady: true,
      ),
    ],
  ),
  ModuleGroup(
    title: 'Process & Chemical Engineering',
    subtitle: 'Dosing, recipes, reactor WAIT, N2 & ASTM VCF',
    icon: Icons.science_outlined,
    modules: [
      AppModule(
        id: 'injection',
        title: 'Chemical Injection',
        subtitle: 'Daily dosing & wt-ppm logs',
        icon: Icons.water_drop_outlined,
        step: 4,
        isReady: true,
      ),
      AppModule(
        id: 'solution',
        title: 'Solution Making',
        subtitle: 'Batch dilution recipes',
        icon: Icons.local_drink_outlined,
        step: 4,
        isReady: true,
      ),
      AppModule(
        id: 'cru_wait',
        title: 'CRU WAIT',
        subtitle: 'Reactor beds & SOR activity',
        icon: Icons.thermostat_outlined,
        step: 4,
        isReady: true,
      ),
      AppModule(
        id: 'n2_column',
        title: 'N2 Water Column',
        subtitle: 'Storage tank interpolation',
        icon: Icons.air,
        step: 4,
        isReady: true,
      ),
      AppModule(
        id: 'vcf',
        title: 'ASTM VCF Calc',
        subtitle: 'D1250-80 15 °C & 30 °C',
        icon: Icons.calculate_outlined,
        step: 2,
        isReady: true,
      ),
    ],
  ),
  ModuleGroup(
    title: 'Master Data, Calibration & System',
    subtitle: 'Charts, product catalog, drafts & system',
    icon: Icons.settings_outlined,
    modules: [
      AppModule(
        id: 'tank_master',
        title: 'Tank Master',
        subtitle: 'Tanks • CSV / Excel',
        icon: Icons.storage_outlined,
        step: 2,
        isReady: true,
      ),
      AppModule(
        id: 'calibration_editor',
        title: 'Calibration Editor',
        subtitle: '10mm base & 0..9 fractions',
        icon: Icons.tune,
        step: 2,
        isReady: true,
      ),
      AppModule(
        id: 'product_master',
        title: 'Product Master',
        subtitle: 'Products & densities',
        icon: Icons.inventory_2_outlined,
        step: 2,
        isReady: true,
      ),
      AppModule(
        id: 'cloud_sync',
        title: 'Backup & Restore',
        subtitle: 'Checksum-enforced JSON',
        icon: Icons.cloud_sync_outlined,
        step: 2,
        isReady: true,
      ),
      AppModule(
        id: 'drafts',
        title: 'Saved Drafts',
        subtitle: 'Resume shift work inputs',
        icon: Icons.drafts_outlined,
        step: 3,
        isReady: true,
      ),
      AppModule(
        id: 'settings',
        title: 'Settings & Backup',
        subtitle: 'PIN, backup export/import',
        icon: Icons.settings,
        step: 2,
        isReady: true,
      ),
    ],
  ),
];
