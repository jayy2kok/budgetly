---
title: "Lint gates: Checkstyle needs a JDK 21+ runtime, so format first then gate"
author: Jayy2kok
date: 2026-12-11
branch: feature/linting-gates
id: l-0116cb61
scope: repo
status: active
replaces: l-4eb6f65d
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
Java enforces Google Java Style via maven-checkstyle-plugin 3.6.0 + Checkstyle 14.5.0, config vendored (pinned) at budgetly_api/config/checkstyle/google_checks.xml. Zero-tolerance uses `<violationSeverity>warning</violationSeverity>` — google_checks.xml reports most findings as WARNING, and `failOnViolation` alone only trips on ERROR.

Bulk remediation is google-java-format, not hand-editing: the codebase used 4-space indents (~5k Indentation findings); one formatter pass left only ~300 findings.

Dart: strict lint set promoted to errors in app/analysis_options.yaml. Python: Ruff lint + format check for the utility scripts.

## Tried and ruled out
- `<excludes>**/generated/**</excludes>` does NOT exclude OpenAPI output (`target/generated-sources/openapi`). Pin `<sourceDirectories>` to source/test roots instead.
- `allowedAbbreviations=E2E` does not suppress AbbreviationAsWordInName: the digit breaks Checkstyle's uppercase run. Use a SuppressionXpathSingleFilter scoped to `src/test/**/*E2ETest.java` (surefire includes depend on those names).
- TextBlockGoogleStyleFormatting disabled: it demands `"""` on its own line while google-java-format emits `return """` inline. The formatter is the authority.

## Watch out
Checkstyle 14.x needs a Java 21+ runtime. `./mvnw` here defaults to Temurin 17 (JAVA_HOME unset) and fails with UnsupportedClassVersionError (class file 65.0). Set JAVA_HOME to the JDK 25 install.

In the code:
- `JAVA_HOME="C:/Program Files/Java/jdk-25" ./mvnw clean compile checkstyle:check test`
- `java -jar google-java-format.jar --replace $(find src -name '*.java')`
- `ruff check . && ruff format --check .` (ruff 0.17.7)
