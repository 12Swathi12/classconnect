# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [ae0837c] - 2026-12-28 11:32:00 IST

- **Progression**: `f46f875` --> `fa75824` --> `ae0837c`
- **Old Commit Hash**: `f46f875`
- **New Commit Hash**: `ae0837c`
- **Timestamp (IST)**: `2026-12-28 11:32:00 IST`
- **Commit Message**: `docs(apk): add direct GitHub Releases APK download link`

### Progression Summary
Updated `apk/README.md` with the direct GitHub Releases download link (`releases/tag/latest-apk`), GitHub Actions build status link, and live GitHub Pages web preview link.

---

## [f46f875] - 2026-12-28 11:23:00 IST

- **Progression**: `c304ff0` --> `17d4143` --> `f46f875`
- **Old Commit Hash**: `c304ff0`
- **New Commit Hash**: `f46f875`
- **Timestamp (IST)**: `2026-12-28 11:23:00 IST`
- **Commit Message**: `ci: build and publish ClassConnect Android APK release`

### Progression Summary
Added `.github/workflows/build-apk.yml` to build `Source-Code/build/app/outputs/flutter-apk/app-release.apk` with Java 17 and Flutter stable on GitHub Actions.
Configured artifact upload (`classconnect-release-apk`) and automatic GitHub Releases publishing under tag `latest-apk` for a separate direct APK download link.

---

## [c304ff0] - 2026-12-26 11:20:00 IST

- **Progression**: `f22d4ec` --> `215fb79` --> `c304ff0`
- **Old Commit Hash**: `f22d4ec`
- **New Commit Hash**: `c304ff0`
- **Timestamp (IST)**: `2026-12-26 11:20:00 IST`
- **Commit Message**: `feat(dashboard): add Search and Meeting Requests quick actions on Home`

### Progression Summary
Added **Global Search** and **Meeting Requests** icon buttons in the `AppBar` and quick-action buttons on both `TeacherDashboardScreen` and `ParentDashboardScreen`.
Replaced the `Notices` stat tile on the Teacher Dashboard with live `Pending Meetings` count so new features are immediately visible from Home.

---

## [f22d4ec] - 2026-12-26 10:50:00 IST

- **Progression**: `8ba8477` --> `54e0664` --> `f22d4ec`
- **Old Commit Hash**: `8ba8477`
- **New Commit Hash**: `f22d4ec`
- **Timestamp (IST)**: `2026-12-26 10:50:00 IST`
- **Commit Message**: `feat(ui): add responsive NavigationRail, login screen, Telugu support, and logout`

### Progression Summary
Upgraded `AppTheme` to the Material 3 educational palette (Primary Blue `#1D4ED8`, Light Blue `#38BDF8`, Soft Yellow `#FACC15`, Dark Navy `#0F172A`, rounded cards & inputs).
Made `AppShell` responsive with `NavigationBar` on mobile and `NavigationRail` on web/desktop (`>= 800px`).
Added `LoginScreen` (form validation, demo sign-in), **Telugu** (`te`) to `SeedData.languages`, and a working **Logout** button in `ProfileSettingsScreen`.

---

## [8ba8477] - 2026-12-26 10:36:00 IST

- **Progression**: `e948596` --> `a826139` --> `8ba8477`
- **Old Commit Hash**: `e948596`
- **New Commit Hash**: `8ba8477`
- **Timestamp (IST)**: `2026-12-26 10:36:00 IST`
- **Commit Message**: `feat: add meeting requests, search history, and teacher remarks`

### Progression Summary
Added interactive Meeting Requests screen (`addMeetingRequest`, `updateMeetingStatus`) for parents to submit requests and teachers to approve, reschedule, or decline.
Implemented live Search History across homework, notices, remarks, messages, and meeting requests.
Added teacher remark creation in `ProgressRemarksScreen` and quick navigation shortcuts in `ProfileSettingsScreen`.

---

## [e948596] - 2026-12-26 09:58:00 IST

- **Progression**: `bc1e236` --> `ceb5c05` --> `e948596`
- **Old Commit Hash**: `bc1e236`
- **New Commit Hash**: `e948596`
- **Timestamp (IST)**: `2026-12-26 09:58:00 IST`
- **Commit Message**: `feat(ui): style ClassConnect welcome screen as centered card`

### Progression Summary
Restyled `Source-Code/lib/screens/welcome_screen.dart` as a centered rounded card on a soft blue-grey background with bold blue `ClassConnect` branding and styled Teacher/Parent demo buttons.
Preserved all existing widget labels for compatibility with `test/widget_test.dart`.

---

## [bc1e236] - 2026-12-26 09:48:00 IST

- **Progression**: `80ebfd3` --> `224851c` --> `bc1e236`
- **Old Commit Hash**: `80ebfd3`
- **New Commit Hash**: `bc1e236`
- **Timestamp (IST)**: `2026-12-26 09:48:00 IST`
- **Commit Message**: `ci: deploy ClassConnect Flutter Web to GitHub Pages`

### Progression Summary
Added `.github/workflows/deploy-web.yml` to automatically install dependencies, analyze, test, build Flutter Web (`--base-href "/classconnect/"`), and deploy `Source-Code/build/web` to GitHub Pages on push to `main`.
Configured GitHub Pages permissions and `workflow_dispatch` for manual re-runs.

---

## [80ebfd3] - 2026-12-24 12:48:00 IST

