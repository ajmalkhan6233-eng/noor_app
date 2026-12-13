// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Fix Queue 5: saving a name should fire haptic feedback in sync with
// the card's dismiss transition — this proves the feedback actually
// fires on save, using a fake HapticService rather than a real
// vibration (untestable in flutter test).

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noor/core/haptics/haptic_service.dart';
import 'package:noor/l10n/generated/app_localizations.dart';
import 'package:noor/features/prayer_tracker/presentation/widgets/profile_name_card.dart';
import 'package:noor/features/settings/logic/settings_cubit/settings_cubit.dart';

class _FakeHapticService implements HapticService {
  int tapCount = 0;

  @override
  void tap() => tapCount++;

  @override
  Future<void> milestonePulse() async {}

  @override
  Future<void> feedbackForCount(int count) async {}

  @override
  bool isMilestone(int count) => false;
}

Widget _wrap(Widget child) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: BlocProvider(create: (_) => SettingsCubit(), child: child)),
  );
}

void main() {
  testWidgets('saving a name fires a haptic tap', (tester) async {
    final haptics = _FakeHapticService();
    await tester.pumpWidget(_wrap(ProfileNameCard(hapticService: haptics)));

    await tester.enterText(find.byType(TextField), 'Ajmal');
    await tester.tap(find.byIcon(Icons.check));
    await tester.pump();

    expect(haptics.tapCount, 1);
  });
}
