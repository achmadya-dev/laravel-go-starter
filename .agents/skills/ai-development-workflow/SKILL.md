---
name: ai-development-workflow
description: Proportional AI development workflow for minor, single-layer, and major fullstack tasks in this repository without relying on external global skills.
---

# AI Development Workflow

Choose the workflow tier that matches the task size—avoid running heavy fullstack E2E or spawning subagents for minor edits, while enforcing rigorous engineering, anti-slop UI, and verification loops on feature work.

```mermaid
flowchart TD
    Req["Request / Issue"] --> Size{"Skala Perubahan?"}

    Size -->|"Minor (1-2 file, docs, styling, bugfix kecil)"| Minor["Eksekusi Langsung (tanpa subagent/plan)"]
    Minor --> MinorCheck["Targeted Check Saja (vp check / go test -run / vp test <file>)"]

    Size -->|"Medium (1 Layer: Backend atau Frontend)"| Med["Baca Sibling, Docs & Layer Skill -> Implement"]
    Med --> MedCheck["Layer Check + Self-Review Diff"]

    Size -->|"Major (Fullstack / Cross-Layer / Refactor Besar)"| Plan["Plan (/plan /grill-me) + Subagent (research / self)"]
    Plan --> Impl["Implement: Backend (No Stubs) + Frontend (Anti-Slop) + E2E Spec"]
    Impl --> Review["Fresh Self-Review (Security, Dead UI, States, Console Errors)"]
    Review --> FullGate["Full Gate: go vet, pnpm test, types:check, check, test:fullstack"]

    MinorCheck --> Done["Commit (pre-commit + commit-msg hooks) jika diminta"]
    MedCheck --> Done
    FullGate --> Done
```

## 1. Minor / Targeted Changes
*(Docs, copy, styling, 1–2 file bugfix, config tweak)*
- Work directly without `/plan` or subagents.
- Run **only** the check that matches what changed (`pnpm run check`, `go test ./tests/feature -run <Name>`, or `pnpm exec vp test run <file>`).
- Skip `pnpm run test:fullstack` unless routing, auth, or fullstack browser behavior changed.

## 2. Medium (Single-Layer Feature)
- **Backend-only**: load `backend-engineering-standards` + `<docs>` via `.agents/skills/writing-laravel-go-apps/scripts/docs-path.sh` → migration/model/validation/handler/routes → feature tests (happy + 422 + auth/404) → `go vet ./... && go test ./...`.
- **Frontend-only**: load `frontend-design-anti-slop` + `inertia-frontend` → reuse `shadcn/ui` & `app.css` tokens → handle Loading/Empty/Error/Success states → Vitest test → `pnpm run types:check && pnpm run check && pnpm run test:frontend`.

## 3. Major (Multi-Layer / Fullstack Feature)
- Clarify requirements first (`/plan` or `/grill-me`), and delegate broad codebase surveys to `research` (or parallel layer work to `self`) so main context stays clean.
- Check whether `APP_MODE=backend` is affected alongside `fullstack`.
- Implement Backend + Frontend + `tests/e2e/*.spec.ts`, then run a **Self-Review** before finishing:
  - No hardcoded mock data, unvalidated input, or exposed `json` secret fields.
  - No AI-slop UI clichés, dead `onClick` handlers, or missing Loading/Empty/Error states.
  - Verify real browser rendering, mobile (`375px`) + desktop (`1280px`) layout, and zero console errors via `pnpm run test:fullstack`.
- Run the full verification gate:

```sh
go vet ./...
pnpm test
pnpm run types:check
pnpm run check
pnpm run test:fullstack   # or test:fullstack:capture for PR media
```
