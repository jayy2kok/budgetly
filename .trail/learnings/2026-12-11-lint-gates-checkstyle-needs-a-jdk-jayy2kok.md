---
title: "Lint gates: Checkstyle needs a JDK 21+ runtime, so format first then gate"
author: Jayy2kok
date: 2026-12-11
branch: feature/linting-gates
id: l-4eb6f65d
scope: repo
status: active
src: agent
touches:
  - ".github/copilot-instructions.md"
  - ".github/workflows/ci.yml"
  - AGENTS.md
  - app/analysis_options.yaml
  - budgetly_api/README.md
  - budgetly_api/config/checkstyle/google_checks.xml
  - budgetly_api/pom.xml
  - budgetly_api/src/main/java/com/budgetly/api/BudgetlyApplication.java
  - budgetly_api/src/main/java/com/budgetly/api/config/CorsConfig.java
  - budgetly_api/src/main/java/com/budgetly/api/config/MongoConfig.java
---

## Decided
Adopted Google Java Style as the enforced Java gate via maven-checkstyle-plugin 3.6.0 + Checkstyle 14.5.0, with the config vendored (pinned to the Checkstyle version) rather than resolved from the plugin's bundled classpath. Zero-tolerance: `<violationSeverity>warning</violationSeverity>` because google_checks.xml reports most findings as WARNING and `failOnViolation` alone only trips on ERROR. Generated OpenAPI sources are excluded from the check.

The bulk remediation path is google-java-format, not hand-fixing: the codebase used 4-space indentation, producing ~5,000 Indentation findings; running the formatter once fixed all of them and shrank the manual cleanup to ~300 findings.

Dart and Python gates: strict lint set promoted to errors in `app/analysis_options.yaml`; Ruff (lint + format check) for the utility Python scripts.

## Tried and ruled out
- Hand-fixing Checkstyle warnings before formatting: not viable; indentation alone was ~5k findings across 96 files.
- Renaming `*E2ETest` classes to satisfy AbbreviationAsWordInName: rejected; the names feed surefire includes `**/*E2ETest.java`, so the config allows `E2E` instead.
- Hand-written flake8/pylint setup for 4 scripts: Ruff covers pycodestyle+pyflakes+isort+pyupgrade+bugbear+simplify in one config.

## Watch out
Checkstyle 14.x requires a Java 21+ runtime. `./mvnw` here defaults to Eclipse Temurin 17 (`JAVA_HOME` unset), which fails with `UnsupportedClassVersionError ... class file version 65.0`. Set `JAVA_HOME` to the JDK 25 install (or run Maven under it) or the gate cannot even start.

In the code:
- `budgetly_api/pom.xml` — checkstyle.version=14.5.0, maven-checkstyle-plugin config
- `budgetly_api/config/checkstyle/google_checks.xml` — vendored, allowedAbbreviations=E2E
- `JAVA_HOME="C:/Program Files/Java/jdk-25" ./mvnw checkstyle:check`
- `java -jar google-java-format.jar --replace $(find src -name '*.java')`
- `ruff check . && ruff format --check .` (ruff 0.17.7)
- `app/analysis_options.yaml` — promoted lint set
