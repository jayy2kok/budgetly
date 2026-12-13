---
title: Family membership writes serialize per user and detach every stale membership
author: Jayy2kok
date: 2026-12-13
branch: feature/fcm-push-verification
id: l-40876f91
scope: repo
status: active
src: agent
touches:
  - ".github/copilot-instructions.md"
  - budgetly_api/src/main/java/com/budgetly/api/service/FamilyGroupService.java
  - budgetly_api/src/test/java/com/budgetly/api/e2e/FamilyGroupE2ETest.java
---

## Decided
Family-membership mutations are serialized per user: `getMyFamily` (first-login read-or-auto-create) and `doJoin` hold a per-user monitor, so concurrent first logins create exactly one personal family. `leaveCurrentFamily` now detaches EVERY stale ACTIVE membership (not just `findFirst()`), so a legacy duplicate can never keep shadowing the joined family and causing 404s from push-notification deep links. `getMyFamily` picks the most recent ACTIVE membership (joinedAt, then id) when legacy duplicates exist.

## Tried and ruled out
Evicting entries from the per-user lock map after use — ruled out: a waiting thread can be on the evicted monitor while a new thread creates a second monitor for the same user, reintroducing the race. Entries are intentionally kept.
Fixing this at the Mongo index level with a unique ACTIVE-per-user index — ruled out for now: existing data already violates it and the data lives in a compound status index; the service-level lock covers the live race with a smaller change.

## Watch out
`POST /families` (explicit create) intentionally still bypasses the per-user lock; it never auto-creates, so no duplicate race there, and `getMyFamily` resolves any resulting multiple ACTIVE rows by most recent join.

In the code:
- `budgetly_api/src/main/java/com/budgetly/api/service/FamilyGroupService.java` — `userLocks`/`lockFor`, `getMyFamily`, `doJoin`, `leaveCurrentFamily`
- Regression tests: `FamilyGroupServiceTest.concurrentFirstLoginsCreateSingleFamily`, `FamilyGroupE2ETest.getMyFamily_concurrentFirstLogins_createSingleFamily`, `FamilyGroupE2ETest.joinFamilyByCode_withDuplicateActiveMemberships_detachesAllOfThem`
