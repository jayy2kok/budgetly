---
title: Keep the FCM registration token despite the FID deprecation in firebase_messaging 17
author: Jayy2kok
date: 2026-12-13
branch: jayy2kok/flutter-fcm
id: l-2d7d21a2
scope: repo
status: active
src: agent
touches:
  - ".github/copilot-instructions.md"
  - app/lib/services/push/fcm_push_messaging_service.dart
  - app/lib/providers/push_providers.dart
  - app/android/app/build.gradle.kts
---

## Decided
Use `FirebaseMessaging.getToken()` and `onTokenRefresh` (with targeted `// ignore: deprecated_member_use`) instead of the new `register()` / `onRegistered` FID API, so the app keeps the FCM registration token the backend sends to via HTTP v1 `message.token`. Wrap Firebase init in try/catch and degrade every transport call to a no-op when no google-services.json is configured, so CI/dev builds paint and run push-less.

## Tried and ruled out
Switching to the FID API to satisfy the deprecation: `onRegistered` emits a Firebase Installation ID, not the FCM registration token, and is not a drop-in for the backend's token-based send. Pinning an older firebase_messaging to dodge the deprecation also rejected (AGENTS requires latest stable).

## Watch out
`FirebaseMessaging.onMessage` and `onMessageOpenedApp` are static getters in 17.x — access them on the class, not the instance. On an emulator without google-services.json the init error surfaces in logcat as "Failed to load FirebaseOptions from resource" but is caught; the login screen still renders.

In the code: app/lib/services/push/fcm_push_messaging_service.dart; app/lib/providers/push_providers.dart; app/android/app/build.gradle.kts
