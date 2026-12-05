.PHONY: help db-up db-down db-migrate dev dev-backend dev-frontend \
	test test-backend test-frontend test-fullstack \
	check build build-backend build-frontend build-fullstack \
	docker-backend docker-frontend docker-fullstack

help:
	@echo "Local Services:"
	@echo "  make db-up            Start PostgreSQL & Redis containers"
	@echo "  make db-down          Stop local database containers"
	@echo "  make db-migrate       Run database migrations"
	@echo ""
	@echo "Development:"
	@echo "  make dev              Run fullstack (Go server + queue + Vite)"
	@echo "  make dev-backend      Run backend only (APP_MODE=backend)"
	@echo "  make dev-frontend     Run frontend only (Vite dev server)"
	@echo ""
	@echo "Testing & Quality:"
	@echo "  make test             Run backend + frontend tests"
	@echo "  make test-backend     Run Go tests (go test ./...)"
	@echo "  make test-frontend    Run frontend unit/component tests (vp test)"
	@echo "  make test-fullstack   Run Playwright fullstack E2E tests"
	@echo "  make check            Run Go vet + TS types:check + vp check"
	@echo ""
	@echo "Build & Deploy:"
	@echo "  make build-backend    Build Go binary only"
	@echo "  make build-frontend   Build frontend assets only"
	@echo "  make build-fullstack  Build frontend assets + Go binary"
	@echo "  make docker-backend   Build backend Docker image"
	@echo "  make docker-frontend  Build frontend Docker image"
	@echo "  make docker-fullstack Build fullstack Docker image"

db-up:
	docker compose up -d

db-down:
	docker compose down

db-migrate:
	go run . migrate

dev:
	pnpm run dev

dev-backend:
	pnpm run dev:backend

dev-frontend:
	pnpm run dev:frontend

test: test-backend test-frontend

test-backend:
	go test -v ./...

test-frontend:
	pnpm run test:frontend

test-fullstack:
	pnpm run test:fullstack

check:
	go vet ./...
	pnpm run types:check
	pnpm run check

build-backend:
	go build -o app .

build-frontend:
	pnpm run build

build-fullstack: build-frontend build-backend

docker-backend:
	docker build --target backend -t app-backend .

docker-frontend:
	docker build --target frontend -t app-frontend .

docker-fullstack:
	docker build --target fullstack -t app-fullstack .
