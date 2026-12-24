# ClassConnect — Implementation Plan

## 1. Goal

**ClassConnect** is a Flutter teacher-parent communication hub for schools that replaces scattered WhatsApp groups with one organised, searchable, offline-first mobile application. Teachers can post homework, school notices, attendance records, and student progress remarks, while parents can view updates, reply, request meetings, and read content automatically translated into their preferred language.

---

## 2. Planned Screens

1. **Welcome & Role Selection Screen (`welcome_screen.dart`)** — Introduces ClassConnect and lets demonstration users choose between Teacher and Parent roles.
2. **Teacher Dashboard (`teacher_dashboard_screen.dart`)** — Shows class overview, quick-post actions, recent homework/notices, pending meeting requests, and unread parent messages.
3. **Parent Dashboard (`parent_dashboard_screen.dart`)** — Shows child's daily summary, latest translated notices/homework, attendance status, and upcoming meetings.
4. **Homework & Assignment Screen (`homework_screen.dart`)** — Lists and filters assignments by class/subject with due dates, completion status, and teacher creation form.
5. **School Notices Screen (`notices_screen.dart`)** — Displays school-wide and class-specific announcements with category tags, pinned items, and teacher posting controls.
6. **Attendance Screen (`attendance_screen.dart`)** — Lets teachers mark daily attendance per student and lets parents view their child's attendance calendar and summary.
7. **Student Progress & Remarks Screen (`progress_remarks_screen.dart`)** — Displays subject-wise progress, teacher remarks, and allows teachers to add new remarks.
8. **Teacher-Parent Messaging Screen (`messaging_screen.dart`)** — Provides structured, thread-based teacher-parent conversations with inline translation support.
9. **Language Preference & Translation Screen (`language_settings_screen.dart`)** — Lets users select their preferred reading language and preview/configure translation behavior.
10. **Meeting Request Screen (`meeting_requests_screen.dart`)** — Enables parents to request parent-teacher meetings and teachers to approve, reschedule, or decline requests.
11. **Searchable Communication History (`search_history_screen.dart`)** — Full-text search across homework, notices, progress remarks, messages, and meeting requests.
12. **Profile & Settings Screen (`profile_settings_screen.dart`)** — Displays user/role profile, theme mode toggle (Light/Dark/System), language shortcut, and demo data reset.

---

## 3. Bottom Navigation

Both roles use a 5-tab Material 3 `NavigationBar`:

### Teacher Navigation
- **Home** (`teacher_dashboard_screen.dart`)
- **Updates** (`updates_hub_screen.dart` — tabs for Homework, Notices, and Progress Remarks)
- **Attendance** (`attendance_screen.dart`)
- **Messages** (`messaging_screen.dart` — with link to Meeting Requests)
- **Profile** (`profile_settings_screen.dart` — with Language & Search shortcuts)

### Parent Navigation
- **Home** (`parent_dashboard_screen.dart`)
- **Updates** (`updates_hub_screen.dart` — tabs for Homework, Notices, and Progress Remarks)
- **Attendance** (`attendance_screen.dart`)
- **Messages** (`messaging_screen.dart` — with link to Meeting Requests)
- **Profile** (`profile_settings_screen.dart` — with Language & Search shortcuts)

---

## 4. Data Models & Offline-First Persistence

### Core Data Models (`lib/models/`)
- `Teacher` (`id`, `name`, `email`, `subjectSpecialty`, `assignedClassIds`)
- `Parent` (`id`, `name`, `email`, `phone`, `preferredLanguageCode`, `studentIds`)
- `Student` (`id`, `name`, `rollNumber`, `classId`, `parentId`, `avatarInitials`)
- `SchoolClass` (`id`, `name`, `grade`, `section`, `teacherId`)
- `Homework` (`id`, `classId`, `subject`, `title`, `description`, `dueDate`, `createdAt`, `teacherId`, `isCompleted`)
- `Notice` (`id`, `classId`, `title`, `body`, `category`, `isPinned`, `createdAt`, `authorId`)
- `AttendanceRecord` (`id`, `studentId`, `classId`, `date`, `status` [`present`, `absent`, `late`, `excused`], `note`)
- `ProgressRemark` (`id`, `studentId`, `classId`, `subject`, `scoreOrGrade`, `remark`, `createdAt`, `teacherId`)
- `Message` (`id`, `threadId`, `senderId`, `senderRole`, `recipientId`, `body`, `createdAt`, `isRead`)
- `MeetingRequest` (`id`, `parentId`, `teacherId`, `studentId`, `requestedDateTime`, `topic`, `status` [`pending`, `approved`, `declined`, `rescheduled`], `notes`)
- `LanguagePreference` (`code`, `displayName`, `nativeName`, `isDefault`)

