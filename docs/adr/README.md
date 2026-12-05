# Architecture Decision Records (ADR)

Daftar keputusan arsitektur penting dalam repositori ini agar kontributor dan AI memahami alasan di balik pilihan teknis yang sudah ditetapkan.

| ID | Judul | Status |
| --- | --- | --- |
| [0000](0000-template.md) | Template ADR | Template |
| [0001](0001-postgresql-default-database.md) | PostgreSQL sebagai Database Default | Accepted |
| [0002](0002-multi-mode-runtime-and-docker.md) | Multi-Mode Runtime (`APP_MODE`) dan Docker Multi-Target | Accepted |
| [0003](0003-laravel-go-native-auth.md) | Autentikasi Native `go.laravel.com/auth` dan OAuth `auth/social` | Accepted |
| [0004](0004-pnpm-vite-plus-and-testing-stack.md) | Frontend & Testing Stack (`pnpm`, `vite-plus`, `shadcn/ui`, Playwright) | Accepted |

## Kapan Membuat ADR Baru?

Buat file baru `docs/adr/NNNN-judul-singkat.md` dari [0000-template.md](0000-template.md) hanya ketika mengambil atau mengubah keputusan arsitektur besar (misalnya mengganti database, auth provider, pola state/API, atau strategi deployment).
