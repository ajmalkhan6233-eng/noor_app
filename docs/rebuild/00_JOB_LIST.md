# NOOR REBUILD — JOB LIST (Freebuff works top to bottom)
<!-- If the next line says PAUSE, stop and wait. Ajmal or Claude removes it to resume. -->
RUN

# NEXT JOB: J12 Calendar + tracker
(Do ONLY the job named on the line above. When it is green, tick it, change this line to the next unticked job, push, and continue.)

## RESUME NOTE (Claude, 13 Dec 19:30) — read first, it overrides the job order below
- Done: J0-J3, J13 (donation text gone). J14 is partly done.
- **Next: J4, then J5, J6 ... J12, strictly in order, ONE job per run. Do not jump ahead. Do not write J17 "hand back" until J15 is green.**
- For J4-J12, "rebuild" means: take that feature's screens, remove every stub/decoration use (Motion, StaggeredFadeIn, GlowHeroTitle, ParallaxLayer, CosmicBackground ...), make the screen plain Material 3, check each bullet of that job, fix what is missing, and add the tests listed. Keep the working logic.
- After each job: tick `[x]` here, push, and write one line in REBUILD_LOG.md. Then go straight to the next job.
- J16 APK: Claude does it from the cloud. Write "READY FOR APK" at the top of REBUILD_LOG.md after J15.

Rules for every job:
- Work on branch `rebuild/v2` only.
- One job = one or a few small commits. After each job, push.
- The cloud "Test only (no APK)" workflow runs analyze + tests. Check it with `gh run list --branch rebuild/v2 --limit 3`, or open https://github.com/ajmalkhan6233-eng/noor_app/actions.
- Tick `[x]` only when the cloud run is green. Write one line per job in `REBUILD_LOG.md`: job, result, run link, anything UNVERIFIED.
- Full background: `NOOR_REBUILD_MASTER.md` (read Parts 3, 4 and 5 before starting).
- If a job is blocked, write the reason in the log, skip it, and continue with the next job. Never stop to ask Ajmal. Put the blocked items at the top of the log.

## Jobs
- [x] **J0 Setup.** Steps:
  - `git status`. If there are local changes to tracked files: `git stash push -m before-rebuild` (no `-u`; the root `AGENTS.md` must stay).
  - `git fetch origin`, then `git checkout rebuild/v2`, then `git pull`.
  - Read NOOR_REBUILD_MASTER.md.
  - Start REBUILD_LOG.md.
- [x] **J1 Inventory.** List in the log:
  - every file you will KEEP / REWRITE / DROP (Part 5)
  - every test that belongs to a DROP file (to delete with it)

  No code changes yet.
- [x] **J2 Drop the decoration.** Delete:
  - effects, motion, cosmic/glass/glow/parallax/kinetic/draggable widgets, the splash sequence leftovers
  - the rich theme files and the rich-visuals controller/switch
  - Cormorant and Inter fonts (pubspec + assets)
  - Hajj/streak/donation remnants, and the tests of the deleted files

  Make it compile with temporary plain placeholders. Cloud green.
- [x] **J3 New theme + app start.** Steps:
  - One Material 3 theme file (seed green, light/dark from the system).
  - New `main.dart` / `app.dart`: safe database open with an error screen; no splash timer; onboarding flag persisted.
  - Native launch screen shows "Bismillah · Noor" (static).
  - Bottom bar: Home · Quran · Duas · Tasbih · More.
  - Tests: first frame has no pending timers; onboarding shows once.
- [x] **J4 Onboarding.** Steps:
  - Language, then GPS or one of the 25 districts, then notifications + exact alarm + battery (each explained in one line, asked once), then done.
  - Tests for each step and for "Not now".
- [x] **J5 Home.** Steps:
  - Next prayer + countdown (minute ticks, seconds only in the last 60 s).
  - 6 times with iqamah and per-prayer adhan bells.
  - Gregorian + Hijri date, refreshed after midnight; ayah of the day.
  - Tests: no ticker after settle; midnight rollover; light/dark; 200% text with no overflow.
