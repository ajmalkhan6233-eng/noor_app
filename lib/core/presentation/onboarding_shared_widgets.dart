// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Shared widgets for the onboarding step files.

import 'package:flutter/material.dart';

import '../constants/app_color_tokens.dart';
import '../constants/corner_radius.dart';

class OnboardingChoiceButton extends StatelessWidget {
  const OnboardingChoiceButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? colors.gold : Colors.transparent,
            borderRadius: BorderRadius.circular(context.radiusFor(10)),
            border: Border.all(
              color: selected ? colors.gold : colors.hairline,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? colors.paper : colors.ink,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

Widget onboardingActionRow({
  required VoidCallback onSkip,
  required String primary,
  required VoidCallback? onPrimary,
}) {
  return Row(
    children: [
      Expanded(
        child: OutlinedButton(
          onPressed: onSkip,
          child: const Text('Not now'),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: ElevatedButton(
          onPressed: onPrimary,
          child: Text(primary),
        ),
      ),
    ],
  );
}