---
title: "Generated dart-dio SDK adapters: UTC-only serialization, no facade, one raw put for JSON-null fixedValues"
author: Jayy2kok
date: 2026-12-13
branch: feature/openapi-dart-client
id: l-a696fa6d
scope: repo
status: active
replaces: l-ab78d7a9
src: agent
touches:
  - AGENTS.md
  - app/lib/data/remote/remote_budget_service.dart
  - app/lib/data/remote/remote_device_service.dart
  - app/lib/data/remote/remote_family_service.dart
  - app/lib/data/remote/remote_message_service.dart
  - app/lib/data/remote/remote_transaction_service.dart
  - app/lib/services/pattern_cache_service.dart
---

## Decided
When the Flutter app talks to the backend, go through the generated `budgetly_api_client` (dart-dio) SDK, not raw `_dio.*` calls. Construct API classes directly as `sdk.XxxApi(ApiClient.instance.dio, sdk.standardSerializers)` — NEVER via `sdk.BudgetlyApiClient(...)`: its facade installs its own auth interceptors onto the shared Dio. Two endpoints the generated client cannot express stay raw/dropped (documented in-file): `PatternCacheService.updatePattern` keeps one raw `_dio.put` so JSON `null` fixedValues can CLEAR stored literals (the generated UpdatePatternRequest serializer omits null fields; backend: null fixes literals, empty is no-op), and `createTransaction` drops `createdByUserId` (not in CreateTransactionRequest; backend derives it).

## Tried and ruled out
The `BudgetlyApiClient` facade — ruled out: wraps the shared Dio with extra interceptors, breaking shared-auth.

## Watch out
- **All DateTimes sent to the generated client must be UTC.** Every generated request DTO serializes via `Iso8601DateTimeSerializer`, which throws `ArgumentError('Must be in utc')` on any local DateTime. App callers pass local ISO strings (`_selectedDate.toIso8601String()` from `DateTime.now()`, `transaction_provider` fallback). Normalize in the adapter's `_asDateTime`/parse helpers (`DateTime.parse(x).toUtc()`). This crashed manual expense creation and was the review's blocking bug.
- built_value builder fields that are `Built`/`List`/`Map` take `*Builder` types in setters — use the lazily-initialized getter's `.replace(...)`. EnumClass switches need a `_` wildcard (not exhaustive with a `null` case). `BuiltList`/`BuiltMap ?? const[]/{}` yields `Object` — type the fallback (`const <SmsPattern>[]`).
- `CreateTransactionRequest.currency` has generator-typo default `'INRF'` — always set it explicitly from app data.
- Generated path templates interpolate path params UNENCODED (`encodeQueryParameter` returns raw String); re-encode with `Uri.encodeComponent` where the raw code did.
- `getBudgetSummary` was a raw passthrough returning the OpenAPI shape with a nested `category` object (keys match domain `Category.fromJson`); keep that shape when rebuilding from DTOs.
- `getMyFamily()` exists only on concrete `RemoteFamilyService`, not the interface (used via cast in `family_provider`).

In the code: app/lib/data/remote/*, app/lib/services/pattern_cache_service.dart, app/api_client/budgetly_api_client/.
