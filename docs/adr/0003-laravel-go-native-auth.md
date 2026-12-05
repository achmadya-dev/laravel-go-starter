# 0003: Autentikasi Native `go.laravel.com/auth` dan OAuth `auth/social`

- **Status**: Accepted
- **Date**: 2026-12-05

## Context

Dibutuhkan strategi autentikasi yang selaras dengan arsitektur single-binary Go (`go.laravel.com`), mendukung session fullstack, API stateless pada `APP_MODE=backend`, serta opsi login OAuth.

## Decision

Menggunakan paket autentikasi bawaan **Laravel for Go** (`go.laravel.com/auth`, `auth.Session[models.User]`, dan `go.laravel.com/auth/social` untuk OAuth Google, GitHub, Microsoft, atau custom OIDC) daripada menjalankan server Better Auth (Node.js/TypeScript) terpisah.

## Consequences

- **Positif**: Tetap single-binary Go tanpa runtime Node tambahan untuk auth; terintegrasi langsung dengan `models.CurrentUser(ctx)`, `routes/channels.go`, dan `laraveltest`.
- **Trade-off**: Jika di masa depan dibutuhkan fitur seperti MFA/TOTP atau Passkeys/WebAuthn tanpa implementasi manual di Go, keputusan ini dapat ditinjau ulang lewat ADR baru.
