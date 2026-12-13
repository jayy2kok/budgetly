---
title: "Client-SDK E2E gate: hermetic integration suite does not touch the live generated adapters"
author: Jayy2kok
date: 2026-12-13
branch: feature/openapi-dart-client
id: l-7e64d68a
scope: repo
status: active
src: agent
touches:
  - AGENTS.md
  - docs/adr/0002-contract-first-openapi-generation.md
  - docs/design.md
  - app/integration_test/README.md
  - app/integration_test/helpers/integration_harness.dart
---

## Decided
After Antigravity review of the OpenAPI dart-dio client switch, the user chose to run the emulator E2E gate (`flutter test integration_test -d emulator-5554` on Pixel_9a_jayraj) BEFORE pushing/opening a PR — consistent with AGENTS.md's completion gate.

## Watch out
The integration suite at `app/integration_test/` is hermetic by design: `pumpIntegrationApp` overrides every network seam (authServiceProvider, transactionServiceProvider, etc.) with in-memory doubles, and sign-in uses an override ID token. So an E2E "pass" proves the app builds, boots, and the 6 UI flows work with the generated client linked in — but it does NOT round-trip the live `Remote*` adapters or verify the generated DTO wire shapes against the running backend. For that you need the Spring Boot backend up (docker compose) + a real Google sign-in session, which the mock-seam architecture bypasses. Don't claim the generated client was exercised end-to-end based on the integration suite alone.

In the code: `app/integration_test/README.md` (hermetic double description), `app/integration_test/helpers/integration_harness.dart` (provider overrides), `app/lib/data/remote/` (generated `XxxApi` adapters over shared Dio).
