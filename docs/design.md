# Budgetly — System Design

> End-to-end design and component boundaries for the Budgetly family finance app.
> Companion documents: [requirements.md](requirements.md), [ERD.md](ERD.md), [TODO.md](TODO.md), and ADRs in [`adr/`](adr/).

## 1. Architecture Overview

```mermaid
flowchart TB
    subgraph Mobile["Flutter Mobile App (app/)"]
        UI[UI Screens<br/>go_router + Riverpod]
        PARSER[SmsInboxReader + SmsParserService<br/>literal-anchor match]
        CACHE[PatternCacheService]
        REMOTE[Generated OpenAPI client services<br/>budgetly_api_client dart-dio<br/>over shared Dio + JWT interceptor]
        MOCK[Mock services<br/>dev/offline]
        PUSH[PushMessagingService + PushController<br/>provider-agnostic adapter]
    end

    subgraph API["Spring Boot API (budgetly_api/)"]
        CTRL[REST Controllers<br/>implement OpenAPI-generated interfaces]
        SVC[Services<br/>Auth / Family / Category / Transaction / Message / Dashboard / Pattern / Device]
        LISTENER[MessageChangeStreamListener<br/>async consumer]
        ANCHOR[AnchorParserService]
        LLM["LlmProvider<br/>OpenAiCompatible / Gemini"]
        SEC[JwtAuthFilter + GoogleTokenVerifier]
        PUSHSVC[PushNotificationService<br/>Logging / FCM HTTP v1]
        ALERT[ExpenseAlertNotifier<br/>alert fan-out]
    end

    subgraph Data["Data Layer"]
        MONGO[(MongoDB 8.3<br/>replica set rs0)]
        STREAM[(Change Streams<br/>messages collection)]
        TOKENS[(device_tokens<br/>push registrations)]
    end

    subgraph Ext["External Services"]
        GOOGLE[Google OAuth 2.0]
        RATES[open.er-api.com<br/>FX rates]
        LLMAPI[OpenAI-compatible / Gemini API]
        FCM[Firebase Cloud Messaging<br/>HTTP v1]
    end

    UI --> REMOTE
    UI -.-> MOCK
    PARSER --> CACHE
    CACHE --> REMOTE
    PUSH --> REMOTE
    REMOTE -- "REST JSON /api/v1" --> CTRL
    CTRL --> SVC
    SVC --> MONGO
    SVC --> TOKENS
    LISTENER -- "watch insert (PENDING+BULK)" --> STREAM
    LISTENER --> ANCHOR
    LISTENER --> LLM
    LISTENER --> SVC
    SEC --> GOOGLE
    SVC --> RATES
    LLM --> LLMAPI
    CTRL --> PUSHSVC
    LISTENER --> ALERT
    ALERT --> PUSHSVC
    PUSHSVC --> FCM
```

### Components

| Component | Technology | Responsibility |
|---|---|---|
| Flutter app (`app/`) | Dart 3.11, Riverpod 3, go_router, Dio, google_sign_in | UI + on-device SMS parsing + API client (runtime-configurable base URL) |
| REST API (`budgetly_api/`) | Java 25, Spring Boot 4.1.2, SpringDoc, JJWT | Auth, CRUD, budget aggregation, message/pattern APIs |
| MongoDB | MongoDB 8.3 (replica set) | Document store + change-stream ingestion pipeline |
| LLM layer | `LlmProvider` → `OpenAiCompatibleLlmProvider` / `GeminiLlmProvider` | Server-side SMS classification + template generation |
| Pattern engine | `AnchorParserService` (Java) / `SmsParserService` (Dart) | Literal-anchor template matching (parity algorithm) |
| Push transport | `PushNotificationService` → `LoggingPushNotificationService` / `FcmPushNotificationService` | Provider-agnostic alert delivery (see ADR-0005) |

## 2. Backend Package Layout

```
budgetly_api/src/main/java/com/budgetly/api/
├── controller/       # REST controllers implementing generated interfaces
├── service/          # Business logic + AnchorParserService, TransactionDateParser,
│                     #   CurrencyConversionService, CategoryResolver, DeviceService
├── repository/       # Spring Data MongoDB repositories
├── document/         # @Document entities (see ERD.md)
├── push/             # PushNotificationService (Logging / FCM HTTP v1),
│                     #   PushMessage, ExpenseAlertNotifier
├── llm/              # LlmProvider interface, OpenAI-compatible + Gemini impls, prompt
├── listener/         # MessageChangeStreamListener (change-stream consumer)
├── security/         # JwtTokenProvider, JwtAuthFilter, GoogleTokenVerifier,
│                     #   GoogleAuthConfigValidator
├── config/           # SecurityConfig, MongoConfig, CorsConfig
├── health/           # MessageProcessorHealthIndicator
├── util/             # DateUtils (shared date helpers)
└── exception/        # GlobalExceptionHandler + typed exceptions
```

