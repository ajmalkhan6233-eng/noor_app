# NOOR (نور) — COMPLETE HANDOFF + REBUILD ORDER

- For: **Freebuff** (coding agent on Ajmal's PC). Written by Claude, 13 Dec 2026.
- Owner: **Ajmal Khan** (Sri Lanka). He is not a developer, so explain nothing technical to him.
- Repo: `github.com/ajmalkhan6233-eng/noor_app` (public). **Work branch: `rebuild/v2`. Never push to `main`.**
- Jobs, in order: `docs/rebuild/00_JOB_LIST.md`. Your log: `docs/rebuild/REBUILD_LOG.md`.

How this file is laid out:
- Part 1: everything Ajmal asked for, from day one, in his words where possible.
- Part 2: what was understood and built (the app as it is today).
- Part 3: every bug and challenge, fixed and still open.
- Part 4: the rules you may never break.
- Part 5: how to rebuild (what to keep, what to rewrite, what to drop).

---

## PART 1 — EVERYTHING AJMAL ASKED FOR, DAY ONE TO TODAY

### Who he is and how he works
- Ajmal runs a small shop in Sri Lanka. He builds Noor alone, as **sadaqah jariyah** (ongoing charity), so it is **free forever**.
- His order of priorities: "Faith first, family second, app third." His time is an amanah (a trust), so the simple path that finishes always wins.
- He talks to AI by voice-to-text, so words come through garbled, for example:
  - "Pubula" means Qibla
  - "Cloudport" means Claude Code
  - "Athan / Adhan app" means the **Athan Pro** app (IslamicFinder)
  - "pro version" means the best possible quality, not a paid tier
- He reads on a phone. He wants:
  - very short replies, with the result rather than the steps
  - "done" only when something is truly checked; otherwise say UNVERIFIED
  - the word "heads-up", never "problems"
- He has been burned many times by AI tools that said "done" when nothing had changed on the phone. **Proof beats promises.**

### Timeline of his requests

**5 Aug 2026 — day one (built from an iPhone, no computer)**
- Build a production-grade, offline Islamic app called noor for **Sri Lankan Muslims**, for the Google Play Store.
- Privacy must be built into the app, not just promised: no INTERNET permission, no analytics, no ads. This answers the 2020 Muslim Pro location-data scandal.
- Features asked for:
  - prayer times with iqamath times kept separate from the adhan
  - 25 Sri Lankan district presets, so GPS is not needed
  - Qibla (a 3D compass he can drag around)
  - the full Quran, with "every letter, dot and diacritic verified to Sharia standard"
  - azkar
  - tasbih (draggable, haptics at 33/66/100, a dhikr dropdown)
  - Zakat calculator and Hijri calendar
  - Hajj/Umrah guide with a pilgrimage tracker
  - English, Tamil and Sinhala
- Launch screen: "BISMILLAHIR RAHMANIR RAHEEM" against an expanding galaxy, with light travelling toward the viewer, on a background that is not black.
- Look: "looks like a child built it", so make it premium; a light theme like Athan; iOS-style bouncy scroll; "Allah" engraved in gold.
- Donation: hidden, never in the user's face. Study Muslim Pro and Athan. One step at a time.

**6 Aug**
- About 28 APK builds; builds 20–28 looked identical on his phone (stale installs, fixed later with a visible build stamp).
- He was upset that the splash changed without his permission, that the Qibla kept flickering, and that the Home notification toggles were too big.
- Added: prayer/fasting streak tracker, English translation, entrance animations.
- Declined: Nusuk app copies, and a cinematic UI copied from a video.

**8 Aug**
- Locked the "Cosmic" palette: obsidian #05070B, gold #FFB703, cyan #00F2FE.
- Built a parallel Google AI Studio version as a visual reference.
- Two-app plan: Noor (offline) first; "Noor AI" paused.
- Web preview set up on GitHub Pages.
- A 16-item polish list:
  - tasbih orb, timetable labels, Sri Lanka holidays, parallax
  - country picker, Umrah translation, About wording, Allah emboss
  - big-bang splash
  - per-prayer alarm toggles, adhan mute, early location prompt
  - icon weight
- He wants small UI notes batched into one command.

**26–31 Aug (Windows PC, borrowed Android phone, live testing)**
- v1 scope locked:
  - Hajj/Umrah removed (later deleted from the repo)
  - streak tracker cut
  - Sri Lanka holidays kept
  - English + Tamil for v1, Sinhala later
  - a masjid/community directory would be a separate app
- 5 selectable adhan reciters. Tasbih is tap-only (no dragging). Qibla is the needle only, with no compass ring.
- Built: progress screen, calendar reminders, Quran as continuous text and then real page-turn.
- 31 Aug:
  - after the location prompt, onboarding must ask for the **district** (e.g. Gampaha)
  - the launcher icon loads slowly and the app feels heavy
  - the splash should play only on first-ever launch or after a long gap; quick opens go straight to the prayer countdown
  - the Quran and Duas screens are missing their audio play buttons
  - remove "tap to count" from Azkar

**1–2 Sep**
- Moved some work to Google AI Studio near his usage limits. "Don't give all this complicated work. You can do all this."
- Learned the Play rules: AAB only, target API 36, 12 testers opted in for 14 continuous days.
- An MVP is fine if it is stable.
- Recruit testers through mosque WhatsApp groups.
- Full audit found the app about 99% complete. Standing rules written (scope discipline, device proof, religious text only from verified sources).

**5–6 Sep**
- Glossy 3D orb icons; Qibla set to "coming soon".
- New navy نور launcher icon; Bismillah moved into Home's greeting.
- Adhan reciters preview on tap. Azkar text-to-speech removed (it could crash).

**9 Sep**
- A long Gemini chat was lost; checked that GitHub was safe. Gemini kept making a blank new project instead of opening the real folder.

**13 Sep**
- Heads-up he raised:
  - **critical: no adhan sound or notification at prayer time**
  - the Quran loads slowly and has no page-turn animation
  - Quran search only matches Arabic
  - countdown digits are plain grey
  - he wants one number font across the app
- Workflow: Claude Code does the logic, Gemini does the visuals. Every fix proven on the device.

**29 Sep – 1 Oct**
- Silent-adhan root cause fixed (exact-alarm permission).
- Two extra themes he asked for: dark emerald/gold ("Emerald Night") and light parchment ("Mushaf").
- Also built: progress card, midnight day-rollover, Help/FAQ, privacy statement.

**26 Oct**
- Gemini visual redesign (PR #16, a motion setting). Building done in Kiro, with Antigravity as the free fallback.

**18 Nov (back after two months away)**
- The app is uploaded to Play Console but stuck in **closed testing**.
- **Hard rule: build only in the cloud (GitHub Actions); never build the APK on his PC.**
- "The Athan app plays the Quran within a second when I tap, and it is not heavy." He wants that, with free licensed audio, no ads, and a code-conflict audit.
- Give credit for the CC BY adhan files. Wipe prayer data only when the database was really restored.

**19 Nov**
- "The app should load at once, very light, like the iPhone calling app."
- **Remove the splash sequence:** show "Bismillah + Noor" for milliseconds, then load.
- **Plain, light, iPhone-like look by default.** All dark/gold colours and animations go behind ONE switch.
- Build the Qibla properly, once and for all. Reason through Zakat carefully.
- Quran, ayah and hadith text: "not even a letter should go here and there."
- Per-ayah audio like Athan (tap an ayah, it recites from that ayah).
- Approved:
  - remove every donation ask (keep feedback)
  - delete 2 old workflows
  - add a test-only cloud check
  - schedule adhan 14 days ahead, with a daily background refresh
- "Fix all":
  - duplicate adhan audio
  - signing and the 16 KB check
  - battery permission
  - ACJU prayer times
  - Zakat choices for a scholar
  - per-ayah audio
- Merged to main for a phone-testable APK.

**13 Dec (today)**
- "Ask Freebuff to completely recreate our Noor app."
  - "Design simple is fine, but I need the perfect running app."
  - "So many bugs were there. Tell all the bugs, all the challenges."
  - "In Quran, the Adhan app, Muslim Pro, everything is there", meaning match their reliability and features.

---

## PART 2 — WHAT WAS UNDERSTOOD AND BUILT (main, v1.1.2+4, 19 Nov 2026)

### The product in one paragraph
Noor is a free, offline, privacy-first Islamic prayer companion for Sri Lankan Muslims, in English and Tamil (Sinhala to follow). It has:
- prayer times tuned to the ACJU timetable, with adhan alarms
- the full Quran with recitation
- duas/azkar from Hisn al-Muslim
- tasbih, Qibla, Zakat, a Hijri calendar with Sri Lankan holidays, and a prayer checklist

There is no account, no tracking, and no ads. It is **not yet released**: it sits in Play closed testing.

### Tech facts
- Flutter/Dart, Android only. State: flutter_bloc/Cubit.
- Database: sqflite_sqlcipher (encrypted), with the passphrase kept in the Android Keystore through flutter_secure_storage. Schema v10+ with tested migrations.
- Main packages:
  - prayer maths: `adhan`
  - audio: `audioplayers` 5.x
  - alarms: `flutter_local_notifications`
  - compass: `sensors_plus`
  - background refresh: `workmanager` 0.10.10
- Package id: **`com.noorapp.noorprayer`**. Never change it, or Play will treat the app as a different one.
- Size: 335 Dart files, 117 test files, **617 tests passing**, analyzer 0 errors (~248 old deprecation notes).
- Bundled audio:
  - Quran ~25 MB (Juz Amma + Al-Mulk, Al-Kahf, Ya-Sin, Ar-Rahman)
  - adhan ~20 MB in `android/app/src/main/res/raw`
  - fonts 5.9 MB
- CI (`.github/workflows/`):
  - `noor.yml`: APK + AAB on push to main, release-signed from 4 secrets, with a 16 KB / zipalign / certificate / permissions report
  - `ci-test.yml`: analyze + test on feature/** and fix/** (now also rebuild/**)
  - `build-arm64.yml`: manual dispatch; small APK published to branch `apk-releases`, file `dist/noor-arm64.apk`
  - `web-preview.yml`: GitHub Pages, visuals only
  - `ayah-alignment.yml`: one-time tool
- Web preview (visuals only): https://ajmalkhan6233-eng.github.io/noor_app/
- Privacy policy (public): https://sites.google.com/view/noor-privacy-policy123/home

### Features as built
| Feature | Built | Notes |
|---|---|---|
| Launch | Static "Bismillah + Noor", 450 ms + 120 ms fade | Old 4.45 s animated sequence deleted |
| Onboarding | Language, location (GPS or district), notifications | Asks for permission once |
| Home | Next-prayer countdown, today's times, Gregorian + Hijri date, ayah of the day, quick toggles | Iqama-gap state |
| Prayer times | Method default **"Sri Lanka (ACJU timetable match)"** (Fajr 19.8°, Isha 18.4°, Shafi Asr, Dhuhr/Asr/Maghrib +2 min); other methods selectable; per-prayer offsets; iqamath offsets; 25 districts + GPS; monthly timetable | ~96% within 1 min of ACJU over 13 zones |
| Adhan | 5 reciters (per-reciter notification channels), preview plays from res/raw through `AdhanPreviewChannel.kt`, per-prayer on/off, exact alarms, 14-day horizon + daily WorkManager refresh, boot restore | CC BY credits in About |
| Silent Mode | Phone goes silent for each prayer window, then restores; DND-gated; boot-safe | `SilentModeReceiver.kt` |
| Quran | Tanzil Uthmani 1.0.2 text (SHA-256 checked), Saheeh Intl English, surah list, per-surah reader and full-Quran page-turn reader, exact-position bookmarks, last read, search, ayah of the day | Full-book pagination cached to disk |
| Quran audio | Moeed Alharthi (CC BY 4.0), bundled for Juz Amma + 4 surahs; optional download (archive.org, HTTPS + SHA-256) for others; prepared on screen open (instant play) | The only network use in the app |
| Tap-ayah recite | Works in 15 surahs: 67, 81, 93, 97, 98, 101, 103, 105, 106, 108, 110–114 | Timings in `assets/quran/ayah_timings.json`; 26 surahs held for a listening check; surah reader only |
| Duas/Azkar | 150 items (34 morning/evening + 116 Hisn al-Muslim), categories, search, bookmarks, hadith references | Verified byte-for-byte against upstream sources |
| Tasbih | Tap counter, haptics, milestone pulse at 33/66/100, dhikr choice, saved count | |
| Qibla | Great-circle bearing (Colombo 294.79°, Kandy 294.16°, Jaffna 291.83°), real magnetic declination from Android `GeomagneticField` (MainActivity channel), unit-vector heading filter, calibration hint | Re-enabled in More; **old screen had a rendering glitch** (Part 3) |
| Zakat | Nisab 87.48 g gold / 612.36 g silver, the person chooses the nisab basis, amounts parsed with commas/Rs, rules note (hawl, debts due now, scholars differ, ACJU contact), missing-price heads-up | Fiqh choices still need a scholar |
| Calendar | Hijri with a user offset, Sri Lanka 2026 holidays (partial), user reminders with notifications | |
| Prayer tracker | Daily 5-prayer checklist + fasting days, progress card ("prayers kept this week") | 2-day edit window vs 14 shown |
| Settings/More | Language, theme, "Rich visuals" switch (default off = Simple look), notification/exact-alarm/battery buttons, backup/restore (encrypted file), About + credits + licences, privacy, Help/FAQ, send feedback (email/WhatsApp) | Donation ask removed |
| Looks | Simple (iOS-like light/dark) by default; Rich = Nebula/Dawn/Mushaf/Emerald Night with particles/glass | |

### Data already verified — **reuse as-is, never retype**
- `assets/quran/tanzil-uthmani.txt` + `tanzil-quran-data.xml`: Tanzil text; the SHA-256 constant must still match.
- `assets/quran_translations/en-sahih.txt`: Saheeh International via Tanzil (non-commercial licence, fine because Noor is free).
- `assets/quran/ayah_timings.json`: only the 15 reviewed surahs. The full result for all 41 is in `tools/ayah_align/full_result_2026-11-19.json` (held; do not ship).
- `assets/azkar/*.json` and their READMEs (sources and licences).
- `assets/quran/audio/*`: Quran recitation (CC BY 4.0, credit shown).
- `android/app/src/main/res/raw/adhan_*` + `res/raw/keep.xml`: adhan sounds (credits in `lib/core/constants/audio_credits.dart`).
- `AppStrings.splashGreeting`: the Bismillah string, checked against Tanzil 1:1.

### Play Console state
- Developer account made and fee paid; the app is uploaded.
- **Closed testing not passed** (needs 12 testers opted in for 14 continuous days).
- Still to answer: exact-alarm declaration, Data safety form, content rating, store listing assets.
- A free app can never be made paid later, which is fine: Noor stays free.

---

## PART 3 — EVERY BUG AND CHALLENGE

### 3A. App bugs already fixed — your rebuild must NOT bring these back
| # | Bug | Root cause | Rule for the rebuild |
|---|---|---|---|
| 1 | Quran/Azkar stuck on a loading spinner | CRLF line endings in asset checkout broke parsing | Keep `.gitattributes`; parse defensively; show an error state, never an endless spinner |
| 2 | Ayah of the Day empty | Data not ready when read | Load through the repository, with a real empty/error state |
| 3 | Crash: Overlay inserted during build (particle burst) | Effect called during build | No particle effects at all |
| 4 | Qibla erratic | Naive angle averaging (359° + 1° gave 180°) | Average headings as unit vectors (`angle_math.dart`, `heading_filter.dart`) |
| 5 | Qibla stuck loading | Waited for GPS forever | GPS with timeout, then district fallback |
| 6 | Qibla crash on some devices | Sensor stream errors unhandled | Catch stream errors, show "compass not available" |
| 7 | Qibla about 6° wrong in Sri Lanka | Fake "declination" (bearing to the magnetic pole) | Use the `declination_source.dart` channel (WMM via GeomagneticField) |
| 8 | Qibla needle flicker/blank frames on ~70% of frames | Never proven: heavy CustomPainter + blur + rebuilds at raw sensor rate; Impeller off and a static-image needle did NOT help | **Rebuild simply:** plain widgets, `Transform.rotate` of a simple arrow, UI updates throttled (~15/s), no blur, no CustomPainter |
| 9 | Prayers already ticked on a fresh install | OEM (MIUI) backup / Android 12+ phone-to-phone transfer restored the old database | Keep `allowBackup=false` + `data_extraction_rules.xml` + `restored_data_guard.dart` (wipes only on a true fresh install) |
| 10 | App dead after restore (database unreadable) | Database restored without its Keystore key | Keep `unreadable_database_recovery.dart` (rename the file, never delete) |
| 11 | Onboarding showed again on every reload | Completion flag not respected | Persist and test the onboarding flag |
| 12 | **Adhan silent** | Inexact alarms when exact-alarm permission is missing | Explain and request exact-alarm permission; test that scheduling uses exact mode |
| 13 | Adhan stopped after 7 days without opening the app | No background reschedule | Keep the 14-day horizon + daily WorkManager refresh |
| 14 | Adhan could be silent in release builds | Resource shrinking stripped raw sounds named only from Dart | Keep `res/raw/keep.xml` |
| 15 | Alarms re-scheduled for a prayer just switched off | Two scheduling runs overlapped | Keep the queued `_horizon` chain in PrayerCubit |
| 16 | Phone left silent for good | Silent Mode saved the wrong "previous" mode; a reboot lost the restore | Keep `SilentModeReceiver.kt` as fixed |
| 17 | Yesterday's prayer times after midnight | Date set once, never refreshed | Keep `refreshIfDayChanged` + `DayRolloverWatcher` behaviour; read "today" live |
| 18 | Crash on unknown saved theme | `values.byName` threw | Always fall back to defaults on unknown stored values |
| 19 | Crash on double-tap tick | Plain insert on a primary key | `ConflictAlgorithm.ignore` |
| 20 | Full-Quran reader froze/jittered | Re-paginating 604 pages on the UI thread | Paginate once, cache to disk (`full_quran_pagination_cache.dart`) |
| 21 | Quran search results vanished while typing | Debounce/state bug | Test search state |
| 22 | Quran audio took 0.5–2 s to start | Source not prepared before tap | `prepare()` on screen open; tap = `resume()` |
| 23 | Azkar search result tap did nothing | ParallaxItem swallowed the tap | No parallax wrappers |
| 24 | Azkar speaker (text-to-speech) crashed | TTS plugin | No TTS |
| 25 | Zakat "150,000" counted as 0 | `double.tryParse` fails on commas | Keep `zakat_amount_parser.dart` |
| 26 | Prayer times off vs Sri Lanka | Default was MWL (Fajr 6–9 min late, Isha 4–6 min early vs ACJU) | Keep `sri_lanka_acju_method.dart` as the default |
| 27 | App slow to open | 4.45 s animated splash + forever-running particle background + 1 s rebuilds | No splash timer; no endless animations; minute-level ticks |
| 28 | White flash at launch; Android 12 icon zoom | Native splash config | Keep the native splash colour/zoom settings |
| 29 | Notification permission asked 7 times | Asked inside every schedule call | Ask once, from onboarding or Settings only |
| 30 | Adhan audio stored twice (+20 MB) | Same files in assets and res/raw | res/raw only |
| 31 | Old GitHub workflow overwrote the database code with a hard-coded password | Legacy self-writing workflow | Deleted; never add workflows that write code |
| 32 | Donation screen against Play Payments policy | Donations allowed only for registered charities | No donation asks anywhere |
| 33 | Battery-optimisation permission is restricted by Play | `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` | Button opens the system battery list (no permission) |
| 34 | Legacy emerald colours kept coming back | Hard-coded colours outside tokens | One theme file; no colour literals in widgets |
| 35 | CI signing broken (invalid base64 secret) | Secret copied with BEGIN/END lines | Fixed: "Release signing configured from secrets". Never touch secrets |

### 3B. Still open, or not yet proven on a phone
1. **Nothing from 19 Nov has been tested on a real phone yet** (adhan, Qibla, silent mode, Simple look, tap-ayah). Treat every native behaviour as UNVERIFIED.
2. Tap-ayah: 26 surahs held (18, 36, 55, 78–80, 82–92, 94–96, 99, 100, 102, 104, 107, 109); the full-Quran reader is not wired. Needs Ajmal's listening check first.
3. Arabic search: typing a plain alef "الرحمن" finds nothing (Uthmani uses alef wasla/dagger alef). Fix by normalising **search input and a search-only column**, never the displayed text.
4. Quran search should also match the English translation.
5. ~70 hard-coded English strings bypass translations; Tamil/Sinhala are missing for new strings; prayer names in the tracker are English.
6. Text scale multiplied by 1.15 (200% OS scale becomes 230%).
7. Small tap targets (20–24 dp chevrons, Hijri +/-).
8. Streak/history queries run once per day in a loop (slow with long history).
9. Long lists built eagerly (114 surahs, azkar categories).
10. `onComplete.listen` subscriptions never cancelled; cubits emit after `close`.
11. `prayer_repository.dart` imports `package:adhan/src/internal/solar_time.dart` (breaks on an adhan upgrade).
12. Progress shows 14 days but only 2 can be edited.
13. Sri Lanka holiday dataset is partial (2026 only, from the official schedule).
14. Zakat fiqh choices (pooling gold/silver/cash, which debts) need a scholar; ACJU +94 117 490 490.
15. An exact ACJU match would need ACJU's written permission to embed their tables.
16. Decision pending: reading screens are Arabic-only by an earlier decision, but a translation toggle was also asked for.
17. Sinhala UI coverage incomplete (v1 = English + Tamil).
18. 17–29 Dart files are over the 150-line rule.
19. Play: closed test (12 testers / 14 days), exact-alarm declaration, Data safety, content rating, store assets.

### 3C. Challenges in how the work went (avoid repeating them)
- **"Done" without proof:** many times a tool said a feature was implemented while the phone showed no change (stale APK, unmerged branch, or never built). Fix: version + build stamp on every build; Ajmal checks on the phone.
- **Branch drift:** work left on side branches while he thought it was on main. Always check `origin/main`'s latest commit before saying anything is live.
- **Made-up code:** Gemini, ChatGPT and uploaded documents invented file paths, APIs, settings systems and even licences. Code was written against files that do not exist. Fix: open the real file first; confirm every import and method exists.
- **Gemini made a blank new Flutter project** instead of opening the real folder.
- **Too much design, too little reliability:** months went into particles, glass, orbs and splash animations. Ajmal now regrets it: "speed and simplicity first."
- **Scope creep:** one small fix turned into whole-app rewrites and burned his weekly AI usage. One job at a time.
- **Environment limits:**
  - hot reload unusable
  - the web preview cannot open the encrypted database (visual only)
  - Windows 260-character path limit in worktrees
  - the shop PC is old: do not build there
- **Play Console:** a free app cannot become paid (the old free-then-paid plan is void); donations are allowed only for charities; the battery permission is restricted; testers are needed for 14 days.

### 3D. Content and licence challenges
- No famous reciter (Sudais etc.) has an open licence; everyayah.com is non-commercial; Freesound adhan recordings are field recordings without the reciter's consent.
- Current audio:
  - Quran: Moeed Alharthi, CC BY 4.0 (declared by an app account; chain partly UNVERIFIED)
  - Doha adhan: Public Domain Mark from an anonymous uploader (UNVERIFIED chain)
  - Hamtramck adhan: consent heads-up
- There is no free per-ayah audio set with a clear licence. So per-ayah was made by aligning the CC BY surah files to the Tanzil text (wav2vec2 Arabic Apache-2.0 + torchaudio forced_align) and checking that each ayah starts in a pause.
- Azkar: the 74 → 150 count confusion was settled; every new dua needs a Hisn al-Muslim source fetch and a diff.
- The Tanzil file is version 1.0.2, verified through two mirrors (tanzil.net was unreachable from the cloud). Diffing two mirrors once caught a wrong shadda in the Bismillah of surahs 95 and 97. That is exactly why religious text is never typed by AI.

---

## PART 4 — RULES YOU MAY NEVER BREAK
1. **Religious text:** never type, generate, paraphrase or "fix" Quran, Arabic dua, hadith, or Tamil/Sinhala religious wording. Quran comes only from the existing Tanzil files; azkar only from the existing Hisn al-Muslim JSON. If something is missing, leave it out and list it in the log.
2. **Free forever:** no ads, analytics, trackers, crash reporters, IAP, billing, donation asks or paywalls.
3. **Offline:** zero network calls, except the one optional, user-started Quran audio download (`surah_audio_download_service.dart`, archive.org, HTTPS + SHA-256). INTERNET is declared only for that.
4. **Audio:** every file needs a documented licence and a visible credit if it is CC BY. Never add audio without a licence.
5. **Secrets/keys:** never open, read, copy, print or commit anything in these PC folders:
   - `Documents\noor new key 14092026`
   - `Documents\noor_app_keys`
   - `Documents\GitHub\noor-keystore`
   - any `*.jks`, `key.properties` or `.env`

   Signing happens only in GitHub Actions from secrets.
6. **Builds:** never run `flutter build` on the PC. Push to `rebuild/v2`; the cloud runs the tests; the APK comes from the "Build arm64-only APK" workflow (manual dispatch on `rebuild/v2`).
7. **Branch:** commit only to `rebuild/v2`. Never push to or merge into `main`. Never force-push. Never delete branches or files outside the job.
8. **Same app identity:** package id `com.noorapp.noorprayer`. Bump the version to **2.0.0+10** in `pubspec.yaml` and `lib/core/constants/app_info.dart` (a test keeps them equal).
9. **User data:** keep the same encrypted database file and passphrase service. Any schema change = a new migration step with a test. Never drop a user table.
10. **Proof:** analyze + tests must pass in the cloud before a job is ticked. Anything that needs a real phone is marked UNVERIFIED, never "done".
11. Never run `dart format lib` (it reformats about 200 files).
12. Every interactive widget has `Semantics` (label, value, hint). Tap targets are at least 48 dp. Dart files stay at or under 150 lines (split them).
13. Widgets never call the database or maths directly: widget → Cubit → repository.

---

## PART 5 — REBUILD DIRECTION

### Goal
A **simple, fast, rock-solid** Noor that works as reliably as Athan Pro and Muslim Pro for the things that matter:
- correct prayer times
- an adhan that always sounds
- a Quran that opens and recites instantly
- duas, tasbih, Qibla and Zakat that just work

The design is plain Material 3, following the system light/dark mode. No animations, particles, glass or parallax.

### Approach: recreate the app, keep the verified engine
A full rewrite from zero would throw away 617 tests and months of verified data and fixes. So:
- **Recreate every screen, the navigation, the theme and the app start from scratch, simply.**
- **Keep the engine:** the data files, repositories, pure logic, native Kotlin and their tests. Each was fixed for a real bug in Part 3A.
- Cubits: keep a cubit if its tests pass and it fits the new screen; otherwise rewrite it with tests.

### KEEP (move only if needed; do not rewrite the logic)
- `android/` (manifest, `MainActivity.kt`, `SilentModeReceiver.kt`, `AdhanPreviewChannel.kt`, `res/raw/*`, `res/xml/data_extraction_rules.xml`, Gradle signing setup)
- `assets/` (quran, quran_translations, azkar, audio, fonts Amiri + NotoSansTamil + NotoSansSinhala)
- `lib/core/database/*`, `lib/core/security/*`, `lib/core/backup/*`, `lib/core/haptics/*`, `lib/core/location/*`, `lib/core/permissions/*`
- `lib/core/sensors/{compass_math,compass_reading,compass_service,declination_source}.dart`
- `lib/core/utils/{angle_math,arabic_text,hijri_date,islamic_occasion,sri_lanka_holiday,semantics_helpers}.dart`
- `lib/core/constants/{app_info,app_strings,audio_credits,build_info}.dart`
- `lib/features/*/data/**` (all repositories and models)
- Pure logic:
  - `prayer_countdown_phase.dart`, `prayer_tick_guard.dart`
  - `heading_filter.dart`, `qibla_calculator.dart`
  - `surah_paginator.dart`, `full_quran_paginator.dart`
  - `zakat_*`
  - `background_adhan_refresh.dart`
  - `notification_*`
- `l10n/` ARB files (add keys; never delete translated ones)
- `tools/ayah_align/`, `.github/workflows/*`, `docs/`, `test/` for everything kept

### REWRITE (new, simple)
- `lib/main.dart`, `lib/app.dart`: safe start. Wrap the database open in try/catch and show a clear error screen; never hang on the splash. No Flutter splash timer: the native launch screen shows "Bismillah · Noor", then the first frame is onboarding or Home.
- Theme: ONE file, Material 3, `ColorScheme.fromSeed` (a calm green), light + dark following the system. System font for UI; Amiri for Arabic only; Noto Tamil/Sinhala for those scripts.
- Navigation: bottom bar with 5 tabs: **Home · Quran · Duas · Tasbih · More**. More holds Qibla, Zakat, Calendar, Prayer tracker and Settings.
- Every screen in `lib/features/*/presentation/` and `lib/core/presentation/`.

### DROP (do not port)
- Particles, glass/blur, glow titles, parallax, kinetic numbers, draggable widgets, orb icons, cosmic background, sky gradients, splash sequence, "Rich visuals" switch and the four rich themes.
  - They stay in git history and the old `main`. Ajmal said "design simple is fine."
- Hajj/Umrah, streak tracker, donations, text-to-speech, Cormorant and Inter fonts (saves size).

### Screens: what each must do (parity with Athan Pro / Muslim Pro)
1. **Onboarding (first run only):**
   - language (English / தமிழ் / සිංහල)
   - location: "Use GPS" or pick a district from 25
   - notifications + exact alarm + battery (explain each in one line, ask once)
   - done
2. **Home:**
   - next prayer name + time + live countdown (updates each minute, each second only in the last 60 s)
   - today's 6 times (Fajr, Sunrise, Dhuhr, Asr, Maghrib, Isha) with iqamah times and an adhan on/off bell per prayer
   - Gregorian + Hijri date, refreshed after midnight
   - ayah of the day (from Tanzil data)
3. **Prayer settings:**
   - method (default ACJU match), Asr madhab, per-prayer minute offsets, iqamath offsets
   - adhan reciter (preview), Silent Mode, monthly timetable
4. **Adhan/notifications (engine kept):**
   - must fire on time with sound, even if the app was not opened for days and after a reboot
   - show a heads-up in Settings if exact alarms or notifications are off
5. **Quran:**
   - surah list (lazy list), search (Arabic normalised + English)
   - reader with large Arabic text, an optional English line, bookmark on long-press, last-read resume
   - play/pause bar prepared on open
   - tap-ayah recite for the 15 timed surahs (others play the whole surah)
   - full-Quran page reader from the disk cache
   - "download audio" for surahs not bundled
6. **Duas:** categories, search, bookmarks, Arabic + English + reference. No audio.
7. **Tasbih:** big tap area, count, target, haptic tick, milestone pulse at 33/66/100, dhikr choice, reset with confirm, saved.
8. **Qibla:**
   - bearing in degrees + a simple arrow rotated with `Transform.rotate` (throttled ~15/s, unit-vector filtered)
   - "turn left/right X°" text and a green check when within ±5°
   - calibration hint when accuracy is low; graceful "compass not available"
   - uses the declination channel
9. **Zakat:** inputs with comma-safe parsing, nisab basis choice, result, rules note, missing-price heads-up.
10. **Calendar:** Hijri month view with offset, Sri Lanka holidays, add reminder (real notification).
11. **Prayer tracker:** today's 5 ticks (cannot tick before the prayer starts), fasting tick, simple 7-day view.
12. **Settings/More/About:**
    - language, theme (system/light/dark)
    - notification, exact-alarm and battery buttons; backup/restore
    - About: version + build stamp, CC BY credits, open-source licences (the SIL OFL font licence must ship)
    - privacy text, Help/FAQ
    - send feedback (email via `developer_contact.dart`)

### Quality bar (definition of done for the whole rebuild)
- Cloud: `flutter analyze` 0 errors/warnings; all tests pass. There are new widget tests for every screen: renders in light + dark, at 100% + 200% text, no overflow.
- Cold start: first frame without any timer. Quran audio: prepared on open. No ticker running on Home after it settles (test it).
- Zero hard-coded user-facing English: everything goes through ARB. Missing Tamil/Sinhala falls back to English and is listed for a human translator (never machine-translate religious words).
- Version 2.0.0+10; app label "Noor".
- An APK built by the "Build arm64-only APK" workflow on `rebuild/v2`.
- `REBUILD_LOG.md` lists every job, its proof (CI run link), and what is UNVERIFIED.
- **Stop there.** No merge to main and no Play upload until Ajmal has tested on Android and said yes.

### Ajmal's phone test (write this at the end of the log, short)
- [ ] App opens at once (no animation)
- [ ] Adhan sounds at the next prayer (screen off, app closed)
- [ ] Silent Mode turns on and back off
- [ ] Times match the ACJU calendar for his district
- [ ] Quran surah plays within about 1 s; tap an ayah in An-Nas / Al-Mulk recites from it
- [ ] Qibla arrow steady and pointing right (check against a known mosque direction)
- [ ] Tasbih vibrates at 33
- [ ] Tamil language works