### Offline-First Local Persistence
- **Local Storage:** JSON-serialized state persisted via `shared_preferences` (works reliably across Android and Chrome Web without native SQLite setup issues) behind an abstract `LocalStorageService` interface.
- **Seed Data:** First launch populates realistic, **fictional** demonstration records (e.g., Grade 5A, fictional teacher Ms. Elena Vance, fictional parents and students) and persists them locally.
- **Restart & Offline Continuity:** All user edits (new homework, attendance marks, remarks, messages, meeting requests, language choice, theme choice) are saved immediately to local storage and restored on restart.
- **Translation Service Architecture:**
  - Abstract `TranslationService` interface (`translate(text, targetLanguageCode)`).
  - Default `DemoTranslationService` implementation with built-in offline phrase/word dictionary & clearly badged `[Demo Translation • <Lang>]` output when no external provider is configured.
  - Zero hardcoded API keys; external provider configuration is optional via environment/runtime settings.

---

## 5. Material 3 Theme (Light & Dark Modes)

- `useMaterial3: true` with `ColorScheme.fromSeed(seedColor: Color(0xFF1E5AA8))` (calm academic indigo-blue) and secondary warm amber accent (`Color(0xFFE07A2F)`).
- Separate `ThemeData` definitions for `lightTheme` and `darkTheme` in `lib/theme/app_theme.dart`.
- Consistent typography, rounded card surfaces (`BorderRadius.circular(16)`), accessible contrast ratios, and `ThemeMode` persistence (`system`, `light`, `dark`).

---

## 6. Folder-by-Folder Structure for `Source-Code/lib/`

```text
lib/
├── main.dart
├── app.dart
├── theme/
│   └── app_theme.dart
├── models/
│   ├── attendance_record.dart
│   ├── homework.dart
│   ├── language_preference.dart
│   ├── meeting_request.dart
│   ├── message.dart
│   ├── notice.dart
│   ├── parent.dart
│   ├── progress_remark.dart
│   ├── school_class.dart
│   ├── student.dart
│   └── teacher.dart
├── services/
│   ├── local_storage_service.dart
│   ├── translation_service.dart
│   └── demo_translation_service.dart
├── data/
│   └── seed_data.dart
├── state/
│   └── app_state.dart
├── widgets/
│   ├── role_badge.dart
│   ├── empty_state_card.dart
│   ├── translated_text_block.dart
│   ├── summary_stat_card.dart
│   └── app_shell.dart
└── screens/
    ├── welcome_screen.dart
    ├── teacher_dashboard_screen.dart
    ├── parent_dashboard_screen.dart
    ├── updates_hub_screen.dart
    ├── homework_screen.dart
    ├── notices_screen.dart
    ├── attendance_screen.dart
    ├── progress_remarks_screen.dart
    ├── messaging_screen.dart
    ├── language_settings_screen.dart
    ├── meeting_requests_screen.dart
    ├── search_history_screen.dart
    └── profile_settings_screen.dart
```

---

## 7. Milestones (M1 – M6) & Screenshot Mapping

| Milestone | Deliverable | Screenshot File |
|---|---|---|
| **M1** | App structure, Material 3 light/dark theme, welcome/role selection, and 5-tab navigation shell | `assets/screenshots/01-welcome-navigation.png` |
| **M2** | Teacher and Parent dashboards with fictional seed data and role-based views | `assets/screenshots/02-dashboards.png` |
| **M3** | Homework, School Notices, and Attendance screens with local persistence | `assets/screenshots/03-homework-notices-attendance.png` |
| **M4** | Student Progress & Remarks screen with teacher creation and parent view | `assets/screenshots/04-progress-remarks.png` |
| **M5** | Teacher-Parent Messaging, Language Preference, and Demo Translation service | `assets/screenshots/05-messaging-translation.png` |
| **M6** | Meeting Requests, Searchable Communication History, Profile/Settings, and final polish | `assets/screenshots/06-meetings-search-polish.png` |

---

## 8. Verification Plan

At the end of every milestone (M1–M6):
1. Run `flutter analyze` — must report zero errors/warnings.
2. Run `flutter test` — unit & widget tests for models, state persistence, translation service, and key screens must pass.
3. Run `flutter run -d chrome --web-port=8080` and capture the milestone screenshot into `assets/screenshots/NN-short-name.png`.

---

## 9. Risks & Open Questions

1. **Missing CLI Tools on Current Machine:** `flutter`, `python`, and `adb` are currently missing from `PATH`. Flutter SDK must be installed / added to `PATH` before Step 3 (`flutter create`) and Step 4 (`flutter analyze`, `flutter test`, `flutter run -d chrome`). Python is needed if running `update_changelog.py` directly.
2. **Personal GitHub Remote:** `origin` still points to the official workshop repository (`SOCS-Elite-WR-2027/Common-Template.git`). Need the user's personal ClassConnect repository HTTPS URL (`12Swathi12/...`) before configuring `origin` and pushing.
3. **Demo Authentication vs. Production Auth:** The welcome screen uses a demonstration role selector for Teacher/Parent switching and does not implement production authentication.
4. **Demo Translation Scope:** Without an external translation API key, translations will use `DemoTranslationService` with clearly labeled demo translations for supported languages (e.g., English, Hindi, Spanish, Tamil, Kannada).
