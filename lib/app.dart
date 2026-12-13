// Bismillahir Rahmanir Raheem — watermark: ALLAH

import 'package:flutter/material.dart';
import 'core/app_locale_controller.dart';
import 'core/constants/app_strings.dart';
import 'core/constants/app_theme.dart';
import 'core/constants/app_color_tokens_simple.dart';
import 'core/presentation/location_onboarding_screen.dart';
import 'features/home/presentation/home_dashboard.dart';
import 'features/settings/data/app_locale.dart';
import 'features/settings/data/settings_repository.dart';
import 'l10n/generated/app_localizations.dart';

class NoorApp extends StatefulWidget {
  const NoorApp({super.key});

  @override
  State<NoorApp> createState() => _NoorAppState();
}

class _NoorAppState extends State<NoorApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  bool _onboardingPushed = false;

  @override
  void initState() {
    super.initState();
    SettingsRepository().load().then((settings) {
      AppLocaleController.instance.locale.value ??= settings.locale.locale;
      if (!settings.hasSeenLocationOnboarding) _maybePushOnboarding();
    });
  }

  void _maybePushOnboarding() {
    if (_onboardingPushed) return;
    _onboardingPushed = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigatorKey.currentState?.push(
        MaterialPageRoute<void>(
          builder: (_) => LocationOnboardingScreen(
            onFinished: () => Navigator.of(_navigatorKey.currentContext!).pop(),
          ),
          fullscreenDialog: true,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: AppLocaleController.instance.locale,
      builder: (context, locale, _) {
        return MaterialApp(
          navigatorKey: _navigatorKey,
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          themeMode: ThemeMode.system,
          theme: buildAppTheme(appColorTokensSimpleLight),
          darkTheme: buildAppTheme(appColorTokensSimpleDark),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const HomeDashboard(),
        );
      },
    );
  }
}