Generated OpenAPI interfaces/models land in `com.budgetly.api.generated.controller` / `...generated.model` during `mvn compile`.

## 3. Key Flows

### 3.1 Authentication (Google → JWT)

```mermaid
sequenceDiagram
    participant App as Flutter app
    participant API as AuthController
    participant VER as GoogleTokenVerifier
    participant SVC as AuthService
    participant JWT as JwtTokenProvider

    App->>API: POST /api/v1/auth/google (idToken)
    API->>VER: verify(idToken)
    VER-->>API: Google payload (sub, email, name, picture)
    API->>SVC: googleSignIn(payload)
    SVC->>SVC: find-or-create UserDocument
    SVC->>JWT: generateAccessToken / refreshToken
    JWT-->>App: AuthResponse {accessToken, refreshToken, user}
    App->>API: subsequent calls with Authorization: Bearer <jwt>
    API->>JWT: validate via JwtAuthFilter
```

### 3.2 SMS Ingestion & Processing (bulk + change stream)

```mermaid
sequenceDiagram
    participant Device as Flutter SmsInboxReader
    participant Parser as SmsParserService
    participant API as MessageController
    participant DB as MongoDB (messages)
    participant CS as MessageChangeStreamListener
    participant Anchor as AnchorParserService
    participant LLM as LlmProvider

    Device->>Parser: parseMessage(sender, text)
    alt complete literal-anchor match
        Parser-->>Device: auto-post transaction (REGEX_LOCAL)
    else incomplete / unknown sender
        Device->>API: POST /api/v1/messages/bulk (≤500, source=BULK)
        API->>DB: insert PENDING docs (202 Accepted)
        CS->>DB: watch insert (status=PENDING & source=BULK)
        CS->>DB: atomic claim → IN_PROGRESS
        CS->>Anchor: try anchor fast-path
        alt anchor match (amount+merchant+timestamp)
            CS->>DB: create transaction (REGEX_LOCAL), status=PROCESSED
        else no match
            CS->>LLM: analyze (categories from CategoryResolver)
            LLM-->>CS: {isFinancial, parsedData, template, extractionMap}
            CS->>DB: transaction + new SmsPattern, status=PROCESSED
        end
        Device->>API: GET /patterns (post-batch refresh)
    end
```

- Legacy `source=DIRECT` documents were completed synchronously when they were written and are never claimed by the listener (duplicate-processing race resolved — ADR-0003). The message triage endpoints (`/messages/pending`, `/messages/ignored`, `/messages/failed`, `/messages/{id}/confirm|reject|restore`, `/messages/process`) have been removed; bulk ingestion + the change stream is the only server-side message path.

### 3.3 Device inbox → two tabs (Recorded / Non-Transactions)

The app's message inbox mirrors the phone's SMS store rather than the server's message triage queue. `InboxNotifier.refresh()` reads every device SMS (`SmsInboxReader.readAllInbox`), then classifies each one by asking whether a recorded transaction carries the same normalized body:

```mermaid
sequenceDiagram
    participant Screen as MessageInboxScreen
    participant Inbox as InboxNotifier
    participant Reader as SmsInboxReader
    participant Plugin as flutter_sms_inbox
    participant Tx as TransactionService

    Screen->>Inbox: refresh()
    Inbox->>Reader: readAllInbox(userId) (newest first, limit 300)
    Reader->>Plugin: querySms(kinds=[inbox], count=300)
    Plugin-->>Reader: every SMS (sender, body, received date)
    Reader-->>Inbox: Message list (empty sender/body skipped)
    alt family available
        Inbox->>Tx: getTransactions(familyId, page, size=200)
        Tx-->>Inbox: recent transactions
        Inbox->>Inbox: page until short page, oldest tx < oldest SMS − 1 day, or 5 pages
    end
    Inbox->>Inbox: multiset sourceRawText → transactions<br/>(SMS-sourced rows only, trim + collapse whitespace)
    Inbox->>Inbox: consume one transaction per matching SMS (newest SMS ↔ newest tx)
    Inbox-->>Screen: recordedMessages / nonTransactions
```

