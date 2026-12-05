# 0002: Multi-Mode Runtime (`APP_MODE`) dan Docker Multi-Target

- **Status**: Accepted
- **Date**: 2026-12-05

## Context

Repositori ini perlu fleksibel dijalankan, dikembangkan, dan di-deploy sebagai aplikasi **fullstack**, **backend-only** (API + queue + healthcheck), atau **frontend-only** (Vite dev / static assets) tanpa membuat tiga repositori terpisah.

## Decision

1. Menambahkan flag environment `APP_MODE` di `bootstrap/app.go`:
   - `fullstack` (default): mengaktifkan `routes.Web`, `routes.API`, `routes.Channels`, `/up`, `auth.Session`, dan `inertia.Middleware`.
   - `backend`: menonaktifkan `routes.Web` dan `inertia.Middleware` sehingga server tidak bergantung pada `public/build`.
2. Mendukung `VITE_API_PROXY_TARGET` di `vite.config.ts` untuk pengembangan frontend terpisah.
3. Menyediakan `Dockerfile` multi-target (`backend`, `frontend`, `fullstack`) dan `Makefile` terpadu.

## Consequences

- **Positif**: Satu codebase melayani skenario monolith Inertia maupun pemisahan API/frontend di Docker/VPS.
- **Trade-off**: Handler di `routes/api.go` harus dijaga tetap stateless dan tidak bergantung pada session web atau aset frontend.
