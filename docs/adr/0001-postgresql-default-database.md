# 0001: PostgreSQL sebagai Database Default

- **Status**: Accepted
- **Date**: 2026-12-05

## Context

Aplikasi starter Laravel for Go (`go.laravel.com`) secara bawaan mengonfigurasi driver PostgreSQL (`postgres.Driver`), sementara development lokal membutuhkan kesamaan perilaku query, migrasi, dan test dengan environment production.

## Decision

Menetapkan **PostgreSQL** (`postgres:17-alpine` di `compose.yaml`) sebagai database default untuk local development, testing (`laraveltest.RefreshDatabase`), CI (`.github/workflows/ci.yml`), dan production (`.env.production.example`).

## Consequences

- **Positif**: Perilaku SQL, constraint, dan migrasi konsisten antara lokal, CI, dan production; satu perintah `make db-up` menyediakan PostgreSQL dan Redis lokal.
- **Trade-off**: Menjalankan `go test ./...` atau `pnpm run test:fullstack` membutuhkan container PostgreSQL aktif (`make db-up`).
