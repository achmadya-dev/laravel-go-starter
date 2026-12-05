## Ringkasan Perubahan

<!-- Jelaskan secara singkat apa yang diubah dan alasannya -->

## Jenis Perubahan (Conventional Commits)

- [ ] `feat`: Fitur baru
- [ ] `fix`: Perbaikan bug
- [ ] `refactor`: Refactor tanpa mengubah perilaku
- [ ] `test`: Penambahan/perbaikan test
- [ ] `docs`: Pembaruan dokumentasi
- [ ] `build` / `ci` / `chore`: Build, Docker, dependency, atau konfigurasi

## Mode Terdampak

- [ ] Fullstack (`APP_MODE=fullstack`)
- [ ] Backend-only (`APP_MODE=backend`)
- [ ] Frontend-only (`vp dev` / Nginx)

## Checklist Verifikasi

- [ ] `go vet ./...` lulus
- [ ] `pnpm test` (`go test ./...` + `vp test run`) lulus
- [ ] `pnpm run types:check` dan `pnpm run check` lulus
- [ ] `pnpm run test:fullstack` (Playwright E2E) lulus untuk perubahan alur fullstack

## Bukti Visual (Screenshot / Video)

<!-- Jalankan `pnpm run test:fullstack:capture` lalu drag-and-drop file `.png` / `.webm` dari `test-results/` ke sini (jika relevan dengan perubahan UI/fullstack) -->
