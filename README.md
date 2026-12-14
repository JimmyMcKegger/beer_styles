# README

A rails app to manage beer categories, styles, adn map the relations between them with GraphQL.

All style information is used with permission of the Beer Judge Certification Program (BJCP), Copyright 2021.

The most up to date guideline are available on the [BJCP's official website](https://www.bjcp.org/bjcp-style-guidelines/).

## Run the tests

Install the Ruby bundle, then run the Rails suite with `bin/rails test:all`.

For browser tests, use Node 22 and run these commands from the repository root.

```sh
npm ci
npx playwright install chromium
npm run test:e2e
```

Playwright starts Rails on 127.0.0.1:3917 with its own SQLite database in
`tmp/playwright.sqlite3`. The first run imports the catalogue. Each test
registers a new reader.
