import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/services.dart';
import '../../core/security/pin_gate.dart';
import '../../data/backup/backup_service.dart';
import '../security/pin_gate_dialog.dart';

/// Settings, PIN management and backup export/import (PIN-gated).
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _authorized = false;
  String? _status;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final ok = await ensureUnlocked(context);
      if (mounted) setState(() => _authorized = ok);
    });
  }

  Future<void> _export() async {
    final services = AppServices.of(context);
    final repo = services.repository;
    final ops = services.operations;
    final tanks = await repo.listTanks();
    final products = await repo.listProducts();
    final bulkDipSheets = await ops.listBulkDipSheets();
    final transferLogs = await ops.listTransferLogs();
    final blendPrograms = await ops.listBlendPrograms();
    final drafts = await ops.listDrafts();
    final process = await services.process.loadProcessData();
    final json = BackupService.buildExport(
      tanks: tanks,
      products: products,
      bulkDipSheets: bulkDipSheets,
      transferLogs: transferLogs,
      blendPrograms: blendPrograms,
      drafts: drafts,
      process: process,
    );
    await SharePlus.instance.share(
      ShareParams(
        text: json,
        subject: 'TankCalc backup (schema ${BackupService.currentSchema})',
      ),
    );
    setState(
      () => _status =
          'Exported ${tanks.length} tanks, ${products.length} products, '
          '${bulkDipSheets.length} bulk sheets, '
          '${transferLogs.length} transfers, '
          '${blendPrograms.length} blend programs, '
          '${drafts.length} drafts, '
          '${process.productionDays.length} production days, '
          '${process.lossReports.length} loss reports, '
          '${process.injectionRecords.length} injection records, '
          '${process.cruRecords.length} CRU records with checksum. '
          'PIN/settings are never exported.',
    );
  }

  Future<void> _importText(String text) async {
    final BackupPreview preview;
    try {
      preview = BackupService.parseAndValidate(text);
    } on BackupException catch (e) {
      setState(() => _status = 'Import refused: ${e.message}');
      return;
    }
    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Import backup?'),
        content: Text(
          'Schema v${preview.schemaVersion}, created ${preview.createdAt}\n'
          '${preview.tanks.length} tanks, ${preview.products.length} '
          'products, ${preview.calibrationRows} calibration rows\n'
          '${preview.bulkDipSheets.length} bulk sheets, '
          '${preview.transferLogs.length} transfers, '
          '${preview.blendPrograms.length} blend programs, '
          '${preview.drafts.length} drafts\n'
          '${preview.process.productionDays.length} production days, '
          '${preview.process.lossReports.length} loss reports, '
          '${preview.process.injectionRecords.length} injection records, '
          '${preview.process.solutionPresets.length} solution presets, '
          '${preview.process.solutionBatches.length} solution batches, '
          '${preview.process.chemicals.length} chemicals, '
          '${preview.process.dosingTanks.length} dosing tanks, '
          '${preview.process.cruRecords.length} CRU records, '
          '${preview.process.cruBeds.length} CRU beds, '
          '${preview.process.readingLogs.length} reading logs, '
          '${preview.process.n2RowsByTank.length} N2 tables'
          '${preview.tanksWithoutCalibration > 0 ? '\n${preview.tanksWithoutCalibration} tank(s) without calibration' : ''}'
          '${preview.warnings.isEmpty ? '' : '\nWarnings:\n${preview.warnings.join('\n')}'}'
          '\n\nThis REPLACES current master and operations data. '
          'Checksum verified. Settings/PIN are not imported.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Replace & import'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await AppServices.of(context).operations.replaceAllData(
      tanks: preview.tanks,
      products: preview.products,
      bulkDipSheets: preview.bulkDipSheets,
      transferLogs: preview.transferLogs,
      blendPrograms: preview.blendPrograms,
      drafts: preview.drafts,
      process: preview.process,
    );
    setState(
      () => _status =
          'Imported ${preview.tanks.length} tanks, '
          '${preview.products.length} products, '
          '${preview.bulkDipSheets.length} bulk sheets, '
          '${preview.transferLogs.length} transfers, '
          '${preview.blendPrograms.length} blend programs, '
          '${preview.drafts.length} drafts, '
          '${preview.process.productionDays.length} production days, '
          '${preview.process.lossReports.length} loss reports and '
          '${preview.process.injectionRecords.length} injection records.',
    );
  }

  Future<void> _importFromFile() async {
    try {
      final picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      await _importText(utf8.decode(bytes));
    } catch (e) {
      setState(() => _status = 'File import failed: $e');
    }
  }

  Future<void> _importFromPaste() async {
    final controller = TextEditingController();
    final text = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Paste backup JSON'),
        content: TextField(
          controller: controller,
          maxLines: 10,
          decoration: const InputDecoration(hintText: '{"app":"TankCalc",...}'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Validate'),
          ),
        ],
      ),
    );
    if (text != null && text.trim().isNotEmpty) await _importText(text);
  }

  Future<void> _changePin() async {
    final gate = AppServices.of(context).pinGate;
    final current = TextEditingController();
    final next = TextEditingController();
    final confirm = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change PIN'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: current,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Current PIN'),
            ),
            TextField(
              controller: next,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'New PIN'),
            ),
            TextField(
              controller: confirm,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Confirm new PIN'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Change'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    if (next.text != confirm.text) {
      setState(() => _status = 'New PINs do not match.');
      return;
    }
    try {
      final result = await gate.changePin(current.text, next.text);
      setState(
        () => _status = result == PinVerifyResult.ok
            ? 'PIN changed.'
            : 'Current PIN incorrect or locked.',
      );
    } on ArgumentError catch (e) {
      setState(() => _status = '${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_authorized) {
      return Scaffold(
        appBar: AppBar(title: const Text('Settings & Backup')),
        body: const Center(child: Text('Locked.')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Settings & Backup')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_status != null) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(_status!),
              ),
            ),
            const SizedBox(height: 12),
          ],
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: const Text('Change PIN'),
                  subtitle: const Text(
                    'Salted, iterated hash; lockout on failures',
                  ),
                  onTap: _changePin,
                ),
                ListTile(
                  leading: const Icon(Icons.lock_clock_outlined),
                  title: const Text('Lock now'),
                  onTap: () {
                    AppServices.of(context).pinGate.lock();
                    setState(() => _authorized = false);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.ios_share_outlined),
                  title: const Text('Export backup'),
                  subtitle: const Text(
                    'JSON with schema + SHA-256 checksum (share/save)',
                  ),
                  onTap: _export,
                ),
                ListTile(
                  leading: const Icon(Icons.upload_file_outlined),
                  title: const Text('Import backup file'),
                  subtitle: const Text(
                    'Old TankCalc or new format; checksum enforced',
                  ),
                  onTap: _importFromFile,
                ),
                ListTile(
                  leading: const Icon(Icons.content_paste),
                  title: const Text('Import backup by pasting JSON'),
                  onTap: _importFromPaste,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
