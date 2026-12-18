# Project Rules: Next.js (App Router) + Supabase + TypeScript

## Tech Stack & Structure

- **Framework:** Next.js App Router, TypeScript (strict mode), Tailwind CSS, Zod.
- **Directory Mapping:**
  - `src/app/` (Pages & Route Handlers): UI rendering, request parsing, and Zod input validation only.
  - `src/actions/` or `src/services/`: Server Actions, business logic, and auth/ownership verification.
  - `src/db/` or `src/repositories/`: Supabase queries and database interactions only.
  - `src/lib/`: Supabase client helpers (`server.ts`, `client.ts`) and pure utilities.

## Stack-Specific Security Guardrails

- **Row Level Security (RLS):** Never bypass RLS using `SUPABASE_SERVICE_ROLE_KEY` in client-accessible routes or standard Server Actions unless strictly required for admin/webhook tasks.
- **Server Auth Verification:** Always verify the user via `supabase.auth.getUser()` on the server—never trust `getSession()` alone for authorization decisions.
- **Env Exposure:** Only prefix non-sensitive public keys with `NEXT_PUBLIC_`. Keep all secret keys strictly server-side.
- **Server Components First:** Fetch initial data in Server Components; only add `'use client'` for interactive leaf components.

## Verification Commands

- Type-check: `npx tsc --noEmit`
- Lint: `npm run lint`
- Build check: `npm run build`
