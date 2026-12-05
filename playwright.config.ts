import { defineConfig, devices } from '@playwright/test';

const baseURL = process.env.E2E_BASE_URL ?? 'http://127.0.0.1:8000';
const captureMedia = process.env.E2E_CAPTURE === '1' || !!process.env.CI;

export default defineConfig({
    testDir: './tests/e2e',
    fullyParallel: true,
    forbidOnly: !!process.env.CI,
    retries: process.env.CI ? 2 : 0,
    reporter: process.env.CI ? [['list'], ['html', { open: 'never' }]] : 'list',
    use: {
        baseURL,
        trace: 'on-first-retry',
        screenshot: captureMedia ? 'on' : 'only-on-failure',
        video: captureMedia ? 'on' : 'retain-on-failure',
    },
    projects: [
        {
            name: 'chromium',
            use: { ...devices['Desktop Chrome'] },
        },
    ],
    webServer: process.env.E2E_BASE_URL
        ? undefined
        : {
              command: 'pnpm run build && go run .',
              url: `${baseURL}/up`,
              reuseExistingServer: !process.env.CI,
              timeout: 120_000,
              env: {
                  ...process.env,
                  APP_MODE: 'fullstack',
                  SERVER_HOST: '127.0.0.1',
                  SERVER_PORT: '8000',
              },
          },
});