- [x] **J6 Prayer settings + adhan.** Steps:
  - Method (default ACJU match), madhab, offsets, iqamath, reciter preview (native channel), Silent Mode, monthly timetable (lazy list).
  - Keep the notification engine: 14-day horizon, WorkManager daily refresh, boot restore, exact-alarm heads-up.
  - Tests: scheduling uses exact mode; switching a prayer off cancels it.
- [x] **J7 Quran.** Steps:
  - Surah list (lazy); reader; long-press bookmark; last-read resume; optional English line.
  - Audio bar prepared on open; tap-ayah for the 15 timed surahs only.
  - Full-Quran page reader from the disk cache; download audio for surahs not bundled.
  - Search: normalise Arabic input and a search-only column, plus English. **Never change the displayed Tanzil text.**
  - Tests: SHA-256 check still passes; plain-alef search finds الرحمن; bookmark race; audio prepare/resume with a fake player.
- [x] **J8 Duas.** Steps:
  - Categories, search (the tap opens the item), bookmarks, Arabic + English + reference, from the existing JSON only.
  - Tests: counts unchanged (150 items); search tap works.
- [x] **J9 Tasbih.** Steps:
  - Big tap area, count, target, haptic tick + pulse at 33/66/100, dhikr choice, reset with confirm, saved.
  - Tests for milestones and persistence.
- [x] **J10 Qibla.** Steps:
  - Degrees + an arrow via `Transform.rotate` (throttled ~15/s, unit-vector filter), "turn left/right X°", check within ±5°.
  - Calibration hint; "compass not available"; GPS timeout, then district fallback; declination channel.
  - No CustomPainter, no blur.
  - Tests: Colombo 294.79°, Kandy 294.16°, Jaffna 291.83° within 0.1°; 359°/1° filter gives about 0°.
- [x] **J11 Zakat.** Steps:
  - Comma-safe inputs, nisab basis choice, result, rules note, missing-price heads-up.
  - Tests at and around nisab.
- [ ] **J12 Calendar + tracker.** Steps:
  - Hijri month with offset + Sri Lanka holidays + reminders (real notifications).
  - Tracker: today's 5 ticks (tick guard), fasting, simple 7-day view. Replace per-day query loops with one ranged query.
  - Tests for each.
- [x] **J13 More / Settings / About.** Steps:
  - Language, theme (system/light/dark), notification/exact-alarm/battery buttons, backup/restore.
  - About: version, build stamp, CC BY credits, licences incl. SIL OFL; privacy text, Help/FAQ, feedback by email.
  - No donation text anywhere (`grep -ri donat lib` is empty).
- [x] **J14 Strings + accessibility.** (DONE ENOUGH. Do not touch strings again until J4-J12 are finished.) Steps:
  - Zero hard-coded user-facing English (everything via ARB); missing ta/si fall back to English.
  - Write the list of untranslated keys to `docs/rebuild/TRANSLATE_LIST.md` for a human; never machine-translate religious words.
  - Semantics on every interactive widget; 48 dp targets; remove the ×1.15 text-scale boost.
- [ ] **J15 Clean-up.** Steps:
  - Every Dart file ≤ 150 lines.
  - Cancel all stream subscriptions; `isClosed` checks before emit.
  - Remove the `adhan/src/internal` import if a public API can replace it (prayer maths output must stay identical; prove it with the ACJU test).
  - Version 2.0.0+10 in pubspec + app_info; app label "Noor".
  - Cloud green.
- [ ] **J16 Cloud APK.** Steps:
  - Dispatch "Build arm64-only APK" on `rebuild/v2` (`gh workflow run build-arm64.yml --ref rebuild/v2`, or the Actions page).
  - Confirm the run is green and the log shows release signing.
  - Download link: https://github.com/ajmalkhan6233-eng/noor_app/raw/apk-releases/dist/noor-arm64.apk
- [ ] **J17 Hand back.** Steps:
  - Finish REBUILD_LOG.md: blocked items first, then done jobs with run links, then UNVERIFIED items, then Ajmal's phone test checklist (Part 5).
  - Also update `AI_MEMORY/LIVE.md` (one short status line).
  - **Stop. Do not merge to main. Do not upload to Play.**
