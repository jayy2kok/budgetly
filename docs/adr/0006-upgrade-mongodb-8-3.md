# ADR 0006: Upgrade MongoDB Server to 8.3

## Status
Accepted

## Context
Issue #64 requires upgrading the backend's MongoDB dependency/server version to the
latest stable version supported by the project, checking driver compatibility,
updating configuration/migration steps, and verifying with the test suites.

Before this change the project ran MongoDB **7.0.9**:

- Docker Compose: `mongo:7` (replica set `rs0`, change streams enabled).
- Tests: Flapdoodle embedded MongoDB `7.0.9` via
  `de.flapdoodle.embed.mongo.spring4x:4.33.0` (`application-test.yml`).
- Driver: `mongodb-driver-sync:5.8.1` (version managed by Spring Boot 4.1.2).

Three constraints decide how far the upgrade can go:

1. **Test infrastructure ceiling** — `de.flapdoodle.embed.mongo.spring4x` is the
   Spring Boot 4 auto-configuration module. Its newest release is `4.33.0`
   (there is no 5.x spring4x artifact), and its embedded distribution list ends
   at MongoDB **8.3.2** (`DistributionMatch` rules for `8.3.0 – 8.3.2` on
   Windows, Ubuntu 22.04/24.04, macOS).
2. **Driver compatibility** — per MongoDB's official Java driver compatibility
   table, driver `5.8` supports server `8.3` and earlier but **not** `9.0`
   (9.0 requires driver `5.9+`, partial until `5.12`).
3. **No override of Boot-managed versions without cause** — Spring Boot 4.1.2
   already manages a driver that satisfies the chosen server version.

## Decision

1. **Target server version: MongoDB 8.3** (the newest stable minor line the
   project's test infrastructure and driver both support).
   - `docker-compose.yml`: `mongo:7` → `mongo:8.3`.
   - `budgetly_api/src/test/resources/application-test.yml`:
     `de.flapdoodle.mongodb.embedded.version: 7.0.9` → `8.3.2`.
2. **Keep the driver at the Spring Boot–managed 5.8.1.** It is listed as fully
   compatible with MongoDB 8.3, so no driver override is introduced.
3. **Keep Flapdoodle at `spring4x:4.33.0`.** It is already the latest release and
   is the only version whose embedded package resolver ships 8.3.2 binaries for
   Windows and Ubuntu 22.04/24.04, which is what CI and local Windows builds use.
4. **No data migration is required.** MongoDB 7 → 8.3 is an in-place server
   upgrade; the existing replica-set/keyfile setup, the `messages` change
   stream, resume-token collection, and `findAndModify`-based claims are
   unchanged. No schema, field, or index changes are involved.

## Alternatives Considered

| Alternative | Why not |
|---|---|
| MongoDB `9.0.8` (current `latest` Docker tag) | Driver `5.8.1` is not compatible with 9.0 per MongoDB's compatibility table, and Flapdoodle 4.33.0 cannot resolve a 9.x embedded binary — tests would no longer run against the same server version as the container. |
| Driver bump to `5.15.0` + server `9.0.8` | Overrides a Spring Boot–managed version, cannot be verified by the embedded test suite (no Flapdoodle 9.x support), and would leave CI testing an older server than production. |
| Stay on `mongo:7` | Issue #64 explicitly asks for the latest stable supported version; 8.3 is supported by driver and test infra. |

## Consequences

- Container, embedded tests, and CI all run MongoDB 8.3 (`8.3.x` container tag,
  `8.3.2` embedded), keeping local/CI parity.
- CI must stay on `ubuntu-22.04` because Flapdoodle's resolver maps 8.3.x
  packages to `ubuntu2204`/`ubuntu2404` only.
- Revisit this ADR when `de.flapdoodle.embed.mongo.spring4x` (or its successor)
  ships MongoDB 9.x support; at that point upgrade the driver to ≥ 5.12 and the
  server to 9.x together.
- Documentation (`README.md`, `docs/design.md`, `docs/ERD.md`, `docs/requirements.md`,
  `docs/plans/`) now states MongoDB 8.3.

## Verification

- `mvn clean verify` in `budgetly_api` runs the RestAssured E2E suites against
  embedded MongoDB 8.3.2 (no Docker), covering auth, transactions, dashboard,
  categories, messages/bulk, change-stream listener, patterns, devices, and
  export flows.
  - Result (2026-12-01, JDK 25, Windows): **BUILD SUCCESS — 228 tests, 0
    failures, 0 errors, 0 skipped**; the driver logged `maxWireVersion=28` from
    the embedded `mongod` 8.3.2 binary.
- `docker compose up -d` starts `mongo:8.3` as replica set `rs0` and the API
  connects with change streams enabled; the healthcheck (`rs.status()` /
  `rs.initiate()`) still succeeds on the 8.3 image.
  - Result (2026-12-01, Docker Desktop 29.9.3, Windows): `mongo:8.3` resolves to
    **8.3.17**, `rs.status()` reports `rs0` with `myState = 1` (PRIMARY), a
    `watch()` probe received an `insert` event, and the API container reported
    `/actuator/health` **UP** with `mongo.maxWireVersion = 28`, driver
    `5.8.1`, and `MessageChangeStreamListener` started against the live
    replica set.
