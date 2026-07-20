# @omarenri29/biza-db

Shared PostgreSQL schema and Prisma client for **biza-bot** and **biza-installation**.

Every push to `main` bumps the package version and publishes to **GitHub Packages**.

## Install in an app

```bash
npm install @omarenri29/biza-db@latest
```

Add a project `.npmrc` (GitHub Packages auth):

```
@omarenri29:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${NODE_AUTH_TOKEN}
```

Set `NODE_AUTH_TOKEN` to a GitHub PAT (or `GITHUB_TOKEN` in Actions) with `read:packages`.

## Usage

```js
import { getPrisma, purgeOldLogs } from "@omarenri29/biza-db";

const prisma = getPrisma();

await prisma.payment.create({
  data: {
    paymentId: "123",
    userPhone: "521...",
    productId: "plan_1",
    accountStatus: "pending",
  },
});

await prisma.appLog.create({
  data: {
    source: "biza-bot",
    category: "bot",
    level: "info",
    component: "BotController",
    userId: "521...",
    message: "New conversation started",
  },
});

// Retention: delete logs older than 30 days
await purgeOldLogs();
```

## Schema

PostgreSQL schemas (not `public`):

| PG schema | Models |
|---|---|
| `app` | `Payment`, `RenewalReminder`, `PhoneOtp` |
| `log` | `AppLog` |

| Model | Purpose |
|---|---|
| `Payment` | MercadoPago payment → account status |
| `RenewalReminder` | Anti-spam tracker for renewal WhatsApps |
| `PhoneOtp` | Installation OTP verification |
| `AppLog` | App logs (30-day retention) |

## Migrate (Railway)

With `DATABASE_URL` pointing at Railway Postgres:

```bash
npm run migrate:deploy
```

For local schema changes:

```bash
cp .env.example .env   # set DATABASE_URL
npm run migrate:dev    # creates migration + applies
```

## Release flow

1. Merge / push to `main`
2. CI runs `npm version patch`, builds, publishes `@omarenri29/biza-db`
3. Apps bump the dependency to the new version

## Scripts

| Script | Description |
|---|---|
| `npm run build` | Generate Prisma client + compile |
| `npm run migrate:deploy` | Apply migrations (production) |
| `npm run migrate:dev` | Create/apply migrations (dev) |
| `npm run purge-logs` | Delete `app_logs` older than 30 days |
| `npm run studio` | Prisma Studio |
