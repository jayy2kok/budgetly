# Budgetly — Documentation Index

All project documentation lives under `docs/`. Planning documents live in
[`plans/`](plans/) and architecture decisions in [`adr/`](adr/).

## Living documents

Keep these synchronized with the code as the system evolves (see
[`AGENTS.md`](../AGENTS.md)).

| Document | Purpose |
|---|---|
| [requirements.md](requirements.md) | Functional (FR) and non-functional (NFR) requirements, actors, scope. |
| [design.md](design.md) | End-to-end system design, component boundaries, key flows, Mermaid diagrams. |
| [ERD.md](ERD.md) | MongoDB collections, document fields, indexes, relationships, and constraints. |
| [TODO.md](TODO.md) | Living task list — open work and recently completed milestones. |

## Plans

| Plan | Status |
|---|---|
| [plans/token_template_sms_parsing.md](plans/token_template_sms_parsing.md) | Literal-anchor (no-regex) SMS template matching, Java/Dart parity. |

## Architecture Decision Records

| ADR | Decision |
|---|---|
| [adr/0001-raw-google-oauth-and-custom-jwt.md](adr/0001-raw-google-oauth-and-custom-jwt.md) | Raw Google OAuth 2.0 + custom JWT (no Firebase). |
| [adr/0002-contract-first-openapi-generation.md](adr/0002-contract-first-openapi-generation.md) | Contract-first OpenAPI generation. |
| [adr/0003-bulk-insert-change-stream.md](adr/0003-bulk-insert-change-stream.md) | Bulk insert + change-stream message consumer. |
| [adr/0004-upgrade-to-java-25-and-spring-boot-4.md](adr/0004-upgrade-to-java-25-and-spring-boot-4.md) | Java 25 / Spring Boot 4.x upgrade. |
| [adr/0005-push-notification-provider.md](adr/0005-push-notification-provider.md) | Provider-agnostic push notifications (Logging / FCM HTTP v1). |
| [adr/0006-upgrade-mongodb-8-3.md](adr/0006-upgrade-mongodb-8-3.md) | MongoDB server upgrade to 8.3. |

## Component documentation

These READMEs stay next to the code they describe because tooling and
contributors expect them there:

- [../budgetly_api/README.md](../budgetly_api/README.md) — backend build, config, and upgrade notes.
- [../app/integration_test/README.md](../app/integration_test/README.md) — on-device Flutter E2E flows.
- [../app/test/fixtures/README.md](../app/test/fixtures/README.md) — real-SMS sample fixture and emulator seeding.
