import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/utils/formatters.dart';
import '../../domain/engines/calibration_csv.dart';
import '../../domain/engines/calibration_engine.dart';
import '../../domain/engines/engine_exception.dart';
import '../../domain/engines/number_parser.dart';
import '../../domain/entities/tank.dart';

/// Calibration table editor (PIN-gated by caller). Rows are edited
/// locally and saved atomically after full engine validation.
class CalibrationEditorScreen extends StatefulWidget {
  const CalibrationEditorScreen({super.key, required this.tank});
  final Tank tank;

  @override
  State<CalibrationEditorScreen> createState() =>
      _CalibrationEditorScreenState();
}

class _CalibrationEditorScreenState extends State<CalibrationEditorScreen> {
  late List<CalibrationRow> _rows = [...widget.tank.calibrationRows]
    ..sort((a, b) => a.dipMm.compareTo(b.dipMm));
  String? _error;
  bool _dirty = false;

  String? _validate(List<CalibrationRow> rows) {
    if (rows.isEmpty) return null; // clearing calibration is allowed
    try {
      CalibrationTable(rows);
      return null;
    } on EngineException catch (e) {
      return e.message;
    }
  }

  void _setRows(List<CalibrationRow> rows) {
    final sorted = [...rows]..sort((a, b) => a.dipMm.compareTo(b.dipMm));
    setState(() {
      _rows = sorted;
      _dirty = true;
      _error = _validate(sorted);
    });
  }

  Future<void> _save() async {
    final error = _validate(_rows);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    await AppServices.of(context).repository
        .saveTank(widget.tank.copyWith(calibrationRows: _rows));
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Calibration saved')));
      Navigator.pop(context);
    }
  }

  Future<void> _editRow(int? index) async {
    final existing = index == null ? null : _rows[index];
    final result = await showDialog<CalibrationRow>(
      context: context,
      builder: (_) => _RowDialog(existing: existing),
    );
    if (result == null) return;
    final rows = [..._rows];
    if (index == null) {
      rows.add(result);
    } else {
      rows[index] = result;
    }
    _setRows(rows);
  }

  Future<void> _importCsvText(String text) async {
    try {
      final rows = CalibrationCsv.parse(text);
      _setRows(rows);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Imported ${rows.length} rows — review, then Save'),
          ),
        );
      }
    } on EngineException catch (e) {
      setState(() => _error = e.message);
    }
  }

  Future<void> _importFromFile() async {
    try {
      final picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['csv', 'txt'],
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      await _importCsvText(utf8.decode(bytes));
    } catch (e) {
      setState(() => _error = 'File import failed: $e');
    }
  }

  Future<void> _importFromPaste() async {
    final controller = TextEditingController();
    final text = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Paste calibration CSV'),
        content: TextField(
          controller: controller,
          maxLines: 10,
          decoration: const InputDecoration(
            hintText: 'dip_mm,volume_litres\n0,0\n1000,"102,400"',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Import'),
          ),
        ],
      ),
    );
    if (text != null && text.trim().isNotEmpty) await _importCsvText(text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Calibration — ${widget.tank.name}'),
        actions: [
          IconButton(
            tooltip: 'Import CSV file',
            icon: const Icon(Icons.upload_file_outlined),
            onPressed: _importFromFile,
          ),
          IconButton(
            tooltip: 'Paste CSV',
            icon: const Icon(Icons.content_paste),
            onPressed: _importFromPaste,
          ),
          IconButton(
            tooltip: 'Save',
            icon: const Icon(Icons.save_outlined),
            onPressed: _dirty ? _save : null,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editRow(null),
        icon: const Icon(Icons.add),
        label: const Text('Add row'),
      ),
      body: Column(
        children: [
          if (_error != null)
            MaterialBanner(
              content: Text(_error!),
              backgroundColor: theme.colorScheme.errorContainer,
              actions: [
                TextButton(
                  onPressed: () => setState(() => _error = null),
                  child: const Text('Dismiss'),
                ),
              ],
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              '${_rows.length} rows'
              '${_rows.length >= 2 ? ' • ${Formatters.mm(_rows.first.dipMm)} – ${Formatters.mm(_rows.last.dipMm)} • max ${Formatters.liters(_rows.last.volumeLiters)}' : ''}'
              '${_dirty ? ' • unsaved changes' : ''}',
              style: theme.textTheme.bodyMedium,
            ),
          ),
          Expanded(
            child: _rows.isEmpty
                ? const Center(
                    child: Text('No calibration rows. Add rows or import CSV.'),
                  )
                : ListView.builder(
                    itemCount: _rows.length,
                    itemBuilder: (context, i) {
                      final row = _rows[i];
                      return ListTile(
                        dense: true,
                        title: Text(Formatters.mm(row.dipMm)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(Formatters.liters(row.volumeLiters)),
                            IconButton(
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () => _editRow(i),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () =>
                                  _setRows([..._rows]..removeAt(i)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _RowDialog extends StatefulWidget {
  const _RowDialog({required this.existing});
  final CalibrationRow? existing;

  @override
  State<_RowDialog> createState() => _RowDialogState();
}

class _RowDialogState extends State<_RowDialog> {
  late final _dip = TextEditingController(
    text: widget.existing?.dipMm.toString() ?? '',
  );
  late final _volume = TextEditingController(
    text: widget.existing?.volumeLiters.toString() ?? '',
  );
  String? _error;

  @override
  void dispose() {
    _dip.dispose();
    _volume.dispose();
    super.dispose();
  }

  void _save() {
    final dip = NumberParser.tryParse(_dip.text);
    final volume = NumberParser.tryParse(_volume.text);
    if (dip == null || volume == null) {
      setState(() => _error = 'Enter valid dip and volume numbers.');
      return;
    }
    Navigator.pop(context, CalibrationRow(dipMm: dip, volumeLiters: volume));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? 'Add row' : 'Edit row'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _dip,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Dip (mm)',
              errorText: _error,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _volume,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Volume (L)'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('OK')),
      ],
    );
  }
}
