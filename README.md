# Notice 101

A calm, scannable single-screen student notice board built with Flutter, Riverpod codegen, Freezed, Dio, GoRouter, and EasyLocalization.

---

## Features Implemented

### Core
- **Single-screen notice board** (`/` via `go_router`, no separate detail screen).
- **In-place expansion**: Tapping any notice expands/collapses its full body text in place with `AnimatedSize`.
- **Optimistic mark-as-read & Mark all read**:
  - Opening an unread notice marks it read immediately and updates the unread count badge at once.
  - Double-tap protection (`savingIds` and `isMarkingAllRead` guards) prevents duplicate concurrent save requests.
  - On simulated save failure, read state rolls back kindly and displays a floating snackbar (`"Couldn't mark as read"` / `"Couldn't mark all as read"`) with a **RETRY** action and zero raw exception text.
- **Persistent read state**: Read/unread flags are stored both in memory inside `MockNoticeAdapter` and in `SharedPreferences` (`NoticeLocalStorage`) so read state survives app restarts.
- **All required UI states**:
  - **Loading**: Animated skeleton placeholders shown during the 5-second `GET /notices` mock delay.
  - **Empty**: `"No notices yet"` for an empty feed, and `"You're all caught up"` when the `Unread` filter has zero unread items.
  - **Error**: `"Couldn't load notices"` with a **Retry** action.
  - **Pull-to-refresh** via `RefreshIndicator`.
- **Bilingual (English & Bangla)** via `easy_localization` (`assets/translations/en.json`, `assets/translations/bn.json`) with a header language switch and zero hard-coded user-facing strings.
- **Light & Dark theme** using the `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D` palette via `ThemeExtension` (`AppNoticeTheme`).
- **Accessibility without color alone**: Unread items combine bold typography, an unread dot indicator, a `"New"` pill badge, and higher-contrast borders/icon tiles; read items fade back.

### Bonus Features
- **Category filter chips**: `Exams`, `Classes`, and `General` alongside `All` and `Unread (N)`.
- **Swipe to mark read or unread with Undo**: Swipe right-to-left on any notice card to toggle its read state with an **UNDO** snackbar.
- **Attachment chips**: Notices with an `attachment_url` render a tappable link chip when expanded.
- **Deterministic Mock & Demo Controls**: Tap the tune icon in the header to toggle **Fail next load once**, **Fail next save once**, **Simulate empty response**, or **Reset all read states**.

---

## How to Run

### Prerequisites
- Flutter SDK (`3.47.9` stable or newer, Dart `3.13.x`)

### Setup & Commands
```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Re-run code generation
dart run build_runner build --delete-conflicting-outputs

# 3. Verify static analysis & formatting
dart format --output=none --set-exit-if-changed lib test
flutter analyze

# 4. Run unit and widget tests
flutter test

# 5. Run the app (choose your connected device/emulator, e.g. android, windows, or chrome)
flutter run
```

### Verifying Assessment States in the App
1. **Loading State (5s delay)**: Launches directly into the animated skeleton list for 5 seconds while `GET /notices` resolves.
2. **Error State**: Open the header **Mock & Demo Controls** (tune icon), toggle **Fail next load once**, and tap **Reload notices now** (or pull to refresh) to see `"Couldn't load notices"` and test **Retry**.
3. **Save Failed Rollback**: Open **Mock & Demo Controls**, toggle **Fail next save once**, then tap an unread notice (or **Mark all read**) to see optimistic update roll back and the `"Couldn't mark as read"` snackbar with **RETRY**.
4. **Empty State**: Toggle **Simulate empty response** and reload for `"No notices yet"`, or tap **Mark all read** and switch to the **Unread** filter for `"You're all caught up"`.

---

## Architecture & Key Decisions

- **Feature-first Clean Architecture (`lib/features/notices/{data,domain,presentation}`)**:
  - `domain/` defines `Notice`, filter/error types, and `NoticeRepository` / `NoticeMockDebugControl` interfaces plus domain Riverpod providers.
  - `data/` implements `NoticeDto` / `NoticesResponseDto` (`freezed` + `json_serializable`), `MockNoticeAdapter` (`Dio` `HttpClientAdapter`), `NoticeLocalStorage` (`SharedPreferences`), and `NoticeRepositoryImpl`.
  - `presentation/` (`NoticesController`, `NoticesScreen`, and widgets) imports **only** `domain/`, `core/`, and `app/theme/` — never `data/`. Concrete implementations are wired via `ProviderScope` overrides in `lib/main.dart`.
