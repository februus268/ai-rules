# Project Rules: NestJS + Prisma + TypeScript

## Tech Stack & Structure

- **Framework:** NestJS, TypeScript (strict), Prisma ORM, `class-validator`.
- **Directory Mapping:**
  - `src/modules/<feature>/*.controller.ts`: Route definitions, Guards, and DTO validation only.
  - `src/modules/<feature>/*.service.ts`: Business logic and ownership/RBAC verification.
  - `src/modules/<feature>/*.repository.ts`: Prisma queries only (isolate `PrismaService` calls here).
  - `src/common/`: Global guards, interceptors, exception filters, and decorators.

## Stack-Specific Security Guardrails

- **DTO Whitelisting:** Rely on global `ValidationPipe({ whitelist: true, forbidNonWhitelisted: true })` and explicit DTO classes—never accept raw `@Body() body: any`.
- **Response Sanitization:** Never return raw Prisma entities containing sensitive columns (password hashes, internal tokens); map to explicit response DTOs or use `select`.
- **Protect routes** that read sensitive data or mutate state with `@UseGuards(JwtAuthGuard)`. In the service layer, verify resource ownership and any required permissions before granting access to sensitive data or mutating records.

## Verification Commands

- Lint: `npm run lint`
- Unit Tests: `npm run test`
- Build: `npm run build`
