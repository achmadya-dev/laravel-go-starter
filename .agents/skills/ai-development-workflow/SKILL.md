---
name: ai-development-workflow
description: Proportional AI development workflow for minor, single-layer, and major fullstack tasks in this repository without relying on external global skills.
---

# AI Development Workflow

Choose the workflow tier that matches the task size—avoid running heavy fullstack E2E or spawning subagents for minor edits.

```mermaid
flowchart TD
    Req["Request / Issue"] --> Size{"Skala Perubahan?"}

    Size -->|"Minor (1-2 file, docs, styling, bugfix kecil)"| Minor["Eksekusi Langsung (tanpa subagent/plan)"]
    Minor --> MinorCheck["Targeted Check Saja (misal: vp check / go test -run / vp test <file>)"]

    Size -->|"Medium (1 Layer: Backend atau Frontend)"| Med["Baca Sibling & Docs go.laravel.com -> Implement"]
    Med --> MedCheck["Layer Check (Go: vet + go test | Frontend: types:check + check + test:frontend)"]

    Size -->|"Major (Fullstack / Cross-Layer / Refactor Besar)"| Plan["Plan (/plan atau /grill-me) + Subagent (research / self)"]
    Plan --> Impl["Implement: Backend Go + Frontend React + E2E Spec"]
    Impl --> FullGate["Full Verification: go vet, pnpm test, types:check, check, test:fullstack"]

    MinorCheck --> Done["Commit (Conventional Commits) jika diminta"]
    MedCheck --> Done
    FullGate --> Done
```

## 1. Minor / Targeted Changes
*(Docs, copy, styling, 1–2 file bugfix, config tweak)*
- Work directly without `/plan` or subagents.
- Run **only** the check that matches what changed:
  - Docs / config / CSS: `pnpm run check`
  - Single Go package/handler: `go vet ./...` and `go test ./tests/feature -run <Name>`
  - Single React file: `pnpm run types:check`, `pnpm run check`, and `pnpm exec vp test run <file>`
- Skip `pnpm run test:fullstack` (Playwright) unless routing, auth, or fullstack browser behavior changed.

## 2. Medium (Single-Layer Feature)
- **Backend-only**: check `<docs>` via `.agents/skills/writing-laravel-go-apps/scripts/docs-path.sh` → migration/model/handler/routes → feature test → `go vet ./... && go test ./...`.
- **Frontend-only**: check `resources/js/components/ui/` → Inertia page/component → Vitest test → `pnpm run types:check && pnpm run check && pnpm run test:frontend`.

## 3. Major (Multi-Layer / Fullstack Feature)
- Clarify requirements first (`/plan` or `/grill-me`), and delegate broad codebase surveys to `research` (or parallel layer work to `self`) so main context stays clean.
- Check whether `APP_MODE=backend` is affected alongside `fullstack`.
- Implement Backend + Frontend + `tests/e2e/*.spec.ts`, then run the full gate:

```sh
go vet ./...
pnpm test
pnpm run types:check
pnpm run check
pnpm run test:fullstack   # or test:fullstack:capture for PR media
```
