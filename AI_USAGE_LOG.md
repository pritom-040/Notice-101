# AI Usage Log — Notice 101

This file records the prompts used during development and delivery of the **Notice 101** Flutter assessment in chronological order.

## Prompt 1
> this is my flutter assesment, now you have to do this, so for that firstly analyze the assesment in details, after that act as a flutter devoloper and do the full task as the assesment says
> *(Attached 4-page Notice 101 assessment PDF containing brief, wireframes, states, UI/UX requirements, stack/rules, deliverables, mock API spec, and starter mock JSON.)*

- **Outcome**: Analyzed all requirements, wireframes, state transitions, stack constraints (`flutter_riverpod` + `riverpod_annotation`, `go_router`, `dio`, `freezed`, `easy_localization`), and feature-first folder architecture.

## Prompt 2
> are you working on it?

- **Outcome**: Shared the detailed breakdown of the Notice 101 requirements and confirmed active workspace setup.

## Prompt 3
> in my computer i dont think so that flutter and git are there, check it for me

- **Outcome**: Verified local installations (`Flutter 3.47.9`, `Dart 3.13.7`, `Git 2.55.0.windows.3`), scaffolded the `notice_101` project, implemented `data`/`domain`/`presentation` layers, localization (`en`/`bn`), light/dark theme, deterministic debug controls, unit and widget tests, `README.md`, and initial Git commits.

## Prompt 4
> first run this

- **Outcome**: Checked available devices (`Windows`, `Chrome`, `Edge`) and launched the app in Google Chrome (`flutter run -d chrome`).

## Prompt 5
> can i run this to my phone

- **Outcome**: Ran `flutter doctor` to inspect Android SDK availability and explained native USB vs web-server options.

## Prompt 6
> now what should i do guide me step by step

- **Outcome**: Provided a step-by-step verification and submission checklist.

## Prompt 7
> can i run this notice 101 in my phone without installing andriod studio in my pc?
> *(Followed by choosing GitHub Actions cloud APK build)*

- **Outcome**: Created `.github/workflows/build-apk.yml` and updated `AndroidManifest.xml` (`Notice 101` app label and `https` query intent).

## Prompt 8
> guide me step by step for creating the appropriate reprosetory for this assesmetn
> `https://github.com/pritom-040/Notice-101.git this is the link`

- **Outcome**: Configured `origin` remote and pushed `master` to GitHub.

## Prompt 9
> the release apk is not made please solve this

- **Outcome**: Diagnosed the GitHub Actions `flutter analyze` failure (unpinned Flutter version), pinned `flutter-version: '3.47.9'` and `java-version: '21'` in `.github/workflows/build-apk.yml`, pushed commit `d50f359`, and verified the `notice-101-release-apk` artifact built cleanly.

## Prompt 10
> now should i need to do anaything or just have to wait?
> now guide me step by step that how can i deliver the best of the assesment that the assesment pdf says

- **Outcome**: Monitored the live CI build to completion and outlined exact screenshot, screen recording, and interview walkthrough steps.

## Prompt 11
> `@[c:\Users\PRITOM\Downloads\attachments.zip]` now this is all the screen shots that you told me to click now do all rest of thing

- **Outcome**: Extracted and inspected all 10 phone screenshots, renamed them descriptively in `screenshots/`, embedded them in `README.md`, updated `AI_USAGE_LOG.md`, and pushed to GitHub.