- **Progression**: `8655aa7` --> `827eaf4` --> `80ebfd3`
- **Old Commit Hash**: `8655aa7`
- **New Commit Hash**: `80ebfd3`
- **Timestamp (IST)**: `2026-12-24 12:48:00 IST`
- **Commit Message**: `feat: implement ClassConnect MVP with demo data and core screens`

### Progression Summary
Implemented the ClassConnect MVP with fictional local demo data (`SeedData`), `AppState` (`ChangeNotifier` + `AppScope`), and Material 3 light/dark themes.
Added working role selection, 5-tab navigation shell, Teacher and Parent dashboards, Updates Hub (Homework, Notices, Progress Remarks), Attendance marking/view, basic Messaging, and Profile/Settings with demo translation toggle.
Updated `test/widget_test.dart` for `ClassConnectApp`. `flutter analyze` and `flutter test` have not been run yet and will be verified in GitHub Codespaces after pushing.

---

## [8655aa7] - 2026-12-24 12:22:00 IST

- **Progression**: `e1e15db` --> `8640414` --> `8655aa7`
- **Old Commit Hash**: `e1e15db`
- **New Commit Hash**: `8655aa7`
- **Timestamp (IST)**: `2026-12-24 12:22:00 IST`
- **Commit Message**: `chore: scaffold ClassConnect Flutter structure`

### Progression Summary
Scaffolded the ClassConnect `Source-Code/lib/` folder and 36 Dart stub files matching `IMPLEMENTATION_PLAN.md` (`app.dart`, `theme/`, 11 `models/`, 3 `services/`, `data/`, `state/`, 5 `widgets/`, and 13 `screens/`).
Preserved all existing files including `Source-Code/lib/main.dart`, `Source-Code/README.md`, and `Source-Code/test/widget_test.dart`.
Local `flutter analyze` and `flutter test` were not run on Windows due to Smart App Control blocking `dart.exe` and will be verified in GitHub Codespaces after pushing.

---

## [e1e15db] - 2026-12-24 11:21:00 IST

- **Progression**: `1e0a5fd` --> `cb5e634` --> `e1e15db`
- **Old Commit Hash**: `1e0a5fd`
- **New Commit Hash**: `e1e15db`
- **Timestamp (IST)**: `2026-12-24 11:21:00 IST`
- **Commit Message**: `chore: generate Flutter project in Source-Code`

### Progression Summary
Generated the `class_connect` Flutter project (`com.example.class_connect`) inside `Source-Code/` for `android` and `web` platforms using Flutter 3.50.4 and Dart 3.14.4 in GitHub Codespaces (33 tracked files committed, 41 files generated including ignored build metadata).
Verified in Codespaces that `flutter analyze` reported `No issues found` and `flutter test` reported `All tests passed`.
Preserved `Source-Code/README.md` and excluded build artifacts and `android/local.properties`.

---

## [1e0a5fd] - 2026-12-24 10:46:00 IST

- **Progression**: `efe7833` --> `d52d920` --> `1e0a5fd`
- **Old Commit Hash**: `efe7833`
- **New Commit Hash**: `1e0a5fd`
- **Timestamp (IST)**: `2026-12-24 10:46:00 IST`
- **Commit Message**: `merge: integrate origin/main initial commit into classconnect-clean`

### Progression Summary
Merged `origin/main` (`e21e47c`, GitHub initial commit) into `classconnect-clean` using `--allow-unrelated-histories`.
Resolved the `README.md` add/add conflict by preserving the ClassConnect title/description alongside the `Common-Template` origin reference.
Maintained a clean branch history with zero `setup/keylogger/` files or commits.

---

## [efe7833] - 2026-12-24 10:39:00 IST

- **Progression**: `b8e2fd8` --> `c50d897` --> `efe7833`
- **Old Commit Hash**: `b8e2fd8`
- **New Commit Hash**: `efe7833`
- **Timestamp (IST)**: `2026-12-24 10:39:00 IST`
- **Commit Message**: `chore(codespaces): add Flutter Web devcontainer and remove keylogger docs`

### Progression Summary
Added `.devcontainer/devcontainer.json` and `.devcontainer/setup-flutter.sh` using `mcr.microsoft.com/devcontainers/base:ubuntu` to install the latest stable Flutter SDK from official Linux release metadata.
Configured Dart and Flutter PATH, Flutter Web (`--enable-web`), port `8080` forwarding, and VS Code Dart/Flutter extensions for browser-based Codespaces development.
Removed keylogger execution, build, and log-inspection instructions from `PROMPT.md`, `setup/AGENTS.md`, `setup/COMMIT_COMMAND.md`, and `SKILL.md`.

---

## [3e90c0c] - 2026-12-24 06:25:00 IST

- **Progression**: `0bc95d4` --> `3e90c0c`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `3e90c0c`
- **Timestamp (IST)**: `2026-12-24 06:25:00 IST`
- **Commit Message**: `docs: add ClassConnect implementation plan`

### Progression Summary
Added `IMPLEMENTATION_PLAN.md` at the repository root defining the ClassConnect teacher-parent communication app.
Documented all 12 planned screens, 5-tab Teacher/Parent bottom navigation, 11 data models, and offline-first local storage.
Outlined the Material 3 light/dark theme, `Source-Code/lib/` folder layout, and milestones M1 through M6 with screenshot targets.

### Keylogger Report
`setup/keylogger/Windows/logs/` contains only `.gitkeep`; no `.log` file exists for this session.
No keylogger activity was recorded for the creation and commit of `IMPLEMENTATION_PLAN.md`.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
