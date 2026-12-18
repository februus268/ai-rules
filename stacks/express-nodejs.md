# Project Rules: Node.js + Express + TypeScript

## Tech Stack & Structure

- **Framework:** Node.js, Express, TypeScript, Zod.
- **Directory Mapping:**
  - `src/routes/` & `src/controllers/`: Route mapping, middleware attachment, Zod validation, and HTTP responses only.
  - `src/services/`: Business logic and user/tenant ownership checks.
  - `src/repositories/`: Database queries only.
  - `src/middlewares/`: Auth verification, rate limiting, and centralized error handler.

## Stack-Specific Security Guardrails

- **Async Error Forwarding:** Always wrap async route handlers (or use Express 5) so rejected promises reach the centralized error middleware instead of crashing the process.
- **HTTP Hardening:** Ensure `helmet`, strict CORS origins (never wildcard `*` with credentials), and `express-rate-limit` on auth/public routes are active.
- **Input Validation:** Validate `req.body`, `req.query`, and `req.params` with Zod before passing data to controllers/services.

## Verification Commands

- Type-check: `npx tsc --noEmit`
- Lint: `npm run lint`
- Tests: `npm test`
