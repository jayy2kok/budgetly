---
title: "Generated OpenAPI dart-dio SDK: use direct XxxApi() not BudgetlyApiClient facade; keep one raw dio.put for JSON-null pattern fixedValues"
author: Jayy2kok
date: 2026-12-13
branch: feature/openapi-dart-client
id: l-ab78d7a9
scope: repo
status: active
src: agent
touches:
  - AGENTS.md
  - app/lib/data/remote/remote_auth_service.dart
  - app/lib/data/remote/remote_budget_service.dart
  - app/lib/data/remote/remote_category_service.dart
  - app/lib/data/remote/remote_device_service.dart
  - app/lib/data/remote/remote_family_service.dart
  - app/lib/data/remote/remote_message_service.dart
  - app/lib/data/remote/remote_transaction_service.dart
  - app/lib/services/pattern_cache_service.dart
---

## Decided
The app's Flutter remote layer talks to backend through the generated `budgetly_api_client` (dart-dio) SDK, not raw `_dio.*` calls. Two things the generated client can't express, kept as documented raw calls:
1. **JSON-null `fixedValues`**: `PatternCacheService.updatePattern` needs to send explicit JSON `null` for `fixedValues` to CLEAR stored literals (backend treats `null` → clear, empty non-null → unchanged, see `PatternRegistryService.applyFixedValues`). The generated `UpdatePatternRequest` serializer omits null fields, so this one endpoint stays a raw `_dio.put('/patterns/$id')` with the same payload map as before. Every other pattern endpoint uses the SDK.
2. **`createdByUserId` on create transaction**: `CreateTransactionRequest` has no such field — adapter drops it; backend derives it from auth.

Always construct generated API classes directly as `sdk.XxxApi(ApiClient.instance.dio, sdk.standardSerializers)` — NEVER via the `sdk.BudgetlyApiClient(...)` facade, because the facade installs its own generated auth interceptors on the passed shared Dio (mutates `ApiClient.instance.dio`).

## Tried and ruled out
Using the `BudgetlyApiClient` facade — ruled out: it wraps the shared Dio with extra interceptors, breaking the app's shared-auth setup.

## Watch out
- built_value `dart-dio` generator pitfalls: nested `Built`/`List`/`Map` builder fields take `*Builder` types in setters — use the lazily-initialized getter's `.replace(...)` instead of `b.field = BuiltValue(...)`. Enum `EnumClass` switches are NOT exhaustive even with all cases + `null`; add a `_` wildcard. `BuiltList`/`BuiltMap` `?? const []`/`?? const {}` yields `Object` — type the fallback (`const <SmsPattern>[]`) or null-check.
- `CreateTransactionRequest.currency` has a generator typo default `'INRF'` — always set it explicitly from the app data (null → omitted → backend INR default).
- `getMyFamily()` lives only on the concrete `RemoteFamilyService`, not the `FamilyService` interface (used via cast in `family_provider.dart`).
