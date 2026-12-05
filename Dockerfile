# syntax=docker/dockerfile:1

FROM node:22-alpine AS frontend-builder
WORKDIR /src
RUN corepack enable
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile
COPY tsconfig.json vite.config.ts components.json ./
COPY resources ./resources
RUN pnpm run build

FROM golang:1.27-alpine AS go-builder
WORKDIR /src
RUN apk add --no-cache ca-certificates git
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /out/app .

# Backend-only image (API, Queue Worker, Scheduler)
FROM alpine:3.21 AS backend
WORKDIR /app
RUN apk add --no-cache ca-certificates tzdata
COPY --from=go-builder /out/app ./app
RUN mkdir -p storage/app/private storage/app/public storage/framework/sessions storage/logs
ENV APP_MODE=backend \
    SERVER_HOST=0.0.0.0 \
    SERVER_PORT=8000
EXPOSE 8000
HEALTHCHECK --interval=15s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1:8000/up || exit 1
CMD ["./app"]

# Frontend-only static image (Nginx serving Vite build assets)
FROM nginx:1.27-alpine AS frontend
COPY --from=frontend-builder /src/public/build /usr/share/nginx/html
EXPOSE 80
HEALTHCHECK --interval=15s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1/ || exit 1

# Fullstack image (Go binary + Inertia/React built assets)
FROM alpine:3.21 AS fullstack
WORKDIR /app
RUN apk add --no-cache ca-certificates tzdata
COPY --from=go-builder /out/app ./app
COPY public ./public
COPY --from=frontend-builder /src/public/build ./public/build
RUN mkdir -p storage/app/private storage/app/public storage/framework/sessions storage/logs
ENV APP_MODE=fullstack \
    SERVER_HOST=0.0.0.0 \
    SERVER_PORT=8000
EXPOSE 8000
HEALTHCHECK --interval=15s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1:8000/up || exit 1
CMD ["./app"]
