const { test, expect } = require('@playwright/test');
const { randomUUID } = require('node:crypto');

async function signUp(page) {
  const email = `${randomUUID()}@example.test`;
  const password = randomUUID();
  await page.goto('/signup');
  await page.fill('#user_name', 'Catalogue Reader');
  await page.fill('#user_email', email);
  await page.fill('#user_password', password);
  await page.fill('#user_password_confirmation', password);
  await page.getByRole('button', { name: 'Create Account' }).click();
  return { email, password };
}

test('a reader can sign back in and browse a category and style', async ({ page }) => {
  const { email, password } = await signUp(page);
  await page.getByRole('link', { name: 'Sign Out' }).click();
  await page.getByRole('link', { name: 'Sign In' }).click();
  await page.fill('#email', email);
  await page.fill('#password', password);
  await page.getByRole('button', { name: 'Sign In' }).click();
  await page.getByRole('link', { name: 'All Categories' }).click();
  await page.locator('.card').filter({ hasText: 'Standard American Beer' })
    .getByRole('link', { name: 'View Category' }).click();
  await page.locator('.card').filter({ hasText: 'American Light Lager' })
    .getByRole('link', { name: 'View Style' }).click();
  await expect(page.locator('h1')).toHaveText('American Light Lager');
});

test('a reader can generate, use and revoke a GraphiQL token', async ({ page }) => {
  await signUp(page);
  await page.getByRole('button', { name: 'Generate New Token' }).click();
  await page.getByRole('button', { name: 'Show' }).click();
  const token = page.locator('.token-value');
  await expect(token).toBeVisible();
  const key = (await token.innerText()).trim();
  const profile = page.url();
  await page.getByRole('link', { name: 'GraphiQL API explorer' }).click();
  await page.getByRole('button', { name: 'Show Documentation Explorer' }).click();
  await expect(page.getByText('Query', { exact: true }).filter({ visible: true }).first()).toBeVisible();
  await page.getByRole('button', { name: 'Headers', exact: true }).click();
  await page.locator('.CodeMirror').nth(2).evaluate((editor, value) => {
    editor.CodeMirror.setValue(JSON.stringify({ 'X-Beer-Authorization': value }));
  }, key);
  await page.getByRole('button', { name: /Execute query/ }).click();
  await expect(page.locator('.result-window')).toContainText('American Light Lager');
  await expect(page.locator('.result-window')).toContainText('Standard American Beer');
  await expect(page).toHaveURL('/graphiql');

  await page.goto(profile);
  page.once('dialog', dialog => dialog.accept());
  await page.getByRole('link', { name: 'Delete', exact: true }).click();
  await expect(token).toHaveCount(0);
  const response = await page.request.post('/graphql', {
    headers: { 'X-Beer-Authorization': key },
    data: { query: '{ currentUser { name } }' },
  });
  expect(await response.json()).toEqual({ data: { currentUser: null } });
});
