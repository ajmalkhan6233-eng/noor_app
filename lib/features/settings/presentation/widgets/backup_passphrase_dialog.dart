// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Shared passphrase prompt for both export (asks twice, so a typo
// can't lock someone out of their own backup) and import (asks once).

import 'package:flutter/material.dart';
import '../../../../core/constants/app_color_tokens.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../l10n/generated/app_localizations.dart';


/// Returns the entered passphrase, or `null` if cancelled.
Future<String?> promptForPassphrase(
  BuildContext context, {
  required bool confirmationRequired,
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _PassphraseDialog(confirmationRequired: confirmationRequired),
  );
}

class _PassphraseDialog extends StatefulWidget {
  const _PassphraseDialog({required this.confirmationRequired});
  final bool confirmationRequired;

  @override
  State<_PassphraseDialog> createState() => _PassphraseDialogState();
}

class _PassphraseDialogState extends State<_PassphraseDialog> {
  final _passphrase = TextEditingController();
  final _confirm = TextEditingController();
  String? _error;

  void _submit() {
    final l10n = AppLocalizations.of(context)!;
    if (_passphrase.text.length < 6) {
      setState(() => _error = l10n.backupPassphraseTooShort);
      return;
    }
    if (widget.confirmationRequired && _passphrase.text != _confirm.text) {
      setState(() => _error = l10n.backupPassphraseMismatch);
      return;
    }
    Navigator.of(context).pop(_passphrase.text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.colors.card,
      title: Text(
        widget.confirmationRequired ? AppLocalizations.of(context)!.backupPassphraseTitleChoose : AppLocalizations.of(context)!.backupPassphraseTitleEnter,
        style: AppTypography.body(context.colors.ink),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.confirmationRequired)
            Text(
              AppLocalizations.of(context)!.backupPassphraseHint,
              style: TextStyle(color: context.colors.sage, fontSize: AppTypography.captionSize),
            ),
          const SizedBox(height: 12),
          TextField(
            controller: _passphrase,
            obscureText: true,
            autofocus: true,
            style: AppTypography.body(context.colors.ink),
            decoration: InputDecoration(labelText: AppLocalizations.of(context)!.backupPassphraseLabel),
          ),
          if (widget.confirmationRequired) ...[
            const SizedBox(height: 8),
            TextField(
              controller: _confirm,
              obscureText: true,
              style: AppTypography.body(context.colors.ink),
              decoration: InputDecoration(labelText: AppLocalizations.of(context)!.backupPassphraseConfirmLabel),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: const TextStyle(color: Colors.redAccent, fontSize: AppTypography.captionSize)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(AppLocalizations.of(context)!.commonCancel),
        ),
        TextButton(onPressed: _submit, child: Text(AppLocalizations.of(context)!.onboardingContinue)),
      ],
    );
  }
}
