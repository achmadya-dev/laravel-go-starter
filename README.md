<p align="center"><a href="https://laravel.com" target="_blank"><img src="https://raw.githubusercontent.com/laravel/art/master/logo-lockup/5%20SVG/2%20CMYK/1%20Full%20Color/laravel-logolockup-cmyk-red.svg" width="400" alt="Laravel Logo"></a></p>

## Tentang Proyek Ini

Aplikasi **Laravel for Go** (`go.laravel.com`) dengan frontend **Inertia + React + TypeScript + Tailwind CSS** (`vite-plus`). Repo ini dirancang fleksibel agar dapat dijalankan, diuji, dan di-deploy sebagai:

- **Fullstack**: Go backend + Inertia/React frontend dalam satu aplikasi.
- **Backend-only**: API (`/api`), Channels, Queue Worker, dan Healthcheck (`/up`) tanpa Web/Inertia (`APP_MODE=backend`).
- **Frontend-only**: Vite dev server / static Nginx build dengan opsi proxy `/api` ke backend terpisah.

---

## Workflow Arsitektur & Development

### 1. Alur Mode Aplikasi (`backend` / `frontend` / `fullstack`)

```mermaid
flowchart LR
    Client["Browser / API Client"] -->|"Fullstack (APP_MODE=fullstack)"| Fullstack["Go App + Inertia React"]
    Client -->|"Backend-only (APP_MODE=backend)"| Backend["Go API (/api) + Health (/up)"]
    Client -->|"Frontend-only (Vite / Nginx)"| Frontend["React Static / Vite Dev"]
    Frontend -.->|"VITE_API_PROXY_TARGET"| Backend
    Fullstack --> DB[("PostgreSQL")]
    Fullstack --> Redis[("Redis")]
    Backend --> DB
    Backend --> Redis
```

### 2. Pipeline Development, Testing & Deploy

```mermaid
flowchart TD
    Start["1. Setup Lokal: make db-up & go run . migrate"] --> DevMode{"2. Pilih Mode Dev"}
    DevMode -->|"Fullstack"| DevFull["make dev (Go + Queue + Vite)"]
    DevMode -->|"Backend-only"| DevBE["make dev-backend (APP_MODE=backend)"]
    DevMode -->|"Frontend-only"| DevFE["make dev-frontend (vp dev)"]

    DevFull --> TestSuite["3. Jalankan Testing"]
    DevBE --> TestSuite
    DevFE --> TestSuite

    TestSuite --> TestBE["Backend: make test-backend (go test)"]
    TestSuite --> TestFE["Frontend: make test-frontend (vp test)"]
    TestSuite --> TestE2E["Fullstack E2E: make test-fullstack (Playwright)"]

    TestBE --> Check["4. Quality Check: make check"]
    TestFE --> Check
    TestE2E --> Check

    Check --> Deploy{"5. Build / Deploy Target"}
    Deploy -->|"Fullstack"| ImgFull["make docker-fullstack"]
    Deploy -->|"Backend-only"| ImgBE["make docker-backend"]
    Deploy -->|"Frontend-only"| ImgFE["make docker-frontend"]
```

### 3. Workflow AI Development (`.agents/skills/` & `AGENTS.md`)

```mermaid
flowchart TD
    Req["1. Request / GitHub Issue"] --> Scope{"2. Skala Perubahan?"}
    Scope -->|"Minor (1-2 file / docs / styling)"| Direct["Eksekusi Langsung (tanpa subagent/plan)"]
    Scope -->|"Medium (1 Layer: Go atau React)"| Layer["Baca Docs & Sibling -> Implement Layer"]
    Scope -->|"Major (Fullstack / Refactor Besar)"| Major["Plan (/plan /grill-me) + Subagent (research/self)"]

    Direct --> CheckMinor["Targeted Check (vp check / go test -run / vp test <file>)"]
    Layer --> CheckLayer["Layer Check + Self-Review"]
    Major --> Review["Self-Review (Security, Anti-Slop UI, States, Console)"]
    Review --> CheckFull["Full Gate (go vet, pnpm test, types:check, check, test:fullstack)"]

    CheckMinor --> Git["Git Hooks (pre-commit + commit-msg) & PR"]
    CheckLayer --> Git
    CheckFull --> Git
```

Standar kualitas AI & developer tersimpan mandiri di [.agents/skills/](.agents/skills/) (termasuk `backend-engineering-standards` untuk keamanan/validasi/persistence nyata dan `frontend-design-anti-slop` untuk UI non-generik, state lengkap, serta browser check).

---

## Prasyarat Lokal

- **Go** `>= 1.27`
- **Node.js** `>= 22.18` & **pnpm**
- **Docker & Docker Compose** (untuk PostgreSQL & Redis lokal)

---

## Setup Local Development

1. **Salin konfigurasi environment** (jika belum ada `.env`):

   ```shell
   cp .env.example .env
   go run . key:generate
   ```

2. **Install dependency frontend & browser E2E** (jika pertama kali):

   ```shell
   pnpm install
   pnpm exec playwright install chromium
   ```

