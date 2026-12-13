// Bismillahir Rahmanir Raheem — watermark: ALLAH
import 'package:flutter/material.dart';

enum AppThemeModeOption { simple }

class AppThemeController {
  static final instance = AppThemeController();
  final ValueNotifier<ThemeMode?> themeMode = ValueNotifier(null);
  final ValueNotifier<AppThemeModeOption> option = ValueNotifier(AppThemeModeOption.simple);

  void apply(dynamic mode) {}
}
