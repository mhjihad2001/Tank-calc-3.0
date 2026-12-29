import 'package:material_ui/material_ui.dart';

import '../../app/services.dart';
import '../../core/security/pin_gate.dart';

/// Ensures the operator is authorized for a protected area.
/// First use sets a PIN (no default/master PIN exists).
/// Returns true when unlocked.
Future<bool> ensureUnlocked(BuildContext context) async {
  final gate = AppServices.of(context).pinGate;
  if (gate.isUnlocked) return true;
  final isSet = await gate.isPinSet;
  if (!context.mounted) return false;
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _PinDialog(gate: gate, settingNew: !isSet),
  );
  return result ?? false;
}

class _PinDialog extends StatefulWidget {
  const _PinDialog({required this.gate, required this.settingNew});
  final PinGateService gate;
  final bool settingNew;

  @override
  State<_PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<_PinDialog> {
  final _pin = TextEditingController();
  final _confirm = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _pin.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (widget.settingNew) {
        if (_pin.text != _confirm.text) {
          setState(() => _error = 'PINs do not match.');
          return;
        }
        await widget.gate.setPin(_pin.text);
        if (mounted) Navigator.pop(context, true);
        return;
      }
      final result = await widget.gate.verify(_pin.text);
      switch (result) {
        case PinVerifyResult.ok:
          if (mounted) Navigator.pop(context, true);
        case PinVerifyResult.wrong:
          setState(() => _error = 'Incorrect PIN.');
        case PinVerifyResult.locked:
          final remaining = await widget.gate.lockoutRemaining();
          setState(
            () => _error =
                'Too many attempts. Try again in ${remaining.inSeconds + 1}s.',
          );
        case PinVerifyResult.notSet:
          setState(() => _error = 'No PIN set. Reopen to set one.');
      }
    } on ArgumentError catch (e) {
      setState(() => _error = '${e.message}');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.settingNew ? 'Set operator PIN' : 'Enter PIN'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.settingNew
                ? 'Calibration and settings are protected. Choose a PIN '
                      '(4–32 characters). There is no default PIN — '
                      'remember it.'
                : 'This area is protected.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _pin,
            obscureText: true,
            autofocus: true,
            decoration: InputDecoration(
              labelText: widget.settingNew ? 'New PIN' : 'PIN',
              errorText: _error,
            ),
            onSubmitted: (_) => _submit(),
          ),
          if (widget.settingNew) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _confirm,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Confirm PIN'),
              onSubmitted: (_) => _submit(),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: Text(widget.settingNew ? 'Set PIN' : 'Unlock'),
        ),
      ],
    );
  }
}
