# NetworkNook — Implementation Plan

## 1. Goal

Build **NetworkNook**, an offline-first personal networking CRM mobile application in Flutter for professionals to track the people they meet at events, internships, and online.

- **Problem / Statement:** Professionals meet valuable contacts across events, internships, and online communities, but lose context, forget to follow up, and miss natural opportunities to connect people in their network.
- **Outcome:** A clean, offline-first personal CRM where users store conversation notes, get actionable follow-up reminders, discover warm introduction suggestions between contacts, and maintain long-term relationships effortlessly. No login is required (single-user personal tool).

**Target Flutter config**
- App name: `NetworkNook`
- Flutter project name: `network_nook`
- Package / Org ID: `com.example.network_nook` (`--org com.example`)
- Platforms: `android`, `web` (Chrome preview via `flutter run -d chrome --web-port=8080`)
- Working folder: `Source-Code/` (relative to template root `test-application/`)

---

## 2. Screens & Navigation

### Bottom Navigation Bar (Material 3 `NavigationBar`)
1. **Home** — Daily networking pulse and quick actions
2. **Contacts** — Searchable directory of saved connections
3. **Follow-ups** — Reminder queue grouped by urgency (with due/overdue badge)
4. **Intros** — Warm introduction suggestions and draft builder

*(Settings opens from the top app bar icon on Home and other primary tabs, keeping the bottom bar focused on 4 core destinations.)*

### Screens (one line each)
- **Home (`home_screen.dart`)** — Dashboard showing relationship pulse stats, overdue/due follow-ups, recent conversation notes, quick-add actions, and a featured warm introduction card.
- **Contacts (`contacts_screen.dart`)** — Searchable, filterable list of contacts by source (`Event`, `Internship`, `Online`, `Other`), favorites, and relationship health status.
- **Contact Detail (`contact_detail_screen.dart`)** — Full profile view with role/company, meeting context, tags, interests, offers/seeking, conversation notes timeline, linked follow-ups, and one-tap intro matches.
- **Contact Form (`contact_form_screen.dart`)** — Create or edit a contact with validated fields, source selector, tag/interest chips, offers/seeking inputs, and follow-up cadence.
- **Follow-ups (`follow_ups_screen.dart`)** — Actionable reminders grouped into `Overdue`, `Due Today`, `Upcoming`, and `Completed`, supporting quick complete, snooze (+3d / +7d / +30d), and add reminder.
- **Warm Intros (`intros_screen.dart`)** — Offline matching engine suggesting contact pairs with clear reasons, an editable copyable warm-intro message draft, and status tracking (`Suggested`, `Sent`, `Dismissed`).
- **Settings (`settings_screen.dart`)** — Light / Dark / System theme switcher, default follow-up cadence, JSON export/copy backup, sample data reload/clear, and app info.

---

## 3. Data Model & Offline-First Persistence

### Persistence Strategy
- **Local store:** `shared_preferences` storing versioned JSON payloads (`network_nook_v1_*`) behind `LocalStorageService`.
- **Why `shared_preferences` + JSON:** Works identically on **Android and Flutter Web (Chrome)** without native SQLite/WASM setup, is fast for personal-scale CRMs (hundreds of contacts and notes), and supports clean unit testing via `SharedPreferences.setMockInitialValues`.
- **State management:** Built-in `ChangeNotifier` (`NetworkController`) exposed via `ListenableBuilder` / `AnimatedBuilder` (or `InheritedNotifier`), keeping dependencies minimal and predictable.
- **First-launch data:** Seeded with realistic sample contacts, conversation notes, and follow-up reminders so the app is immediately useful to explore; users can clear or reload sample data from Settings.

### Core Models (`lib/models/`)
- **`Contact`**
  - `id`, `fullName`, `role`, `company`, `email`, `phone`, `handle`
  - `source`: enum (`event`, `internship`, `online`, `other`)
  - `metContext` (e.g., `"Flutter Meetup 2026"`), `metDate`
  - `tags` (`List<String>`), `interests` (`List<String>`)
  - `offers` (`List<String>`), `seeking` (`List<String>`)
  - `followUpCadenceDays` (`int`: 14, 30, 60, 90)
  - `lastContactedAt` (`DateTime?`), `isFavorite` (`bool`)
  - `createdAt`, `updatedAt`
- **`ConversationNote`**
  - `id`, `contactId`, `title`, `summary`
  - `channel`: enum (`inPerson`, `video`, `message`, `email`, `event`)
  - `occurredAt`, `createdAt`
