---
title: Docs keep ADRs and the parsing spec; three historical plans removed
author: Jayy2kok
date: 2026-12-11
branch: feature/docs-reorganization
id: l-aab42ed6
scope: repo
status: active
src: agent
touches:
  - AGENTS.md
  - CLAUDE.md
  - README.md
  - budgetly_api/src/main/java/com/budgetly/api/document/SmsPatternDocument.java
  - docs/ERD.md
  - docs/TODO.md
  - docs/adr/0001-raw-google-oauth-and-custom-jwt.md
  - docs/adr/0002-contract-first-openapi-generation.md
  - docs/adr/0003-bulk-insert-change-stream.md
  - docs/adr/0004-upgrade-to-java-25-and-spring-boot-4.md
---

## Decided
- Remove the three completed/historical plans under docs/plans/ (development_plan, e2e_testing_plan, pattern_registry_builder_workflow): their content is now covered by requirements.md, design.md, ERD.md and TODO.md.
- Keep docs/plans/token_template_sms_parsing.md — it is the canonical literal-anchor algorithm spec still cited by design.md §4 and ADR-0003.
- Keep all six docs/adr/*.md — ADRs stay as the decision record; design.md §8 only summarizes them.

## Tried and ruled out
- Removing all four plans: dropped because the parsing spec is live reference material, not a finished plan.
- Removing the ADRs too: dropped — they carry the "why" and alternatives that the living docs only summarize.

## Watch out
- Deleting a plan needs a link sweep, not just the file: update docs/README.md's Plans table, cross-links from other plans, and design.md. The deleted pattern_registry_builder_workflow was linked from token_template_sms_parsing.md; that pointer now targets design.md §4.1.

In the code:
- docs/plans/, docs/adr/, docs/README.md, docs/design.md §4.1