- `Recorded Transactions` = SMS with a consumed transaction; tapping one opens `AppRoutes.transactionDetail` for that transaction. The card hands the transaction to the route via `extra`, because the inbox window (300 SMS) can reach further back than the feed's first page (20 transactions); the detail screen falls back to the paged `transactionProvider` list when no transaction is handed over.
- `Non-Transactions` = every other SMS (OTP, promo, personal, and parseable bank SMS not yet recorded). Each card shows sender, date-led timestamp, and body, with a single `Define pattern` action.
- Manual rows (`sourceType=manual`) and legacy transaction rows created before `sourceRawText` existed can never match, so views created from them appear under Non-Transactions. This is acceptable: the inbox mirrors the device, and those messages can still produce a pattern.
- Matching is one-to-one per normalized body. Two identical SMS bodies need two distinct transactions to both show as recorded; otherwise one stays under Non-Transactions.

### 3.4 Timestamp resolution (date-only SMS)

```mermaid
flowchart TD
    A[Body timestamp token] --> B{parses with time?}
    B -- yes --> C[Use body date + body time]
    B -- no --> D{parses as date only?}
    D -- yes --> E[SMS received time-of-day]
    E --> F{received time available?}
    F -- yes --> G[body date + received hh:mm:ss]
    F -- no --> H[body date + 00:00:00]
    D -- no --> I{receivedAt present?}
    I -- yes --> J[receivedAt]
    I -- no --> K[Instant.now]
```

`TransactionDateResolver.resolve` (Dart) and `TransactionDateParser.resolveTransactionDate` (Java) implement the same rule: a body timestamp containing `\d{1,2}:\d{2}` wins completely; a date-only body keeps its date and borrows the received time-of-day; missing body or unparseable tokens fall back to the received time, then to now. The date is always the most important signal.

### 3.5 Push notifications for expense alerts

Device-token registration and alert fan-out are provider-agnostic (see [ADR-0005](adr/0005-push-notification-provider.md)):

```mermaid
sequenceDiagram
    participant App as Flutter app
    participant PUSH as PushMessagingService
    participant API as DeviceController
    participant SVC as DeviceService
    participant DB as MongoDB (device_tokens)
    participant TX as TransactionService
    participant ALERT as ExpenseAlertNotifier
    participant PSVC as PushNotificationService
    participant FCM as FCM HTTP v1 (or log)

    rect rgb(238, 244, 255)
        Note over App,DB: Token registration (sign-in / token refresh)
        App->>PUSH: getToken()
        PUSH-->>App: fcm-token
        App->>API: POST /api/v1/devices {token, platform, deviceId?}
        API->>SVC: register(ownerUserId, request)
        SVC->>DB: upsert (unique token → owner)
        SVC-->>App: 204
    end

    rect rgb(255, 244, 238)
        Note over TX,FCM: Alert fan-out (transaction created)
        TX->>TX: createTransaction (EXPENSE)
        TX->>ALERT: onTransactionCreated(tx, family)
        ALERT->>ALERT: expenseAlertsEnabled? other active members?
        ALERT->>DB: findByUserIdIn(memberIds)
        ALERT->>PSVC: send(memberTokens, PushMessage{title, body, data})
        PSVC->>FCM: messages:send (per token, best-effort)
        Note over TX,FCM: send failures are swallowed — tx creation never fails
    end

    rect rgb(238, 255, 238)
        Note over App,PSVC: Client receive (terminated / background / foreground)
        FCM-->>App: notification + data{type=EXPENSE_ALERT, transactionId}
        App->>App: tap → router.go('/transaction/{id}')
        Note over App: foreground → SnackBar via scaffoldMessengerKey
    end
```

