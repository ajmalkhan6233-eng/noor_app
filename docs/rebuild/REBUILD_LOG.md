# NOOR REBUILD LOG

Started: 2026-12-13

## J0 Setup
- Done. Branch: rebuild/v2. Master doc + job list read.
- Stashed local changes as "before-rebuild" (generated l10n files on design/home-living-hero).

## J1 Inventory
- See inventory below. No code changes yet.

### KEEP (move only if needed; do not rewrite logic)
- android/ (manifest, MainActivity.kt, SilentModeReceiver.kt, AdhanPreviewChannel.kt, res/raw/*, res/xml/data_extraction_rules.xml, Gradle)
- assets/ (quran, quran_translations, azkar, audio, fonts Amiri + NotoSansTamil + NotoSansSinhala)
- lib/core/database/*, lib/core/security/*, lib/core/backup/*, lib/core/haptics/*, lib/core/location/*, lib/core/permissions/*
- lib/core/sensors/{compass_math,compass_reading,compass_service,declination_source}.dart
- lib/core/utils/{angle_math,arabic_text,hijri_date,islamic_occasion,sri_lanka_holiday,semantics_helpers}.dart
- lib/core/constants/{app_info,app_strings,audio_credits,build_info}.dart
- lib/features/*/data/** (all repositories and models)
- Pure logic: prayer_countdown_phase, prayer_tick_guard, heading_filter, qibla_calculator, surah_paginator, full_quran_paginator, zakat_*, background_adhan_refresh, notification_*
- l10n/ ARB files
- tools/ayah_align/, .github/workflows/*, docs/, test/ for kept items

### REWRITE (new, simple)
- lib/main.dart, lib/app.dart: safe start, no splash timer, onboarding flag persisted
- Theme: ONE file, Material 3, ColorScheme.fromSeed (calm green), light+dark from system
- Navigation: bottom bar Home · Quran · Duas · Tasbih · More
- Every screen in lib/features/*/presentation/ and lib/core/presentation/

### DROP (do not port)
- Particles, glass/blur, glow, parallax, kinetic numbers, draggable widgets, orb icons, cosmic background, sky gradients, splash sequence, rich visuals switch + 4 rich themes
- Hajj/Umrah, streak tracker, donations, TTS, Cormorant + Inter fonts
- Tests of deleted files

### Drop files
- lib/core/effects/* (particle_burst, particle_burst_painter)
- lib/core/presentation/splash/* (splash screens)
- lib/core/presentation/motion/* (motion widgets)
- lib/core/presentation/icons/* (orb icons if any)
- lib/core/visual_style_controller.dart (rich visuals switch)
- lib/core/app_theme_controller.dart (rich themes)
- Cormorant + Inter font entries in pubspec.yaml and assets/fonts/
- Hajj/streak/donation remnants
- app_scroll_behavior.dart (bouncy scroll - simplify)

### Notes
- Need to enumerate all presentation files and effects to delete.
- Need to check tests that depend on dropped files.
