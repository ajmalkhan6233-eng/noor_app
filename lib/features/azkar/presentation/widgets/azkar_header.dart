// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Large centered screen title.

import 'package:flutter/material.dart';
import '../../../../core/constants/app_color_tokens.dart';

class AzkarHeader extends StatelessWidget {
  const AzkarHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 20),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: context.colors.goldMuted,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