Client lifecycle:
- **Sign-in** → `PushController.registerForUser(userId)` awaits `PreferencesNotifier.ensureLoaded()` and registers once per `(userId, token)` when `pushNotifications` is enabled; provider token rotation re-registers automatically.
- **Sign-out** → `unregisterCurrentToken()` calls `DELETE /devices/{token}` first, while the session is still valid, so the backend stops fanning alerts out to this device.
- **Settings toggle** → Toggling **Push Notifications** off unregisters the active token and suppresses foreground snackbars; toggling it back on re-registers for the signed-in user.
- **Transport & tap routing** → `FcmPushMessagingService` (`firebase_core` / `firebase_messaging`) degrades gracefully to no-op when `google-services.json` is absent (e.g. CI/widget tests; `com.google.gms.google-services` is applied conditionally in `app/android/app/build.gradle.kts`). `app.dart` checks `getInitialMessage()` (deferring via `pendingPushRouteProvider` across `/login` when cold-started) and subscribes to `onMessageOpened`/`onForegroundMessage`; `TransactionDetailScreen` fetches `GET /families/{fid}/transactions/{id}` remotely when not yet in memory.

## 4. Literal-Anchor Parsing (no regex)

The pattern engine stores sender templates as literal text with `{token}` placeholders and matches by **left/right literal anchors** using `indexOf` on both Java and Dart — guaranteeing identical behavior across platforms. See [`plans/token_template_sms_parsing.md`](plans/token_template_sms_parsing.md) and the parity tests `AnchorParserTest` (Java) / `sms_parser_service_test.dart` (Dart).

### 4.1 Registry scope & match precedence

`pattern_registry` documents carry `scope` (`GLOBAL`/`FAMILY`), `ownerFamilyGroupId`, `createdByUserId`, and `source` (`LLM`/`USER`). LLM-seeded patterns are global; authoring through the builder creates a family-scoped `USER` pattern. Lookup for an incoming SMS resolves the owning family from the message and tries family patterns **before** globals, newest first within each scope:

```mermaid
flowchart TD
    SMS[Incoming SMS: sender + familyGroupId] --> Q[findActiveForSenderAndFamily]
    Q --> F{FAMILY patterns for<br/>this family?}
    F -- yes --> FF[Newest updatedAt wins]
    F -- no --> G{GLOBAL patterns<br/>for this sender?}
    G -- yes --> GG[Newest updatedAt wins]
    G -- no --> LLM[No literal-anchor match → LLM analysis]
    FF --> MATCH[AnchorParserService.parse]
    GG --> MATCH
```

- The on-device parser (`SmsParserService.parseMessage`) applies the same precedence — family first, newest `updatedAt` within a scope — before anchor-matching locally, so an authored family pattern and its fixed values are not shadowed by a newer global LLM pattern. It additionally filters to `matchablePatterns` (`active && !hiddenForFamily`), so a global hidden by the caller's family never parses on that device. When a matched pattern carries a `categoryName` override, the client loads the family's categories on demand to resolve it to a `categoryId` when it posts the transaction as `REGEX_LOCAL`.
- The registry viewer lists active globals minus the caller's hidden globals, plus every pattern owned by the caller's family (active and inactive). `GET /patterns` resolves the caller's family server-side, so another family's authored templates are never exposed.
- Any family member can act on a global: editing it creates a family copy and hides the global for that family only. Family patterns are edited/disabled by their author or a family admin. A family admin can promote a family pattern once `usageCount >= pattern.promote-usage-threshold`, after which it becomes `GLOBAL` and is shared by every family. There is no delete endpoint — patterns are disabled, and globals are hidden per family.

#### 4.1.1 Editing / disabling a GLOBAL: copy-on-write + hide marker

The family's registry row for a global is shared, so the server never mutates it. Editing first materializes a family copy, then hides the global for that family:

```mermaid
sequenceDiagram
    participant App as Pattern builder (edit mode)
    participant API as PatternRegistryController
    participant Svc as PatternRegistryService
    participant DB as MongoDB

    App->>API: PUT /patterns/{globalId} (merged fields)
    API->>Svc: updatePattern(globalId, ...)
    Svc->>DB: find visible pattern → GLOBAL
    Svc->>DB: find family copy by derivedFromPatternId<br/>(else same sender+template)
    alt family copy exists
        Svc->>DB: update copy in place (merged fields, active=true)
    else no copy
        Svc->>DB: insert FAMILY copy (source=USER, usageCount=0,<br/>ownerFamilyGroupId=caller, derivedFromPatternId=globalId)
    end
    Svc->>DB: upsert hidden_patterns(familyGroupId, globalId)
    Svc-->>App: 200 family copy
```

Ordering matters: the marker is written only after the copy exists, so a mid-flight failure can never leave the family with neither pattern. Repeating the edit updates the same copy. `POST /patterns/{id}/disable` follows the same split: `GLOBAL` → upsert marker; `FAMILY` → `active=false`. `POST /patterns/{id}/enable` reverses it; enabling a family pattern returns `409` when another active visible pattern shares its sender+template.