3. **Nyalakan PostgreSQL (dan Redis) lalu jalankan migrasi**:

   ```shell
   make db-up
   make db-migrate
   ```

4. **Jalankan server development sesuai kebutuhan**:

   | Mode | Perintah | Keterangan |
   | --- | --- | --- |
   | **Fullstack** | `make dev` / `pnpm run dev` | Menjalankan Go server (`air`), queue worker (`air`), dan Vite (`vp dev`) |
   | **Backend-only** | `make dev-backend` / `pnpm run dev:backend` | Menjalankan Go server + queue worker dengan `APP_MODE=backend` (hanya `/api`, channels, `/up`) |
   | **Frontend-only** | `make dev-frontend` / `pnpm run dev:frontend` | Menjalankan Vite dev server (`vp dev`); set `VITE_API_PROXY_TARGET=http://127.0.0.1:8000` jika perlu proxy `/api` |

---

## Testing & Quality Checks

Pastikan database lokal aktif (`make db-up`) sebelum menjalankan test backend dan fullstack E2E.

| Jenis Test / Check | Perintah | Cakupan |
| --- | --- | --- |
| **Semua Unit & Feature** | `make test` / `pnpm test` | Backend (`go test`) + Frontend (`vp test`) |
| **Backend (Go)** | `make test-backend` / `pnpm run test:backend` | Feature & API tests di `tests/feature/` (`welcome_test.go`, `api_test.go`, `mode_test.go`) |
| **Frontend (React/TS)** | `make test-frontend` / `pnpm run test:frontend` | Unit & component tests di `resources/js/**/*.test.{ts,tsx}` (Vitest + Testing Library + jsdom) |
| **Fullstack (E2E)** | `make test-fullstack` / `pnpm run test:fullstack` | Browser E2E test di `tests/e2e/` (Playwright build + run server fullstack) |
| **Lint, Format, Types** | `make check` | `go vet ./...`, `pnpm run types:check`, dan `pnpm run check` (`vp check`) |

---

## Build & Deployment

### Build Lokal (Tanpa Docker)

- **Fullstack**: `make build-fullstack` (`pnpm run build && go build -o app .`) — jalankan `./app` dengan direktori `public/` dan `storage/` di sebelahnya.
- **Backend-only**: `make build-backend` (`go build -o app .`) — jalankan dengan `APP_MODE=backend`.
- **Frontend-only**: `make build-frontend` (`pnpm run build`) — hasil static berada di `public/build/`.

### Build Docker Multi-Target (`Dockerfile`)

Gunakan [.env.production.example](.env.production.example) sebagai acuan environment variable di server production (jangan lupa isi `APP_KEY` baru menggunakan `./app key:generate --show`).

- **Fullstack**: `make docker-fullstack` (`docker build --target fullstack -t app-fullstack .`)
- **Backend-only**: `make docker-backend` (`docker build --target backend -t app-backend .`)
- **Frontend-only**: `make docker-frontend` (`docker build --target frontend -t app-frontend .`)

### Layanan Tambahan Production (Migrasi, Queue, Scheduler)

- **Migrasi database**: `./app migrate` (atau `docker exec <container> ./app migrate`)
- **Queue worker**: `./app queue:work`
- **Scheduler**: `./app schedule:run`
- **Reverse proxy / Load balancer**: arahkan healthcheck ke `/up`, dan atur `m.Proxies` di [bootstrap/app.go](bootstrap/app.go) jika aplikasi berada di belakang proxy HTTPS.

---

## UI & Styling (`shadcn/ui`)

Frontend menggunakan **Tailwind CSS v4** ([resources/css/app.css](resources/css/app.css)) dan **shadcn/ui** ([components.json](components.json)) dengan style `new-york` serta icon `lucide-react`.

- **Komponen siap pakai** tersedia di `resources/js/components/ui/` (`button`, `card`, `dialog`, `input`, `sidebar`, `table` via CLI, dll.).
- **Menambah komponen baru**:

  ```shell
  pnpm exec shadcn add table tabs
  ```

---

## Commit Convention & Kontribusi

Repo ini menggunakan **Conventional Commits** serta **pre-commit check** (`gofmt` & `vp check`) yang divalidasi otomatis oleh Git hooks [.githooks/pre-commit](.githooks/pre-commit) dan [.githooks/commit-msg](.githooks/commit-msg) (aktif otomatis saat `pnpm install`):

```text
<type>(<scope>): <deskripsi singkat>
```

- **Type**: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`
- **Scope (opsional)**: `api`, `web`, `auth`, `db`, `ui`, `e2e`, `docker`, `deps`
- **Template GitHub**: Bug report, Feature request, dan Pull Request template tersedia di [.github/](.github/).
- **Architecture Decision Records (ADR)**: Keputusan arsitektur utama tercatat di [docs/adr/](docs/adr/).

---

## Learning Laravel

Laravel for Go has extensive and thorough [documentation](https://laravel.com/go/docs), making it a breeze to get started with the framework. If you're new to Laravel for Go, start with the [installation guide](https://laravel.com/go/docs/installation).

## License

Laravel for Go is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
