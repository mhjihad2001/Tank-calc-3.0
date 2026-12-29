import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../domain/entities/operations.dart';
import 'blending_screen.dart';
import 'bulk_dip_screen.dart';
import 'transfer_screen.dart';
import '../process/cru_screen.dart';
import '../process/injection_screen.dart';
import '../process/loss_screen.dart';
import '../process/n2_screen.dart';
import '../process/production_screen.dart';
import '../process/solution_screen.dart';

/// Saved Drafts: resume in-progress module inputs (autosaved while
/// editing) or delete them. Drafts imported from the old app for
/// Unknown modules can be inspected as raw payload.
class DraftsScreen extends StatefulWidget {
  const DraftsScreen({super.key});

  @override
  State<DraftsScreen> createState() => _DraftsScreenState();
}

class _DraftsScreenState extends State<DraftsScreen> {
  List<SavedDraft> _drafts = const [];
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final drafts = await AppServices.of(context).operations.listDrafts();
    if (mounted) {
      setState(() {
        _drafts = drafts;
        _loaded = true;
      });
    }
  }

  void _resume(SavedDraft draft) {
    final Widget? page = switch (draft.moduleKey) {
      'bulk_matrix' => BulkDipScreen(initialDraftPayload: draft.payloadJson),
      'transfer' ||
      'transfer_calc' => TransferScreen(initialDraftPayload: draft.payloadJson),
      'blending' => BlendingScreen(initialDraftPayload: draft.payloadJson),
      'production_erp' || 'production_report' => ProductionScreen(
        initialDraftPayload: draft.payloadJson,
      ),
      'process_loss' ||
      'loss' => LossScreen(initialDraftPayload: draft.payloadJson),
      'injection' => InjectionScreen(initialDraftPayload: draft.payloadJson),
      'solution' => SolutionScreen(initialDraftPayload: draft.payloadJson),
      'cru_wait' || 'cru' => CruScreen(initialDraftPayload: draft.payloadJson),
      'n2_column' || 'n2' => N2Screen(initialDraftPayload: draft.payloadJson),
      _ => null,
    };
    if (page == null) {
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(draft.moduleTitle),
          content: SingleChildScrollView(child: Text(draft.payloadJson)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      );
      return;
    }
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => page))
        .then((_) => _load());
  }

  Future<void> _delete(SavedDraft draft) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete draft?'),
        content: Text(
          '"${draft.moduleTitle}" draft will be permanently deleted.',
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
    if (confirmed != true || !mounted) return;
    await AppServices.of(context).operations.deleteDraft(draft.id);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Drafts')),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : _drafts.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No drafts yet. Bulk Dip Matrix, Tank Transfer and '
                  'Product Blending autosave your inputs here while '
                  'you type.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final draft in _drafts)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.drafts_outlined),
                      title: Text(draft.moduleTitle),
                      subtitle: Text(
                        '${draft.moduleKey}'
                        '${draft.contextKey.isEmpty ? '' : ' • ${draft.contextKey}'}'
                        '${draft.updatedAt == null ? '' : '\nUpdated ${draft.updatedAt!.toIso8601String().substring(0, 16)}'}',
                      ),
                      isThreeLine: draft.updatedAt != null,
                      onTap: () => _resume(draft),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: 'Delete draft',
                        onPressed: () => _delete(draft),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
