// Bismillahir Rahmanir Raheem — watermark: ALLAH
import 'package:flutter/material.dart';

class Motion {
  static const Duration short = Duration(milliseconds: 150);
  static const Duration duration = Duration(milliseconds: 200);
  static const Curve curve = Curves.easeInOut;

  static bool reduced(BuildContext context) {
    return MediaQuery.of(context).disableAnimations;
  }

  static Duration effective(BuildContext context, Duration d) => d;
}