### 4.2 Highlight-and-tag pattern builder

Every non-transaction message carries a single `Define pattern` action that opens the builder prefilled with that SMS. The client derives the template, previews the match with the same anchor algorithm, and the server re-validates the effective `(template, sampleMessage)` pair before persisting:

```mermaid
flowchart LR
    A[Non-transaction SMS] --> B[Select span in raw SMS]
    B --> C[Tag span: Amount / Merchant / Date / Type / Account / Notes]
    C --> D[PatternDraftBuilder.fromSpans<br/>literals + tokens, identity extractionMap]
    D --> E{contains amount?}
    E -- no --> X[Block: amount required]
    E -- yes --> F[SmsParserService.dryRunTemplate]
    F -->|no match| X2[Block: template does not match]
    F -->|match| G[POST /patterns]
    G --> H[Server re-validates with AnchorParserService]
    H -->|400/409| X3[Error banner]
    H -->|201| I[FAMILY pattern, source=USER, active=true]
```

- Manual edits to the template bypass the client dry-run but are still validated server-side (400 when no fields or no `amount` extract). This is the known gap for OTP/promo/personal SMS: `Define pattern` is offered on every non-transaction message, but a body with no amount cannot be saved and the builder surfaces the validation message.
- On create, a successful save also calls `SmsNotifier.recordLocally(message)`: the sync checkpoint means this SMS is never re-read by the background pipeline, so the source message is parsed against the fresh cache and posted immediately when complete. On edit the source message is not re-recorded (the pattern only changes future matching).
- Edit mode (`?patternId=`) prefills sender, sample, template, fixed values, and category from the registry. Span tagging is hidden because spans cannot be reconstructed from a stored template. Editing a GLOBAL shows "Customize for family" and saves as the copy-on-write flow in 4.1.1.
- Overlapping tagged spans are rejected client-side; the derivation is pure logic (`pattern_draft_builder.dart`) unit-tested independently of the widget.
- The builder also offers an optional **category override** (resolved per family by name at match time) and **fixed values** for Merchant / Account / Bank name / Notes. A fixed value is stored in `pattern_registry.fixedValues` and wins over the template-extracted value; an empty input uses the extracted value. `amount`, `timestamp`, and `type` are rejected as fixed values (they drive parsing), and promotion to `GLOBAL` clears `fixedValues` so family-specific literals do not leak into the shared library.

### 4.3 Pattern resolution at transaction time

The listener resolves each field with fixed-value precedence, then persists the result (including `accountLast4`, `bankName`, and `notes`) on the transaction:

```mermaid
flowchart LR
    P[Matched pattern] --> A[amountOf parsed]
    P --> F{fixedValues has field?}
    F -- yes --> L[Use literal]
    F -- no --> E{extracted field?}
    E -- yes --> X[Use extracted value]
    E -- no --> N[null]
    L --> TX[CreateTransactionRequest<br/>amount/merchant/accountLast4/bankName/notes]
    X --> TX
    N --> TX
```

## 5. API Contract (Contract-First)

- Canonical spec (single source of truth): `budgetly_api/src/main/resources/api/budgetly-openapi.yml`.
- `budgetly_api/pom.xml` points both generator executions at that file via `<inputSpec>`; the former root-level `api/budgetly-openapi.yml` copy was deleted (2026-11-22) and must not be reintroduced.
- `openapi-generator-maven-plugin:7.27.0` generates Spring interfaces (tags → `Auth`, `FamilyGroups`, `Categories`, `Transactions`, `Messages`, `PatternRegistry`, `Dashboard`, `Devices`) and DTO models; controllers implement those interfaces.
- SpringDoc serves Swagger UI (`/swagger-ui.html`) and OpenAPI JSON (`/api-docs`).

## 6. Configuration & Observability

