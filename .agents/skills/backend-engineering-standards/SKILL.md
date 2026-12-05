---
name: backend-engineering-standards
description: Backend engineering, security, data integrity, and behavior-testing guardrails for Laravel for Go APIs and handlers. Use when writing or modifying handlers, models, migrations, routes, or backend tests.
---

# Backend Engineering & Security Standards

Ensure every backend feature is production-safe, idiomatic Go, and backed by real persistence and tests.

## 1. Real Persistence & Lean Architecture

- Never return hardcoded/mock arrays from handlers when the feature calls for database persistence. Wire real queries via `models/` and `database/migrations/`.
- Keep handlers resource-oriented (`Index`, `Show`, `Create`, `Store`, `Edit`, `Update`, `Destroy`); extract non-CRUD actions into focused sub-resource handler packages.
- Write forward-only migrations; never edit an already-applied migration.

## 2. Security & Validation Non-Negotiables

- **Validate every input**: Use typed request structs (`r.Validate` / `r.Query`) and `validation.For` rules—never trust raw body/query values unchecked.
- **Enforce auth & authorization**: Protect private routes with auth middleware, identify the actor via `models.CurrentUser(r)`, and check ownership/abilities before mutating or returning private records.
- **Protect secrets & fields**: Mark sensitive model fields (`Password`, `RememberToken`, tokens/secrets) with `json:"-"` so they never serialize into Inertia props or JSON responses.
- **Respect `APP_MODE`**: Keep `routes/api.go` handlers stateless and independent of `public/build` so `APP_MODE=backend` always runs cleanly.

## 3. Behavior-Driven Feature Tests (`tests/feature/`)

Every new endpoint or handler should include HTTP feature tests via `tests.New(t)` covering:
- **Happy path**: Expected HTTP status (`200`/`201`/`302`), JSON/Inertia payload, and database state (`AssertDatabaseHas` / query check).
- **Validation failure**: Invalid input returns `422` (or redirect with session errors for Inertia) without partial writes.
- **Access & boundary cases**: Unauthenticated (`401`/redirect), unauthorized (`403`), and missing record (`404`).
