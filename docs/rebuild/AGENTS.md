# AGENTS.md — Noor rebuild (Freebuff reads this first)

You are rebuilding **Noor (نور)**, a free, offline Islamic prayer app (Flutter, Android) for Ajmal Khan, Sri Lanka.

## Start here
1. `git fetch origin`, then `git checkout rebuild/v2`, then `git pull`.
   - If tracked files have local changes, first run `git stash push -m before-rebuild` (no `-u`).
2. Read `docs/rebuild/NOOR_REBUILD_MASTER.md`: the full history, every bug, the rules, and the rebuild direction.
3. Open `docs/rebuild/00_JOB_LIST.md` and do ONLY the job on its `# NEXT JOB:` line. Strings and translations are finished, so do not work on them. When that job is green, tick it, set `# NEXT JOB:` to the next unticked job, push, and carry on. If the file's first line says PAUSE, stop.
4. Log each job in `docs/rebuild/REBUILD_LOG.md`. Tick it in the job list and push after EVERY job. A new session always resumes at the first unticked job (read the RESUME NOTE).

## Never
- Push to or merge into `main`, force-push, or delete branches.
- Run `flutter build` on this PC (it is old). Cloud CI does the tests; the APK comes from the "Build arm64-only APK" workflow on `rebuild/v2`.
- Open, read or commit keys or secrets:
  - `Documents\noor new key 14092026`
  - `Documents\noor_app_keys`
  - `Documents\GitHub\noor-keystore`
  - `*.jks`, `key.properties`, `.env`
- Type or generate Quran, dua, hadith, or Tamil/Sinhala religious text. Use only the existing Tanzil and Hisn al-Muslim files.
- Add ads, analytics, trackers, billing, donation asks, or any network call (the only exception is the existing optional Quran audio download).
- Change the package id `com.noorapp.noorprayer`, or drop user database tables.
- Run `dart format lib`.

## Always
- Simple Material 3 design, following the system light/dark mode, with no animations.
- Widget → Cubit → repository. Semantics on every interactive widget. Files ≤ 150 lines.
- Tick a job only when the cloud test run is green. Mark phone-only things UNVERIFIED.
- If blocked, log it and continue with the next job. Do not ask Ajmal questions.

## Reporting to Ajmal (if he asks you)
He reads on a phone and is not a developer. Reply in 3–5 short lines:
- what is done and what is next
- no code, no jargon, no commit hashes
- say "heads-up", never "problems"
