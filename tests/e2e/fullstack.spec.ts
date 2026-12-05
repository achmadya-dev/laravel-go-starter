import { expect, test } from '@playwright/test';

test.describe('Fullstack application', () => {
    test('health endpoint responds with 200', async ({ request }) => {
        const response = await request.get('/up');
        expect(response.ok()).toBeTruthy();
    });

    test('API version endpoint returns JSON', async ({ request }) => {
        const response = await request.get('/api/version');
        expect(response.ok()).toBeTruthy();
        const body = await response.json();
        expect(body).toHaveProperty('laravel');
    });

    test('welcome page renders in the browser', async ({ page }) => {
        await page.goto('/');
        await expect(page).toHaveTitle(/Laravel/i);
        await expect(page.locator('#app')).toBeVisible();
    });
});