- Runtime config: `application.yml`, `application-docker.yml`, `application-test.yml`.
- Key env: `GOOGLE_CLIENT_ID` (required), `JWT_SECRET`, `LLM_PROVIDER` (`openai` default / `gemini`), `OPENAI_*`, `GEMINI_API_KEY` (for the `gemini` provider), `SPRING_MONGODB_URI`, `BUDGETLY_CHANGE_STREAM_ENABLED`.
- Flutter API client: the app talks to the backend through the OpenAPI-generated dart-dio client `budgetly_api_client` (committed at `app/api_client/budgetly_api_client/`, regenerated from `budgetly_api/src/main/resources/api/budgetly-openapi.yml`); the `Remote*Service` adapters construct the generated `XxxApi` classes over the shared `ApiClient`/Dio so the JWT interceptor, 401 auto-refresh, and runtime base-URL override apply to every call.
- Push config: `push.provider` (`log` default / `fcm`), `push.fcm.project-id`, `push.fcm.service-account-file`, `push.fcm.base-url` (defaults to the FCM HTTP v1 endpoint) — exposed via `PUSH_PROVIDER`, `FCM_PROJECT_ID`, `FCM_SERVICE_ACCOUNT_FILE` (with `./secrets:/run/secrets:ro` in `docker-compose.yml`), see [ADR-0005](adr/0005-push-notification-provider.md).
- Actuator: `/actuator/health`, `/actuator/prometheus`, `/actuator/metrics`.

### 6.1 Flutter backend base URL

The app's REST base URL starts from the build-time default (`ApiConfig.defaultBaseUrl`, overridable with `--dart-define=API_BASE_URL=…`) and can be overridden at runtime from **Settings → Developer → Backend URL** (`BackendUrlScreen`). The override is persisted in SharedPreferences (`backend_base_url`), applied to the shared `ApiClient`/Dio client (and the token-refresh client) on load and on save, and normalized (scheme defaulting, trailing-slash trim, `http(s)`-only validation). Because JWTs are issued per backend, saving a different URL signs the user out and returns to the login screen.

```mermaid
flowchart LR
    A[Settings → Developer → Backend URL] --> B[normalizeBackendBaseUrl]
    B --> C[BackendBaseUrlNotifier.applyBaseUrl]
    C --> D[ApiClient.setBaseUrl → Dio baseUrl]
    C --> E[SharedPreferences backend_base_url]
    D --> F[All remote services + token refresh]
    E -. app restart .-> G[BackendBaseUrlNotifier._load]
    G --> D
```

## 7. Testing Strategy

| Layer | Tool | Notes |
|---|---|---|
| Backend E2E | RestAssured `*E2ETest.java` | Full `@SpringBootTest` context against embedded Flapdoodle MongoDB 8.3.2 (no Docker required) |
| Backend unit | JUnit + Mockito + Awaitility | `AnchorParserTest`, `MessageChangeStreamListenerTest`, `ExpenseAlertNotifierTest`, service tests |
| Push | `TestPushNotificationService` (`@Primary` in `TestBeanConfig`) + `FcmPushNotificationServiceTest` | `DeviceE2ETest`, `ExpenseAlertE2ETest` assert registration/cleanup and alert gating; `FcmPushNotificationServiceTest` tests RS256 JWT exchange + HTTP v1 payload against a local `HttpServer` |
| Flutter | `flutter test` (`app/test/`) | Widget + provider + service + model tests (`mocktail`); `push_messaging_service_test.dart`, `fcm_push_messaging_service_test.dart`, `push_controller_test.dart`, `app_push_test.dart` |
| Flutter E2E | `flutter test integration_test -d <emulator>` (`app/integration_test/`) | Boot, auth, add-expense and SMS ingestion flows on the real widget tree with mocked services — see `app/integration_test/README.md` |
| Release gate | E2E smoke tests | Per [`AGENTS.md`](../AGENTS.md) — run on the Android emulator before completion |

## 8. Decision Log

Architecture decisions are recorded as ADRs in `docs/adr/`:
- `0001-raw-google-oauth-and-custom-jwt.md` — raw Google OAuth 2.0 verification + custom JWT (no Firebase).
- `0002-contract-first-openapi-generation.md` — contract-first OpenAPI code generation (`openapi-generator-maven-plugin`).
- `0003-bulk-insert-change-stream.md` — bulk ingestion + change-stream consumer.
- `0004-upgrade-to-java-25-and-spring-boot-4.md` — Java 25 / Spring Boot 4.1.2 migration.
- `0005-push-notification-provider.md` — provider-agnostic push transport (Logging / FCM HTTP v1, no new Maven deps).
- `0006-upgrade-mongodb-8-3.md` — MongoDB server upgrade to 8.3 (container `mongo:8.3`, embedded `8.3.2`; driver stays Boot-managed `5.8.1`).
