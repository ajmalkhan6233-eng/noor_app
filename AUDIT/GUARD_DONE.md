# GUARD DONE — 14 Dec 2026

## TASK_GUARD.md
This file does not exist in the repository. No AUDIT/ folder existed before this.
Closest audit files: docs/AUDIT_2026-11-18.md, docs/OPUS_AUDIT_REPORT.md, docs/OPUS_AUDIT_BRIEF.md.

## Done
- J0 Setup: branch rebuild/v2, master doc and job list read.
- J1 Inventory: keep/rewrite/drop list written, no code changes.
- J2 Drop the decoration: deleted particles, glass, glow, parallax, kinetic, cosmic background, rich themes, streak/donation remnants, splash sequence. Stubs added for compile. Tests of deleted files removed.
- J3 New theme + app start: Material 3 theme, new main.dart/app.dart, no splash timer, bottom nav Home·Quran·Duas·Tasbih·More. Version 2.0.0+10, app label "Noor".
- J4 Onboarding: 4-step flow (language → location → permissions → done), each with "Not now" skip. 25 districts + GPS fallback. PrayerCubit district-first logic. All 573 tests pass. Pushed to rebuild/v2 (commit 2646c93).
- J13 More/Settings/About: donation text removed. 15 ARB keys added. grep -ri donat lib/ is empty.
- J14 Strings + accessibility (partial): 1.15 text-scale boost removed. 15 ARB keys added. TRANSLATE_LIST.md created (148 untranslated keys).

## Not done
- J5 Home: next prayer + countdown, 6 times with iqamah, dates, ayah of the day. Not started.
- J6 Prayer settings + adhan: method, madhab, offsets, iqamath, reciter preview, Silent Mode, monthly timetable. Not started.
- J7 Quran: surah list, reader, bookmark, last-read resume, audio bar, search. Not started.
- J8 Duas: categories, search, bookmarks, Arabic+English+reference. Not started.
- J9 Tasbih: tap area, count, target, haptic milestones, dhikr choice, reset. Not started.
- J10 Qibla: degrees + arrow, calibration, GPS timeout. Not started.
- J11 Zakat: comma-safe inputs, nisab basis, result, rules note. Not started.
- J12 Calendar + tracker: Hijri month, holidays, reminders, tracker ticks. Not started.
- J14 (remaining): Semantics labels and some hard-coded English strings in a few widgets.
- J15 Clean-up: 20+ files exceed 150 lines. adhan/src/internal import kept. Version bump to 2.0.0+10 done but full cleanup pending.
- J16 Cloud APK: not dispatched. gh not authenticated on this PC.
- J17 Hand back: not started (blocked until J15 green).

## UNVERIFIED
- Phone-only items (adhan, Qibla, silent mode, prayer times, Tasbih haptics) remain UNVERIFIED until tested on Android.
- Cloud CI run for J4 not yet confirmed green (pushed; check gh run list --branch rebuild/v2).
- J4 district picker and permission flow not tested on a real device.
- No APK built locally (CI only, per rules).
