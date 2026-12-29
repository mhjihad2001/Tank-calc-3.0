import 'package:material_ui/material_ui.dart';

import '../dip_volume/dip_volume_screen.dart';
import '../master/product_master_screen.dart';
import '../operations/blending_screen.dart';
import '../operations/bulk_dip_screen.dart';
import '../operations/drafts_screen.dart';
import '../operations/transfer_screen.dart';
import '../process/cru_screen.dart';
import '../process/injection_screen.dart';
import '../process/loss_screen.dart';
import '../process/n2_screen.dart';
import '../process/production_screen.dart';
import '../process/solution_screen.dart';
import '../master/tank_master_screen.dart';
import '../settings/settings_screen.dart';
import '../vcf/vcf_screen.dart';
import '../volume_dip/volume_dip_screen.dart';
import 'module_catalog.dart';
import 'placeholder_screen.dart';

/// Home dashboard: the four module groups from the old app as cards.
/// Ready modules open their screen; the rest open a roadmap placeholder.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openModule(BuildContext context, AppModule module) {
    final Widget page = switch (module.id) {
      'dip_volume' => const DipVolumeScreen(),
      'volume_dip' => const VolumeDipScreen(),
      'bulk_matrix' => const BulkDipScreen(),
      'transfer' => const TransferScreen(),
      'blending' => const BlendingScreen(),
      'drafts' => const DraftsScreen(),
      'production_erp' => const ProductionScreen(),
      'process_loss' => const LossScreen(),
      'injection' => const InjectionScreen(),
      'solution' => const SolutionScreen(),
      'cru_wait' => const CruScreen(),
      'n2_column' => const N2Screen(),
      'vcf' => const VcfScreen(),
      'tank_master' || 'calibration_editor' => const TankMasterScreen(),
      'product_master' => const ProductMasterScreen(),
      'settings' || 'cloud_sync' => const SettingsScreen(),
      _ => PlaceholderScreen(module: module),
    };
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tank Calc'),
        actions: [
          IconButton(
            tooltip: 'About this build',
            icon: const Icon(Icons.info_outline),
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Tank Calc',
              applicationVersion: '3.0.0-step4',
              children: const [
                Text(
                  'Cross-platform rebuild (Flutter) of the refinery '
                  'tank calculator. Step 4: production & ERP, process '
                  'loss, injection, solution, CRU WAIT and N2 column.',
                ),
              ],
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Condensate Fractionation Refinery Process &\n'
                'Tank Calibration Calculator',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Version 3.0 — all 18 modules live, '
                'Android · iOS · Windows · Web.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              for (final group in moduleCatalog) ...[
                Row(
                  children: [
                    Icon(group.icon, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            group.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            group.subtitle,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: wide ? 4 : 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: wide ? 1.5 : 1.15,
                  ),
                  itemCount: group.modules.length,
                  itemBuilder: (context, index) {
                    final module = group.modules[index];
                    return Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _openModule(context, module),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    module.icon,
                                    color: theme.colorScheme.primary,
                                  ),
                                  const Spacer(),
                                  Chip(
                                    label: Text(
                                      module.isReady
                                          ? 'Ready'
                                          : 'Step ${module.step}',
                                    ),
                                    visualDensity: VisualDensity.compact,
                                    labelStyle: theme.textTheme.labelSmall,
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                module.title,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                module.subtitle,
                                style: theme.textTheme.bodySmall,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 28),
              ],
            ],
          );
        },
      ),
    );
  }
}
