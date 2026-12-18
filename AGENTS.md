# Global Software Engineering Rules

## 1. Architecture & Separation of Concerns
- Follow strict separation of concerns matching the project's existing conventions:
  - **Transport / Controller layer:** Only parse requests, validate inputs, and format responses. Never put business logic or direct database calls here.
  - **Service / Domain layer:** Handle core business logic, workflows, and resource ownership/permission checks.
  - **Data / Repository layer:** The only layer allowed to query or mutate the database.
- Before creating new utilities, components, or types, inspect existing shared directories first to avoid duplication.
- Match existing naming conventions, code style, and folder structure in the repository.

## 2. Non-Negotiable Security Rules
- **Secrets:** Never hardcode API keys, tokens, passwords, or connection strings. Secret env vars must stay strictly on the server side and never leak to client bundles or logs.
- **Auth & Authorization:** Every endpoint reading sensitive data or mutating state must authenticate the caller and verify resource ownership (`userId` / `orgId`) before accessing data.
- **Input & Query Safety** requires validating all external inputs at the boundary against the expected type, format, and constraints. Normalize or sanitize values where the receiving context requires it. Use parameterized queries or standard ORM methods. Never concatenate raw SQL strings.
- **Error Handling & Logging:** Never expose stack traces, internal paths, or raw database errors in HTTP responses. Never log sensitive user data (tokens, passwords, PII).

## 3. Research & Reuse Before Building
- **When to trigger:** Before implementing unfamiliar, complex, or infrastructure-level features (e.g., auth, rate limiting, file uploads, background queues, real-time sync), research established open-source solutions on GitHub first instead of reinventing the wheel.
- **Comparison Gate:** Briefly compare 2–3 well-maintained options covering architecture fit, maintenance status, license compatibility (prefer MIT, Apache-2.0, BSD; flag GPL/AGPL), and trade-offs.
- **Approval Gate** applies to features that meet the research trigger above. Recommend the best-fit option or a minimal custom solution if libraries are overkill. Wait for confirmation before installing packages or implementing the feature.

## 4. Code Quality, Testing & Git Hygiene
- **Scope Discipline:** Keep changes minimal, atomic, and strictly scoped to the task. Do not refactor unrelated files or install dependencies without permission.
- **Edge Cases & Resilience:** Handle empty states, null values, network timeouts, and concurrent/duplicate requests gracefully. Avoid N+1 queries.
- **Verification:** Run existing type-checks, linters, and tests after making changes. Write unit/integration tests for critical business logic and bug fixes.
- **Final Self-Check:** Before reporting completion, review all modified code against the Security Rules above and confirm no debug logs or dead code remain.