- **`FollowUpReminder`**
  - `id`, `contactId`, `title`, `note`, `dueDate`
  - `isCompleted` (`bool`), `completedAt` (`DateTime?`), `createdAt`
- **`IntroSuggestion` & `IntroRecord`**
  - Dynamically scored pair (`contactA`, `contactB`, `score`, `reasons`, `defaultDraft`) computed by `IntroMatcherService` using:
    - Shared tags / interests (+2 per overlap)
    - Complementary `offers` ↔ `seeking` matches (+4 per match)
    - Shared meeting context or diverse source cross-pollination (+1)
  - Persisted `IntroRecord`: `pairKey` (sorted IDs), `status` (`suggested`, `sent`, `dismissed`), `customDraft`, `updatedAt`
- **`AppSettings`**
  - `themeMode` (`system`, `light`, `dark`), `defaultCadenceDays` (`int`), `hasSeeded` (`bool`)

---

## 4. Theme & `lib/` Folder Structure

### Theme (Material 3 — Light & Dark)
- `useMaterial3: true` with both `theme` (light) and `darkTheme` (dark), controllable via `ThemeMode` in Settings.
- Seed color: Deep Teal (`#0F766E`) — calm, trustworthy, relationship-focused.
- Semantic accents: Warm Amber (`#D97706`) for due-soon / warm intro highlights, Rose (`#DC2626`) for overdue follow-ups, Emerald (`#059669`) for healthy/fresh relationships.
- Component polish: rounded cards (`BorderRadius.circular(16)`), clean `InputDecoration` outlines, subtle tonal surfaces, generous touch targets, accessible contrast in both modes.

### Planned `Source-Code/lib/` Structure
```text
Source-Code/lib/
├── main.dart                         # App entry point, storage bootstrap
├── app.dart                          # MaterialApp, M3 light/dark themes, root shell
├── core/
│   ├── theme/
│   │   └── app_theme.dart            # ColorScheme, typography, M3 component themes
│   └── utils/
│       ├── date_utils.dart           # Relative time, overdue/today/upcoming helpers
│       ├── id_generator.dart         # Lightweight unique ID generator
│       └── validators.dart           # Form validation helpers
├── models/
│   ├── app_settings.dart
│   ├── contact.dart
│   ├── conversation_note.dart
│   ├── follow_up_reminder.dart
│   └── intro_suggestion.dart
├── services/
│   ├── intro_matcher_service.dart    # Scoring algorithm + draft message builder
│   ├── local_storage_service.dart    # shared_preferences JSON persistence layer
│   └── seed_data_service.dart        # Realistic sample contacts, notes & reminders
├── state/
│   └── network_controller.dart       # ChangeNotifier state + CRUD + persistence
├── widgets/
│   ├── app_shell.dart                # Scaffold + Material 3 NavigationBar
│   ├── contact_avatar.dart           # Initials avatar with deterministic color
│   ├── empty_state.dart              # Reusable empty/no-results card
│   ├── health_indicator.dart         # Fresh / Due soon / Overdue status pill
│   ├── section_header.dart           # Section title + optional action link
│   └── source_badge.dart             # Event / Internship / Online / Other chip
└── screens/
    ├── contact_detail_screen.dart
    ├── contact_form_screen.dart
    ├── contacts_screen.dart
    ├── follow_ups_screen.dart
    ├── home_screen.dart
    ├── intros_screen.dart
    └── settings_screen.dart
```

Planned tests in `Source-Code/test/`:
- `models_test.dart` — JSON round-trip serialization for all models
- `intro_matcher_service_test.dart` — scoring weights, reason generation, pair stability
- `network_controller_test.dart` — CRUD, filtering, completion/snooze, persistence reload
- `widget_test.dart` — bottom navigation smoke test and core flows

---

## 5. Milestones & Screenshots

Each milestone is a working, compiling, commit-ready increment verified with `flutter analyze` and `flutter test`, followed by one real Chrome screenshot and a two-commit checkpoint (feature commit + `docs(changelog)` commit).

