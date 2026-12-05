---
name: ai-development-workflow
description: Standard AI development workflow for planning, researching, implementing, and verifying backend, frontend, and fullstack features in this repository without relying on external global skills.
---

# AI Development Workflow

```mermaid
flowchart TD
    Req["1. User Request / Issue"] --> Plan["2. Plan & Clarify (/plan atau /grill-me)"]
    Plan --> Research["3. Research Codebase & go.laravel.com Docs (subagent: research)"]
    Research --> Split{"4. Implement by Layer"}
    Split -->|"Backend Go"| BE["Migration -> Model -> Handler -> Feature Test"]
    Split -->|"Frontend React"| FE["shadcn/ui -> Inertia Page -> Vitest Test"]
    BE --> E2E["5. Fullstack E2E Spec (tests/e2e/)"]
    FE --> E2E
    E2E --> Gate["6. Verification Gate: go vet, pnpm test, types:check, check, test:fullstack"]
    Gate --> Commit["7. Conventional Commit (.githooks/commit-msg) & PR"]
```

Follow this end-to-end loop when building features or refactoring in this repository:

## 1. Plan & Clarify
- For non-trivial features, define the schema/migrations, API or Web routes, Inertia props or JSON contracts, and UI components before writing code.
- Check whether the change affects `APP_MODE=backend` (API-only) as well as `fullstack`.

## 2. Research First
- Read existing sibling files and check the installed `go.laravel.com` docs via `.agents/skills/writing-laravel-go-apps/scripts/docs-path.sh` before inventing APIs.
- Use read-only subagent delegation for broad codebase surveys so the main context stays focused.

## 3. Implement by Layer
- **Backend**: migration (`database/migrations/`) → model (`models/`) → validation/handler (`handlers/`) → routes (`routes/web.go` or `routes/api.go`) → feature test (`tests/feature/`).
- **Frontend**: `shadcn/ui` primitives (`resources/js/components/ui/`) → Inertia page/components (`resources/js/pages/`) → Vitest test (`resources/js/**/*.test.tsx`).
- **Fullstack E2E**: add or update Playwright specs in `tests/e2e/` for critical user flows.

## 4. Verification Gate (Required Before Finishing)
Run all relevant checks after the final edit:

```sh
go vet ./...
pnpm test              # Go backend tests + Vitest frontend tests
pnpm run types:check   # TypeScript check
pnpm run check         # Vite Plus format + lint
pnpm run test:fullstack # Playwright E2E (when DB is running)
```
