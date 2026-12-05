# Laravel for Go Application

This is a full-stack Laravel for Go application with an Inertia + React + TypeScript + Tailwind frontend.

## Project Layout

- `bootstrap/app.go` — Application options (`bootstrap.Options()`), routes, middleware, database drivers, migrations, seeders, commands, schedule, listeners, jobs, and services.
- `routes/` — Route definitions (`web.go`, `api.go`, `channels.go`).
- `handlers/` — Request handler packages organized by resource.
- `models/` — Database models (and `CurrentUser`).
- `services/` — Application services built in `services.New` and accessed via `services.From(ctx)`.
- `commands/` — Console commands and scheduled tasks.
- `jobs/` — Queued jobs.
- `events/` & `listeners/` — Application events and listeners.
- `database/` — Migrations, seeders, and factories.
- `resources/js/pages/` — Inertia React page components.
- `tests/feature/` — Feature and direct component tests using `tests.New(t)`.
- `tests/e2e/` — Fullstack Playwright E2E tests (`playwright.config.ts`).
- `docs/adr/` — Architecture Decision Records explaining key technical choices (`0001`–`0004`).

## Commands

- Run backend tests: `go test ./...` (filter by name, e.g. `go test ./tests/feature -run Posts`)
- Run frontend tests: `pnpm run test:frontend`
- Run fullstack E2E tests: `pnpm run test:fullstack`
- Start local DB/Redis: `make db-up` (stop: `make db-down`)
- Run app commands: `laravel <command>` (e.g. `laravel route:list`, `laravel list`, `laravel migrate`), or `go run . <command>` if the `laravel` CLI is not installed
- Vet Go: `go vet ./...`
- Format Go: `gofmt -w .`
- Typecheck frontend: `pnpm run types:check`
- Lint/format frontend: `pnpm run check` / `pnpm run check:fix`
- Build frontend assets: `pnpm run build` (or `pnpm run build:ssr` for SSR)

## Conventions

- Check `docs/adr/` before proposing or changing core architectural choices (database, `APP_MODE`, auth, or frontend/test tooling).
- Check the installed framework docs first. Never guess Laravel for Go APIs from Laravel PHP or other Go frameworks—use the `writing-laravel-go-apps` skill to locate and read the exact Markdown docs for the installed `go.laravel.com` version.
- Check sibling files before adding new code and match the application's existing patterns. Be disciplined about creating new folders—organize cleanly by domain, keep a model's authorization policy alongside the model (or in `policies/` if the project uses one), and group small sets of events or listeners together rather than splitting every type into its own file.
- Keep handlers lean and resource-oriented, using standard CRUD actions (`Index`, `Show`, `Create`, `Store`, `Edit`, `Update`, `Destroy`). When an operation doesn't fit those verbs, create a focused sub-resource handler package rather than adding custom verb functions to an existing resource.
- Write expressive, direct, idiomatic Go. Favor clear domain names, short cohesive functions, and shallow structure over layers of indirection (no speculative repositories or abstract wrappers). Use comments sparingly—only for a non-obvious *why*, never to narrate what the code does.
- Keep tests straightforward and focused on app behavior. Write HTTP feature tests (`client.Get`, `client.Post`, etc.) with subsystem fakes (`queuetest.New`, `mailtest.New`, etc.), and test jobs, listeners, and scheduled logic directly in their own test files. Verify changes with real tests rather than throwaway scripts, and do not test framework behavior itself.

## AI Efficiency & Verification Scope

Match workflow depth and test scope to the size of the change:
- **Minor edits** (docs, copy, styling, 1–2 file fixes): work directly without subagents/planning, and run only the relevant targeted check (e.g. `pnpm run check`, `go test ./tests/feature -run <Name>`, or `pnpm exec vp test run <file>`).
- **Single-layer features**: run only that layer's checks (`go vet ./... && go test ./...` for Go; `pnpm run types:check && pnpm run check && pnpm run test:frontend` for React/TS).
- **Major / fullstack changes**: use `research` subagent for broad exploration, update `tests/e2e/` if browser flows changed, and run the full suite including `pnpm run test:fullstack`.

## Commit Convention

- Follow **Conventional Commits**: `<type>(<scope>): <description>` (or `<type>: <description>`).
- Allowed types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.
- Recommended scopes: `api`, `web`, `auth`, `db`, `ui`, `e2e`, `docker`, `deps`.
- Enforced locally by `.githooks/commit-msg` and `.githooks/pre-commit` (`core.hooksPath=.githooks`, configured automatically via `pnpm install`).

## Skills

Load the relevant skill under `.agents/skills/` when working on these areas:

- `writing-laravel-go-apps` — Locating version-matched framework docs, application structure, resource handlers, action functions, and Go style.
- `backend-engineering-standards` — Security, validation, real persistence (no stubs), `APP_MODE` safety, and behavior test coverage.
- `database-and-models` — Models, queries, relationships, forward-only migrations, schema builder, and factories.
- `validation-and-input` — Typed request bodies (`r.Validate`), query structs (`r.Query`), `validation.For` rules, and custom rules.
- `auth-and-authorization` — Session/request authentication, `models.CurrentUser`, `auth.Ability` policies, and permission checks.
- `queues-and-workflows` — Queued jobs, durable workflows, events, listeners, and scheduled tasks.
- `testing-laravel-go-apps` — Writing feature tests, database/factory/seeder setup, faking subsystems, and testing jobs and scheduled code directly.
- `inertia-frontend` — Building Inertia v3 + React + TypeScript pages, forms, shared props, `shadcn/ui`, and Vite Plus assets.
- `frontend-design-anti-slop` — Anti-AI-slop UI guardrails, `app.css` token discipline, Loading/Empty/Error states, and browser verification loop.
- `frontend-and-e2e-testing` — Writing frontend Vitest unit/component tests (`vp test`) and Playwright fullstack E2E tests (`tests/e2e/`).
- `multi-mode-and-deployment` — Managing `APP_MODE` (`fullstack` / `backend`), `compose.yaml`, multi-target `Dockerfile`, and production env.
- `ai-development-workflow` — End-to-end AI coding workflow (plan, research, implement by layer, self-review, and verification gates).
- `upgrading-laravel-go` — Upgrading `go.laravel.com` to the latest release and applying applicable changes from the bundled `docs/upgrade.md`.