| Milestone | Scope / What It Delivers | Screenshot | Verification |
| --- | --- | --- | --- |
| **M1 — Foundation, Theme & Dashboard Shell** | Dependencies (`shared_preferences`), M3 light/dark theme, models, `LocalStorageService`, `SeedDataService`, `NetworkController`, `AppShell` bottom nav, initial `HomeScreen` pulse dashboard. | `assets/screenshots/01-dashboard.png` | `flutter analyze` (0 errors), `flutter test` (model & shell smoke tests pass) |
| **M2 — Contacts Directory, Search & Filtering** | Full `ContactsScreen` with live search, source filter chips, favorites toggle, relationship health indicator, sorting (recent / name / needs follow-up), empty states. | `assets/screenshots/02-contacts.png` | `flutter analyze`, `flutter test` (search & filter tests pass) |
| **M3 — Add/Edit Contact & Detail Profile** | `ContactFormScreen` with validation (source, tags, interests, offers, seeking, cadence) and `ContactDetailScreen` with metadata, quick copy actions, and delete confirmation. | `assets/screenshots/03-contact-detail.png` | `flutter analyze`, `flutter test` (CRUD & form validation tests pass) |
| **M4 — Conversation Notes Timeline** | Add, edit, and delete timestamped conversation notes (in-person, video, message, email, event) on `ContactDetailScreen`; auto-update `lastContactedAt`; show recent conversations on `HomeScreen`. | `assets/screenshots/04-conversation-notes.png` | `flutter analyze`, `flutter test` (note CRUD & `lastContactedAt` sync tests pass) |
| **M5 — Follow-Up Reminders & Cadence** | Full `FollowUpsScreen` grouped by `Overdue`, `Due Today`, `Upcoming`, and `Completed`; add reminder, complete/reopen, snooze (+3d / +7d / +30d), nav badge count, live `HomeScreen` sync. | `assets/screenshots/05-follow-ups.png` | `flutter analyze`, `flutter test` (grouping, snooze & completion tests pass) |
| **M6 — Warm Intros, Drafts & Settings** | `IntroMatcherService`, `IntrosScreen` with match score/reasons, editable copyable intro draft, mark `Sent`/`Dismissed`, plus `SettingsScreen` (theme mode, default cadence, JSON export/copy, reset/reload sample data). | `assets/screenshots/06-warm-intros.png` | `flutter analyze`, `flutter test` (matching engine, status & settings tests pass) |

### Planned Commit Progression (Target: 20 commits)
Per `PROMPT.md`, each checkpoint produces **2 commits** (primary + `docs(changelog)`):
- Step 1 audit (skipped — repo already clean) / Step 2 plan (2) + Step 3 skeleton & first push (2) + M1–M6 (12) + Step 5 final release & report (2) = **18 commits** (or split M3 into Add/Edit Form + Detail Profile if needed to naturally reach **20 meaningful commits** without padding).

---

## 6. Verification Checklist (Every Milestone)
1. `cd Source-Code`
2. `flutter analyze` → **0 errors** (fix warnings too where practical)
3. `flutter test` → **all tests pass** (paste real output)
4. Run `flutter run -d chrome --web-port=8080`, focus & maximize Chrome, capture `assets/screenshots/NN-short-name.png`
5. List changed files and ask `"Commit these files?  Suggested: ..."` before staging/committing via `commit-progression-changelog-builder`.

---

## 7. Risks & Open Questions

1. **Missing `flutter` and `adb` on this machine (Blocker for Step 3–5):** Neither `flutter` nor `adb` was found on `PATH` or common directories during Step 1. Flutter SDK (and Android SDK/platform-tools for APK/AAB builds) must be installed and added to `PATH` before running `flutter create`, `flutter analyze`, `flutter test`, Chrome screenshots, or release builds.
2. **Python `PATH` alias:** Bare `python` hits the WindowsApps stub; invoke `C:\Users\boomi\AppData\Local\Python\bin\python.exe` (Python 3.14.7) when running `update_changelog.py`.
3. **Git remote & branch confirmation:**
   - `test-application/` currently tracks `origin` → `https://github.com/SOCS-Elite-WR-2027/Common-Template.git` on branch **`main`** (whereas `PROMPT.md` mentions `master`).
   - The `Template:` field in the prompt was left as a placeholder.
   - **Question:** Should we push NetworkNook commits to a new repository URL, or keep pushing to the current `origin` (`Common-Template.git`) on `main`?
4. **Keylogger status:** `setup/keylogger/Windows/klog_main.exe` is not yet built (needs MSVC "Desktop development with C++"). Until built and running, `CHANGELOG.md` keylogger reports will truthfully state no active log was generated for the session.
5. **No OpenCode CLI:** `opencode.json` is wired, though the `opencode` CLI binary is not installed; the commit progression workflow can still be executed cleanly using the bundled `SKILL.md` and `update_changelog.py`.
6. **Commit count honesty:** Since Step 1 had no uncommitted files and was skipped, if we hit 18 natural commits across Plan + Skeleton + M1–M6 + Final, we can naturally split M3 (`ContactFormScreen` vs `ContactDetailScreen`) or M6 (`IntrosScreen` vs `SettingsScreen`) so every commit is a real increment and reaches 20 commits without padding.
