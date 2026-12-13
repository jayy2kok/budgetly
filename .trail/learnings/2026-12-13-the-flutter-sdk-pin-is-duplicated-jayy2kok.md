---
title: "The Flutter SDK pin is duplicated in three files and must clear the newest plugin's Dart floor"
author: Jayy2kok
date: 2026-12-13
branch: feature/fcm-push-verification
id: l-594e1312
scope: repo
status: active
src: agent
touches:
  - ".github/copilot-instructions.md"
  - AGENTS.md
  - ".github/workflows/ci.yml"
  - ".github/workflows/release.yml"
  - app/integration_test/README.md
  - app/pubspec.yaml
---

## Decided
The Flutter SDK pin for app CI and release is 3.47.7 (Dart 3.13.5), matching the stable SDK verified on the local machine.

## Tried and ruled out
Downgrading firebase_messaging to fit the old 3.41.2 pin — ruled out: AGENTS.md requires latest-stable dependencies, and the plugin is what raises the floor.

## Watch out
The same version string is duplicated in three places: both workflows and the E2E README workflow snippet. Bumping one and not the others makes the docs lie or CI diverge, so grep `flutter-version` anywhere before/after a bump. Also, the pin has to satisfy the newest plugin's Dart floor, not just the app's own `sdk:` constraint in pubspec — firebase_messaging ^17.1.0 needs Dart ^3.12.0 while pubspec only asks for ^3.11.0, which is why 3.41.2 (Dart 3.11.0) failed at pub get in CI while local was fine.

In the code: `flutter-version: "3.47.7"` in .github/workflows/ci.yml and .github/workflows/release.yml, plus the snippet in app/integration_test/README.md; firebase_messaging ^17.1.0 in app/pubspec.yaml.
