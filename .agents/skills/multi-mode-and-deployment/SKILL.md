---
name: multi-mode-and-deployment
description: Manages flexible backend, frontend, and fullstack runtime modes, local Docker services, and multi-target Docker/VPS deployments. Use when modifying bootstrap/app.go routing modes, vite.config.ts proxy, compose.yaml, Dockerfile, Makefile, or deployment env files.
---

# Multi-Mode Architecture & Deployment

This repository supports running, testing, and deploying as **fullstack**, **backend-only**, or **frontend-only**.

## Runtime Modes

- **`APP_MODE=fullstack`** (default): `bootstrap/app.go` registers `routes.Web`, `routes.API`, `routes.Channels`, `/up`, `auth.Session`, and `inertia.Middleware`.
- **`APP_MODE=backend`**: `bootstrap/app.go` skips `routes.Web` and `inertia.Middleware`, serving only `/api/*`, Channels, `/up`, and queue/scheduler workers. Keep API handlers stateless and independent of `public/build`.
- **Frontend-only dev**: `pnpm run dev:frontend` runs Vite; set `VITE_API_PROXY_TARGET=http://127.0.0.1:8000` in `vite.config.ts` to proxy `/api` to a separate backend.

## Local Services & Env

- `compose.yaml` provides `postgres:17-alpine` (`5432`) and `redis:7-alpine` (`6379`). Start with `make db-up`.
- `.env.example` holds local defaults; `.env.production.example` holds production defaults (`APP_DEBUG=false`, `SERVER_HOST=0.0.0.0`, `SESSION_ENCRYPT=true`).

## Build & Docker Targets (`Dockerfile`)

- `backend`: Go binary only (`APP_MODE=backend`, healthcheck `/up`).
- `frontend`: Nginx serving compiled `public/build` static assets.
- `fullstack`: Go binary + `public/` + `public/build` (`APP_MODE=fullstack`, healthcheck `/up`).
- In production, run `./app migrate`, `./app queue:work`, and `./app schedule:run` as needed, and configure `m.Proxies` in `bootstrap/app.go` behind a load balancer.
