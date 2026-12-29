import 'package:material_ui/material_ui.dart';

import 'module_catalog.dart';

/// Clean placeholder for modules that arrive in a later roadmap step.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.module});

  final AppModule module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(module.title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(module.icon, size: 64, color: theme.colorScheme.primary),
              const SizedBox(height: 16),
              Text(
                module.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(module.subtitle, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 16),
              Chip(label: Text('Coming in Step ${module.step}')),
              const SizedBox(height: 16),
              Text(
                'This module is on the rebuild roadmap and will be '
                'delivered with its engine tests in Step ${module.step}.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
