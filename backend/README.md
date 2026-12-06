# VBRS Backend Core API (NestJS 10 + Prisma + PostgreSQL)

The enterprise REST & WebSocket server powering the **Vehicle Breakdown Reporting System (VBRS)** under a strict **$0.00 Zero-Budget FOSS** architecture.

---

## Modular Architecture (`src/modules/`)
- **`auth/`:** Registration, login, bcrypt hashing (12 salt rounds), 15m JWT access tokens, rotating SHA-256 HttpOnly refresh tokens, fail-closed `JWT_ACCESS_SECRET` configuration.
- **`customer/` & `vehicles/`:** Digital vehicle garage CRUD and labeled dispatch location bookmarks (`SavedAddress`).
- **`breakdowns/`:** Multipart breakdown incident reporting (up to 5 photos, <= 5 MB JPEG/PNG/WebP stored in local disk `uploads/breakdowns/`), path-traversal protected image serving, and `BreakdownTriageService`.
- **`mechanics/`:** Availability beacons (`AVAILABLE`/`OFFLINE`), operating radius (10–100 km), real-time GPS coordinate updates, SQL earnings calculation, Great-Circle **Haversine** proximity filtering (`src/common/utils/haversine.ts`), 1.1 km public privacy fuzzing, and atomic `acceptDispatch()` (`409 Conflict` race guard).
- **`service-requests/`:** Strict **9-state FSM** (`SUBMITTED -> SEARCHING -> ASSIGNED -> ACCEPTED -> EN_ROUTE -> ARRIVED -> IN_PROGRESS -> COMPLETED / CANCELLED`) with `ServiceStatusHistory` and diagnostic/labor/parts quotations.
- **`events/`:** Socket.IO room-isolated real-time telemetry (`request:{id}`, `mechanics:active`).
- **`diagnostics/` & `reviews/`:** Rule-based SAE J1979 diagnostic evaluation (high-voltage EV & thermal coolant hazards) and Bayesian-damped reputation scoring.
- **`admin/`:** Technician credential verification queue, dispute resolution (`complaints.controller.ts`), real PostgreSQL SQL fleet KPIs, and immutable `AuditLog` inspection.

---

## Prisma Schema & Migrations (`prisma/`)
- `prisma/schema.prisma`: 15 PostgreSQL relational models & 9 enumerations.
- `prisma/migrations/`: Complete versioned SQL DDL history (`init`, `add_saved_addresses_and_mechanic_fields`, `add_diagnostic_quote`).

---

## Setup & Startup

### 1. Environment Configuration
```bash
cp .env.example .env
```
Edit `.env` with your local `DATABASE_URL` and strong randomly generated `JWT_ACCESS_SECRET` & `JWT_REFRESH_SECRET` values.

### 2. Install, Migrate & Seed
```bash
npm install
npx prisma generate
npx prisma migrate deploy
npx ts-node prisma/seed.ts
```

### 3. Build & Start
```bash
npm run build
node dist/main.js
```
- **Swagger OpenAPI Sandbox:** `http://localhost:4000/api/docs`
- **Health Check Endpoint:** `http://localhost:4000/api/health`

---

## Automated Jest Test Suite (171 Tests)
```bash
# Unit Tests (Haversine proximity math)
npm test

# All 11 E2E Integration Suites against isolated test database
npx jest --config ./test/jest-e2e.json --runInBand
```
