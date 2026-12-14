// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Permission and done step widgets for LocationOnboardingScreen.

import 'package:flutter/material.dart';

import '../constants/app_color_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import 'onboarding_shared_widgets.dart';

class PermissionsStep extends StatelessWidget {
  const PermissionsStep({
    super.key,
    required this.working,
    required this.onAllow,
    required this.onSkip,
  });

  final bool working;
  final VoidCallback onAllow;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Notifications', style: TextStyle(color: colors.ink)),
        Text(l10n.welcomeReasonNotifications,
            style: TextStyle(color: colors.sage)),
        const SizedBox(height: 12),
        Text('Exact alarms', style: TextStyle(color: colors.ink)),
        Text(l10n.welcomeReasonAlarms,
            style: TextStyle(color: colors.sage)),
        const SizedBox(height: 12),
        Text('Battery', style: TextStyle(color: colors.ink)),
        Text('Keeps the adhan running in the background.',
            style: TextStyle(color: colors.sage)),
        const Spacer(),
        onboardingActionRow(
          onSkip: onSkip,
          primary: working ? l10n.welcomeWorking : l10n.welcomeButton,
          onPrimary: working ? null : onAllow,
        ),
      ],
    );
  }
}

class DoneStep extends StatelessWidget {
  const DoneStep({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        const Spacer(),
        Text('You are all set.',
            style: TextStyle(color: colors.ink, fontSize: 20)),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onDone,
            child: const Text('Done'),
          ),
        ),
      ],
    );
  }
}