- **Riverpod 3 Auto-Retry Disabled on `NoticesController`**:
  - Riverpod 3 enables automatic exponential-backoff retries by default on async providers. We set `retry: noNoticeAutoRetry` on `@Riverpod` so failed loads remain in the Error state and display the `"Couldn't load notices"` screen until the user taps **Retry**.
- **Dio `HttpClientAdapter` Mock**:
  - Instead of bypassing Dio with a plain fake repository, `MockNoticeAdapter` plugs directly into `Dio.httpClientAdapter` and implements `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all` with in-memory state backed by `SharedPreferences`.
- **Map-based Local Read Overrides**:
  - Storing `Map<String, bool>` (`id -> isRead`) in `SharedPreferences` supports both marking unread notices as read and swiping initially-read notices back to unread across app restarts.
- **Swipe Without List Removal Bugs**:
  - `NoticeCard` uses `Dismissible` with `confirmDismiss` returning `false` after triggering `toggleReadBySwipe`, allowing the card to stay in place (or smoothly filter out when `Unread` is active) without widget-tree dismissal errors.

---

## Screenshots (Captured on Android Phone)

| Notices List | Notice Opened (In Place) | Save Failed (Rollback) |
| :---: | :---: | :---: |
| ![Notices List](screenshots/01_notices_list.png) | ![Notice Opened](screenshots/02_notice_opened_in_place.png) | ![Save Failed Rollback](screenshots/04_save_failed_rollback.png) |

| Empty State | All Marked Read | Error State (Light) | Error State (Bangla / Dark) |
| :---: | :---: | :---: | :---: |
| ![Empty State](screenshots/06_empty_state.png) | ![All Marked Read](screenshots/07_all_marked_read.png) | ![Error State Light](screenshots/09_error_state_light.png) | ![Error State Bangla Dark](screenshots/10_error_state_bangla_dark.png) |

| Debug: Fail Save Once | Debug: Simulate Empty | Debug: Fail Load Once |
| :---: | :---: | :---: |
| ![Debug Fail Save](screenshots/03_debug_fail_save.png) | ![Debug Simulate Empty](screenshots/05_debug_simulate_empty.png) | ![Debug Fail Load](screenshots/08_debug_fail_load.png) |

---

## What Was Cut / Deferred
- Real remote HTTP backend (mock JSON + `Dio` adapter used as specified).
- Push notifications and notice search bar (kept out to preserve the calm, single-screen wireframe focus).
- 30-second screen recording & skeleton loading capture (to be attached alongside the repository submission).

---

## What I Would Do With More Time
- Add golden tests for light/dark themes and English/Bangla typography across phone screen sizes.
- Support pagination / cursor-based loading and real ISO-8601 relative timestamps (`2 h ago`, `Yesterday`) computed against `server_time`.
- Add integration tests (`integration_test/`) driving a full device recording of loading, filtering, optimistic rollback, and restart persistence.

---

## AI Usage Log

Full prompt-by-prompt log is maintained in [AI_USAGE_LOG.md](./AI_USAGE_LOG.md).

1. **Prompt 1**: Provided the `Notice 101` assessment PDF (`Notice 101`, wireframes, states, tech stack, deliverables, and starter mock JSON) and requested a detailed analysis followed by full implementation as a Flutter developer.
2. **Prompt 2**: Checked progress on environment inspection (`are you working on it?`).
3. **Prompt 3**: Requested verification of whether Flutter and Git were installed on the Windows machine (`in my computer i dont think so that flutter and git are there, check it for me`).
4. **Prompt 4–7**: Requested running the app locally, checking mobile execution options without Android Studio, and setting up GitHub Actions to build a release APK (`first run this`, `can i run this to my phone`, `now what should i do guide me step by step`, `can i run this notice 101 in my phone without installing andriod studio in my pc?`).
5. **Prompt 8–12**: Guided GitHub repository creation, pushed to `https://github.com/pritom-040/Notice-101.git`, resolved CI SDK pinning so `app-release.apk` built cleanly, and integrated the phone screenshots into `screenshots/` and `README.md`.
