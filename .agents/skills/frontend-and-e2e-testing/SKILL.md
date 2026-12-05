---
name: frontend-and-e2e-testing
description: Writes and runs frontend unit/component tests (Vitest via Vite Plus) and fullstack browser E2E tests (Playwright). Use when adding or updating React tests under resources/js/ or E2E specs under tests/e2e/.
---

# Frontend & Fullstack E2E Testing

## Frontend Unit & Component Tests (Vitest via `vp test`)

- **Config**: `vite.config.ts` (`test.environment: 'jsdom'`, `setupFiles: ['./resources/js/test/setup.ts']`, `include: ['resources/js/**/*.test.{ts,tsx}']`).
- **Setup**: `resources/js/test/setup.ts` loads `@testing-library/jest-dom/vitest`.
- **Conventions**:
  - Co-locate tests next to the component or utility (e.g., `resources/js/pages/Error.test.tsx`).
  - Query elements by accessible role, label, or visible text using `@testing-library/react` (`render`, `screen`).
  - Run with `pnpm run test:frontend` (or `make test-frontend`).

## Fullstack E2E Tests (Playwright)

- **Config**: `playwright.config.ts` (builds frontend via `pnpm run build` and starts the Go fullstack server on `127.0.0.1:8000` unless `E2E_BASE_URL` is set).
- **Location**: `tests/e2e/*.spec.ts` (e.g., `tests/e2e/fullstack.spec.ts`).
- **Prerequisites**: Local PostgreSQL running (`make db-up`) and migrations applied (`make db-migrate`).
- **Conventions**:
  - Verify real fullstack flows: `/up` healthcheck, `/api/*` JSON responses, and browser-rendered Inertia pages.
  - Run with `pnpm run test:fullstack` (or `make test-fullstack`).
