// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Language and location step widgets for LocationOnboardingScreen.

import 'package:flutter/material.dart';

import '../constants/app_color_tokens.dart';
import '../../features/settings/data/app_locale.dart';
import '../../features/prayer_times/data/sri_lanka_district.dart';
import '../../l10n/generated/app_localizations.dart';
import 'onboarding_shared_widgets.dart';

class LanguageStep extends StatelessWidget {
  const LanguageStep({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.onContinue,
    required this.onSkip,
  });

  final AppLocaleOption selected;
  final ValueChanged<AppLocaleOption> onSelect;
  final VoidCallback onContinue;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.welcomeLanguageLabel,
            style: TextStyle(color: colors.sage)),
        const SizedBox(height: 10),
        Row(
          children: [
            for (final option in AppLocaleOption.values) ...[
              if (option != AppLocaleOption.values.first)
                const SizedBox(width: 8),
              Expanded(
                child: OnboardingChoiceButton(
                  label: option.nativeName,
                  selected: option == selected,
                  onTap: () => onSelect(option),
                ),
              ),
            ],
          ],
        ),
        const Spacer(),
        onboardingActionRow(onSkip: onSkip, primary: l10n.onboardingContinue, onPrimary: onContinue),
      ],
    );
  }
}

class LocationStep extends StatelessWidget {
  const LocationStep({
    super.key,
    required this.useGps,
    required this.selectedDistrict,
    required this.onUseGps,
    required this.onDistrict,
    required this.onContinue,
    required this.onSkip,
  });

  final bool useGps;
  final String? selectedDistrict;
  final VoidCallback onUseGps;
  final ValueChanged<String> onDistrict;
  final VoidCallback onContinue;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Choose your location',
            style: TextStyle(color: colors.ink, fontSize: 18)),
        const SizedBox(height: 8),
        Text('Use GPS or pick a district.',
            style: TextStyle(color: colors.sage)),
        const SizedBox(height: 16),
        OnboardingChoiceButton(label: 'Use GPS', selected: useGps, onTap: onUseGps),
        const SizedBox(height: 8),
        DropdownButton<String>(
          value: selectedDistrict,
          hint: const Text('Choose a district'),
          items: sriLankaDistricts
              .map((d) => DropdownMenuItem(value: d.name, child: Text(d.name)))
              .toList(),
          onChanged: (v) {
            if (v != null) onDistrict(v);
          },
        ),
        const Spacer(),
        onboardingActionRow(onSkip: onSkip, primary: l10n.onboardingContinue, onPrimary: onContinue),
      ],
    );
  }
}