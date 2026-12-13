// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Entry point. Deliberately thin — all real setup happens in `app.dart`
// and the `core/` services, so this file never needs to grow.

import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/database/database_helper.dart';
import 'core/database/restored_data_guard.dart';
import 'features/prayer_times/data/background_adhan_task.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  if (!kIsWeb) {
    await runRestoredDataGuard(prefs, wipe: () async {
      final db = await DatabaseHelper.instance.database;
      await db.delete('prayer_completions');
      await db.delete('fasting_days');
    });
  }
  runApp(const NoorApp());
  if (!kIsWeb) unawaited(registerDailyAdhanRefresh());
}
