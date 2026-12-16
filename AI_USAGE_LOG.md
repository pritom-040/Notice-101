# AI Usage Log — Notice 101

This file records the AI-assisted prompts used by **Pritom (`pritom-040`)** as an engineering and productivity aid during the development, testing, CI setup, and documentation of **Notice 101**.

1. **Prompt 1 — Assessment Analysis & Architecture Scaffolding**
   - *Focus*: Reviewed the Notice 101 brief, wireframes, and state specs; assisted in structuring the `features/notices/{data,domain,presentation}` layers, Riverpod/Freezed/Dio/EasyLocalization setup, theme tokens, and unit/widget tests.

2. **Prompt 2 — Environment & Tooling Verification**
   - *Focus*: Verified local Flutter (`3.47.9`), Dart (`3.13.7`), and Git (`2.55.0`) installations and checked available targets via `flutter devices`.

3. **Prompt 3 — Local Web Preview & Mobile Testing Options**
   - *Focus*: Launched the Chrome preview (`flutter run -d chrome`), ran `flutter doctor` to inspect Android SDK readiness, and evaluated options for testing on a physical Android phone without a full Android Studio installation.

4. **Prompt 4 — GitHub Actions Release APK Workflow**
   - *Focus*: Added `.github/workflows/build-apk.yml` and Android manifest `<queries>` support so a release APK (`app-release.apk`) could be built and verified on a physical Android device.

5. **Prompt 5 — Repository Setup & CI Build Fix**
   - *Focus*: Configured the `origin` remote for `https://github.com/pritom-040/Notice-101.git` and resolved the initial CI `flutter analyze` failure by pinning Flutter `3.47.9` and Java `21` in the workflow.

6. **Prompt 6 — Device Media Integration & Documentation Polish**
   - *Focus*: Organized the 10 phone screenshots and 30-second screen recording captured on device into `screenshots/`, added the screenshot gallery and raw video playback note in `README.md`, and audited the repository against all assessment deliverables.
