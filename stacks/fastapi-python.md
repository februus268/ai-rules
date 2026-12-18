# Project Rules: FastAPI + Python + SQLAlchemy / Pydantic

## Tech Stack & Structure

- **Framework:** Python 3.11+, FastAPI, Pydantic v2, SQLAlchemy (async) / Alembic.
- **Directory Mapping:**
  - `app/api/routes/`: `APIRouter` endpoints, dependency injection, and Pydantic request/response schemas only.
  - `app/services/`: Business logic, workflows, and resource ownership checks.
  - `app/repositories/`: Database queries and transaction management only.
  - `app/core/`: Config (`pydantic-settings`), security/JWT utilities, and DB session setup.

## Stack-Specific Security Guardrails

- **Strict Schemas:** Never accept raw `dict` or unvalidated JSON in endpoints; define explicit Pydantic `BaseModel` schemas for all inputs and outputs (never return ORM models directly to avoid leaking fields like `hashed_password`).
- **Dependency Injection Auth:** Enforce authentication via FastAPI `Depends(get_current_user)` and verify resource ownership (`user_id` / `org_id`) inside the Service layer.
- **Async Hygiene:** Never run blocking I/O (e.g., `requests`, `time.sleep`) inside `async def` routes; use `httpx.AsyncClient` or `asyncio.to_thread`.

## Verification Commands

- Lint & Format: `ruff check .`
- Type-check: `mypy app`
- Tests: `pytest`
