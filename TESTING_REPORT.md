# TESTING_REPORT

This report documents the test strategy, coverage configuration, environment setup, and how to run and validate the suite locally and in CI.

## Overview
- Frontend and backend tests run with Vitest.
- Coverage gates set to 100% for statements/branches/functions/lines for both suites.
- Tests mock external APIs (Reddit) using MSW.
- A Postgres test DB is provisioned automatically via Docker on Windows and via a GitHub Actions service container in CI.

## Coverage Configuration
- Backend: `vitest.config.backend.ts` enforces 100% global thresholds and writes reports to `coverage/backend`.
- Frontend: `client/vitest.config.ts` enforces 100% global thresholds and writes reports to `coverage/frontend`.

## Environment
- Local: Windows with Docker Desktop. `.env` provides non-secret app env. Tests set `NODE_ENV=test` and other required vars in setup files or CI env.
- CI: GitHub Actions Ubuntu runner with Postgres service.

## Database Automation
- Local: `scripts/ensure-test-db.cmd` starts a `postgres:15` Docker container named `fairdatause-test-db` if missing/stopped and sets `TEST_DATABASE_URL`.
- Tests create schema and clean up test data via utilities in `tests/test-db-setup.ts` and `tests/setup-backend.ts`.

## How to Run
### Locally
```cmd
pnpm install
set NODE_ENV=test
set PING_MESSAGE=test ping
pnpm run test:frontend:coverage
pnpm run test:backend:coverage
```

Optional: run all quickly
```cmd
pnpm run test:coverage
```

### In CI
- Push a branch or open a PR. Workflow at `.github/workflows/ci.yml` runs both suites with coverage and uploads artifacts under `coverage-reports`.

## What’s Covered
- Backend endpoints: ping, demo, social-qualify-form, contractor-request, user existence checks.
- Validation errors, edge cases, and DB integration paths.
- Frontend components and hooks with MSW for network isolation.

## Troubleshooting
- If Docker isn’t running, start Docker Desktop and rerun tests.
- If Postgres port 5432 is busy, stop other services or adjust the container mapping and TEST_DATABASE_URL accordingly.
- For flaky external calls, ensure MSW handlers are active (see `tests/setup-frontend.ts` and `tests/setup-backend.ts`).
