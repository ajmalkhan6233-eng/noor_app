// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// First-run onboarding: language, then location (GPS or one of the
// 25 districts), then notifications + exact alarm + battery, then
// done. Each step has a "Not now" that skips without blocking the
// next step. Asked once, never again.

import 'package:flutter/material.dart';

import '../app_locale_controller.dart';
import '../constants/app_color_tokens.dart';
import '../constants/app_spacing.dart';
import '../permissions/permission_gateway.dart';
import '../permissions/permission_onboarding.dart';
import '../../features/settings/data/app_locale.dart';
import '../../features/settings/data/settings_repository.dart';
import 'onboarding_step_widgets.dart';
import 'onboarding_permission_widgets.dart';

class LocationOnboardingScreen extends StatefulWidget {
  const LocationOnboardingScreen({
    super.key,
    required this.onFinished,
    this.gateway,
    this.settingsRepository,
  });

  final VoidCallback onFinished;
  final PermissionGateway? gateway;
  final SettingsRepository? settingsRepository;

  @override
  State<LocationOnboardingScreen> createState() =>
      _LocationOnboardingScreenState();
}

class _LocationOnboardingScreenState extends State<LocationOnboardingScreen> {
  int _step = 0;
  bool _working = false;
  AppLocaleOption _selectedLocale = AppLocaleOption.english;
  String? _selectedDistrict;
  bool _useGps = true;

  Future<void> _finish() async {
    final repository = widget.settingsRepository ?? SettingsRepository();
    final settings = await repository.load();
    await repository.save(
      settings
          .copyWith(
            hasSeenLocationOnboarding: true,
            locale: _selectedLocale,
          )
          .withSelectedDistrict(_useGps ? null : _selectedDistrict),
    );
    AppLocaleController.instance.locale.value = _selectedLocale.locale;
    if (mounted) widget.onFinished();
  }

  Future<void> _runPermissions() async {
    if (_working) return;
    setState(() => _working = true);
    await PermissionOnboarding(gateway: widget.gateway).run();
    if (mounted) setState(() => _step = 3);
  }

  void _skipPermissions() => setState(() => _step = 3);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.paper,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: _step == 0
              ? LanguageStep(
                  selected: _selectedLocale,
                  onSelect: (o) => setState(() => _selectedLocale = o),
                  onContinue: () => setState(() => _step = 1),
                  onSkip: () => setState(() => _step = 1),
                )
              : _step == 1
                  ? LocationStep(
                      useGps: _useGps,
                      selectedDistrict: _selectedDistrict,
                      onUseGps: () => setState(() => _useGps = true),
                      onDistrict: (d) => setState(() {
                        _selectedDistrict = d;
                        _useGps = false;
                      }),
                      onContinue: () => setState(() => _step = 2),
                      onSkip: () => setState(() => _step = 2),
                    )
                  : _step == 2
                      ? PermissionsStep(
                          working: _working,
                          onAllow: _runPermissions,
                          onSkip: _skipPermissions,
                        )
                      : DoneStep(onDone: _finish),
        ),
      ),
    );
  }
}