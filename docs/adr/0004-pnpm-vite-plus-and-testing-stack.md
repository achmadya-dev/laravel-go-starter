# 0004: Frontend & Testing Stack (`pnpm`, `vite-plus`, `shadcn/ui`, Playwright)

- **Status**: Accepted
- **Date**: 2026-12-05

## Context

Diperlukan toolchain frontend yang cepat dan konsisten untuk React 19 + Inertia v3 + Tailwind v4, serta piramida testing lengkap untuk backend Go, komponen React, dan alur fullstack browser (termasuk bukti screenshot/video pada PR).

## Decision

1. Menggunakan **`pnpm`** sebagai package manager utama (`pnpm-lock.yaml`, `pnpm-workspace.yaml`).
2. Menggunakan **`vite-plus` (`vp`)** untuk dev, build, format (`oxfmt`), lint (`oxlint`), dan unit/component testing (`vp test` / Vitest + Testing Library + `jsdom`).
3. Menggunakan **`shadcn/ui`** (`components.json`, style `new-york`) sebagai basis komponen UI.
4. Menggunakan **Playwright** (`playwright.config.ts`, `tests/e2e/`) untuk E2E fullstack beserta perekaman screenshot/video (`pnpm run test:fullstack:capture`) dan artifact CI (`.github/workflows/ci.yml`).

## Consequences

- **Positif**: Satu toolchain terpadu (`vp`) untuk lint, format, build, dan unit test frontend, serta bukti visual E2E yang dapat dilampirkan pada PR.
- **Trade-off**: Menjalankan E2E membutuhkan binary browser Chromium (`pnpm exec playwright install chromium`) dan PostgreSQL aktif.
