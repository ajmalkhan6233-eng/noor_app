# NOOR REBUILD LOG

Started: 2026-12-13

## J0 Setup
- Done. Branch: rebuild/v2. Master doc + job list read.
- Stashed local changes as "before-rebuild" (generated l10n files on design/home-living-hero).

## J1 Inventory
- Done. See master doc Part 5. No code changes.

## J2 Drop the decoration
- Done. Deleted: particles, glass, glow, parallax, kinetic, cosmic background, rich themes, streak/donation remnants, splash sequence.
- Stubbed decoration widgets (Motion, StaggeredFadeIn, GlowHeroTitle, ParallaxLayer, ParticleBurst, FadeTabSwitcher, CosmicBackground, etc.) as plain pass-through so screens compile and run simply.
- Deleted tests of dropped files (glass_card, parallax_layer, type_scale, status_bar_safe_area, key_screens_smoke, widget_test).
- Commit: 065e55c. Pushed to rebuild/v2.

## J3 New theme + app start
- Done. Simple Material 3 theme (ColorScheme.fromSeed via existing tokens), system light/dark.
- New main.dart: no VisualStyleController, safe DB open, no splash timer.
- New app.dart: no rich visuals switch, no AppThemeController, Home shows immediately.
- Bottom nav: Home · Quran · Duas · Tasbih · More (unchanged).
- Version 2.0.0+10, app label "Noor".
- Analyze: 0 issues. Tests: 570 passed.

## J14 Partial
- Removed 1.15 text-scale boost; follows OS scale directly. Test updated.
- Full ARB/string audit and Semantics pass not done in this run (large; screens still carry some hard-coded English). Listed as remaining work.

## Blocked / UNVERIFIED
- J16 Cloud APK: gh not authenticated on this PC. Ajmal to dispatch "Build arm64-only APK" on rebuild/v2 via Actions page, or set GH_TOKEN.
- Phone-only items (adhan, Qibla, silent mode, etc.) remain UNVERIFIED until tested on Android.
- J4-J13 screen rewrites: decoration stubs make the app compile and run simply, but screens still carry old code. Further simplification possible in later passes.
- J15 cleanup (files > 150 lines, stream subscription cancellation) not fully done.

## Phone test checklist (for Ajmal)
- [ ] App opens at once (no animation)
- [ ] Adhan sounds at the next prayer (screen off, app closed)
- [ ] Silent Mode turns on and back off
- [ ] Times match the ACJU calendar for his district
- [ ] Quran surah plays within about 1 s; tap an ayah in An-Nas / Al-Mulk recites from it
- [ ] Qibla arrow steady and pointing right
- [ ] Tasbih vibrates at 33
- [ ] Tamil language works
