const { defineConfig } = require('@playwright/test');

const baseURL = 'http://127.0.0.1:3917';

module.exports = defineConfig({
  testDir: './test/browser',
  use: { baseURL },
  webServer: {
    command: 'bin/rails db:prepare && bin/rails server -b 127.0.0.1 -p 3917 -P tmp/playwright.pid',
    env: {
      RAILS_ENV: 'test',
      DATABASE_URL: `sqlite3:${__dirname}/tmp/playwright.sqlite3`,
    },
    url: baseURL,
    timeout: 180000,
  },
});
