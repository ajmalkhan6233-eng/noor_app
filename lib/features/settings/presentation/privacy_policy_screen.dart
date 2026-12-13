// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Required even for a mostly-offline app (CLAUDE.md's Phase 3 release
// checklist) — a static page, no network call to fetch it. Every
// claim here is a direct statement of what this codebase actually
// does: no ad/analytics SDK in pubspec.yaml, location read via
// Geolocator and only ever written to the on-device encrypted
// database. 2026-09-03: this app's one deliberate, scoped exception —
// optional, user-initiated Quran audio downloads
// (surah_audio_download_service.dart) — means the blanket "no
// INTERNET permission at all" claim below no longer holds; updated to
// describe the actual, narrower scope instead of leaving a stale
// absolute claim standing.

import 'package:flutter/material.dart';
import '../../../l10n/generated/app_localizations.dart';

import '../../../core/constants/app_typography.dart';
import '../../../core/presentation/widgets/app_card.dart';
import '../../../core/presentation/widgets/section_header.dart';
import '../../../core/constants/app_color_tokens.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.paper,
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.privacyPolicyTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader('Summary'),
                const SizedBox(height: 8),
                Text(
                  'noor does not collect, store, or transmit any personal '
                  'data to us or to any third party. There are no ads, no '
                  'analytics, and no account to create.',
                  style: TextStyle(color: context.colors.ink, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader('Location'),
                const SizedBox(height: 8),
                Text(
                  'If you enable location, it is used only to calculate '
                  'prayer times and the Qibla direction for where you are. '
                  'It is read from the device, used on the device, and '
                  'never sent anywhere — this has nothing to do with the '
                  'optional audio-download feature described below, and '
                  'no code path ever connects the two. '
                  'If location is off, noor uses the last place it knew, or '
                  'a default, and you can allow location at any time in '
                  'Settings.',
                  style: TextStyle(color: context.colors.ink, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader('What stays on your device'),
                const SizedBox(height: 8),
                Text(
                  'Your prayer-tracker history, bookmarks, dhikr counts, '
                  'Zakat entries, and settings are stored in a locally '
                  'encrypted database and never sync anywhere. Uninstalling '
                  'the app deletes this data permanently.',
                  style: TextStyle(color: context.colors.ink, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader('Permissions'),
                const SizedBox(height: 8),
                Text(
                  '• Location — prayer times and Qibla direction.\n'
                  '• Notifications and exact alarms — adhan and iqamah reminders.\n'
                  '• Do Not Disturb access — only if you turn on Silent Mode.\n'
                  '• Internet — used only if you choose to download extra '
                  'Quran recitation audio. The files come from archive.org, '
                  'which (like any website) sees your phone\'s IP address '
                  'for that download. Every other feature in noor, '
                  'including everything above, works with zero connectivity '
                  'and makes no network call of any kind.\n'
                  '• Background refresh — once a day, on your phone only, '
                  'noor re-schedules the adhan alarms so they keep coming '
                  'even if you do not open the app. No internet is used.',
                  style: TextStyle(color: context.colors.ink, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader('Contact'),
                const SizedBox(height: 8),
                Text(
                  'Questions about this policy can be sent through '
                  'Settings > Send Feedback.',
                  style: AppTypography.caption(context.colors.sage),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
