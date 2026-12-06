<div align="center">
  <img src="assets/logos/vbrs-logo-dark.svg" alt="VBRS Logo" width="380" />
  <h1>Vehicle Breakdown Reporting System (VBRS)</h1>
  <p><strong>Real-Time Roadside Emergency Dispatch, Geospatial Matching & Interactive 3D CAD Diagnostics Platform</strong></p>
  <p>
    <em>Software Engineering – ABL / PBL Project (2026–2027) • Department of CSE (AI & ML), VVITU</em>
  </p>
</div>

---

## 1. Project Introduction & Description

The **Vehicle Breakdown Reporting System (VBRS)** is a full-stack distributed web platform that eliminates logistical uncertainty, dispatch race conditions, and mechanical triage friction during roadside vehicle breakdowns.

Engineered under a strict **Zero-Budget ($0.00 FOSS)** architecture—without commercial Google Maps, AWS S3, Mapbox, or Twilio billing dependencies—VBRS connects stranded motorists with nearby, administratively verified automotive mechanics through Great-Circle **Haversine** spherical geometry, **Leaflet / OpenStreetMap** cartography, bidirectional **Socket.IO** GPS telemetry, and a role-isolated **Three.js 3D Automotive Hologram** workshop inspection terminal.

---

## 2. Problem Statement

Conventional roadside breakdown recovery relies on legacy phone call centers, verbal highway landmark descriptions, unverified repair contractors, and uncoordinated contractor broadcasts:
- **Spatial Ambiguity:** Distressed motorists struggle to communicate exact coordinates on highways or rural intersections.
- **Imprecise Verbal Triage:** Technicians dispatch without accurate mechanical symptoms or flatbed recovery preparedness.
- **Double-Booking Race Conditions:** Simultaneous contractor calls create conflicting claims and customer abandonment.
- **Weak Accountability:** Lack of verified trade licensing, structured quotes, photographic evidence, and audit logs.

VBRS automates the entire assistance lifecycle with deterministic locking, verifiable technician credentials, and live operational analytics backed by **PostgreSQL 16**.

---

## 3. Main Features & Capabilities

- **60-Second Breakdown Incident Intake (`/report-breakdown`):** Vehicle selection from customer digital garage, HTML5 GPS auto-capture with interactive Leaflet/OpenStreetMap pin-drop fallback, multi-photo upload (up to 5 JPEG/PNG/WebP images, max 5 MB each stored locally via Multer), and automated rule-based triage.
- **Great-Circle Haversine Proximity Engine:** Computes exact spherical distances ($R = 6,371\text{ km}$) matching verified `AVAILABLE` technicians within configurable 10–100 km operating boundaries, with ~1.1 km public privacy fuzzing prior to claim.
- **Atomic Concurrency & 9-State Lifecycle:** Strict finite state transitions (`SUBMITTED` → `SEARCHING` → `ASSIGNED` → `ACCEPTED` → `EN_ROUTE` → `ARRIVED` → `IN_PROGRESS` → `COMPLETED` / `CANCELLED`) safeguarded inside PostgreSQL `$transaction` blocks (`409 Conflict` race-condition protection + optimistic frontend rollback).
- **Real-Time Socket.IO Telemetry (`/customer/track/[id]`):** Room-isolated (`request:{id}`) live mechanic coordinate streaming, status progressions, and diagnostic quote synchronization.
- **Interactive 3D Automotive Hologram (`MechanicHologramViewer`):** Embedded exclusively inside Mechanic Overview (`/mechanic/overview`) and Workshop (`/mechanic/home`) featuring **8 selectable subsystems** (*Engine, Battery, Transmission, Brakes, Wheels & Tyres, Suspension, Cooling, Electrical*), unrestricted $360^\circ$ horizontal & $0$–$\pi$ vertical orbit, zoom/pan, **4 CAD inspection modes** (*Standard, X-Ray, Exploded, Isolated*), and SAE DTC fault tables.
- **Role-Isolated Classic 3D Showcase (`OriginalVehicleViewer`):** Preserves the PBR clearcoat 3D vehicle showcase strictly for Public Landing, Customer Portal, and Admin views.
- **SAE J1979 Rule-Based Diagnostic Evaluator:** Evaluates powertrains (`ELECTRIC`, `HYBRID`, `PETROL`, `DIESEL`, `CNG`) and safety contexts (`HIGHWAY_SHOULDER`, `TRAFFIC_LANE`), outputting flatbed recovery mandates and scalding/high-voltage hazards.
- **Bayesian Reputation & Admin Command Center (`/admin/dashboard`):** Trade license credential verification (`APPROVED` / `REJECTED`), complaint dispute moderation, Bayesian-damped rating scores, authentic PostgreSQL SQL operational metrics (zero synthetic data), and immutable security `AuditLog` explorer.

---

## 4. User Roles Matrix

| Role | Access Scope & Core Capabilities | Primary Routes |
| :--- | :--- | :--- |
| **Customer (`CUSTOMER`)** | Digital vehicle garage CRUD, saved dispatch GPS bookmarks, breakdown reporting with photos, responder discovery, live tracking, itemized quote view, Bayesian reviews, dispute filing | `/customer/home`, `/customer/vehicles`, `/customer/profile`, `/report-breakdown`, `/customer/track/[id]` |
| **Mechanic (`MECHANIC`)** | Availability beacon (`AVAILABLE`/`OFFLINE`), radius perimeter control, live GPS location ping, inbound radar dispatch claims, diagnostic quotations, 9-state FSM updates, earnings ledger, 3D Hologram terminal | `/mechanic/home`, `/mechanic/overview`, `/mechanic/portal`, `/mechanic/profile` |
| **Administrator (`ADMIN`)** | Technician credential verification queue, dispute resolution console, authentic live PostgreSQL fleet telemetry charts, tamper-evident `AuditLog` inspection | `/admin/dashboard` |

---

## 5. Technology Stack

| Layer | Technologies |
| :--- | :--- |
| **Frontend** | Next.js `14.2.3` (App Router), React `18.3.1`, TypeScript `5.4.5`, Tailwind CSS `3.4.3`, Framer Motion, Recharts, Lucide Icons |
| **3D Graphics** | Three.js `0.165.0`, `@react-three/fiber` `8.17.10`, `@react-three/drei` `9.122.0`, local Draco WASM |
| **Mapping** | Leaflet `1.9.4`, `react-leaflet` `4.2.1`, OpenStreetMap raster tiles |
| **Backend** | NestJS `10.3.8`, Node.js, Swagger/OpenAPI 3.0 (`@nestjs/swagger`), Socket.IO `4.7.5`, Multer |
| **Database** | PostgreSQL 16 (Docker / native / cloud), Prisma ORM `5.14.0` (15 models, 9 enums) |
| **Security** | `bcryptjs` (12 salt rounds), Passport JWT (15m access + 7d rotating SHA-256 HttpOnly refresh cookie), RBAC `RolesGuard`, `ValidationPipe` |
| **Testing** | Jest `29.7.0`, Supertest `7.0.0`, Playwright `1.65.1` |

---

## 6. Architecture Overview

![VBRS System Architecture](assets/diagrams/architecture_overview.svg)

See detailed architectural specifications, UML diagrams (Use Case, Activity, Sequence, Class, State Machine), and relational ER diagrams inside [documentation/System_Architecture.md](documentation/System_Architecture.md) and [documentation/Database_Design.md](documentation/Database_Design.md).

---

## 7. Repository Folder Structure

```text
VBRS/
├── README.md                                 # Project overview & setup guide
├── .gitignore                                # Node, Next.js, Prisma, env, backup & OS exclusions
├── LICENSE                                   # MIT License + CC-BY 4.0 3D asset attribution
├── .env.example                              # Sanitized root environment variable template
├── docker-compose.yml                        # Parameterized PostgreSQL 16 local container setup
├── package.json                              # Monorepo helper scripts
│
├── documentation/                            # University PBL academic deliverables
│   ├── Project_Report.pdf                    # Typeset A4 final project report (PDF)
│   ├── Project_Report.docx                   # Editable Word final project report (DOCX)
│   ├── Project_Report.md                     # Unified report Markdown source
│   ├── Software_Requirements_Specification.md
│   ├── System_Architecture.md
│   ├── Database_Design.md
│   ├── API_Documentation.md
│   ├── Testing_and_Verification.md
│   └── Screenshots/                          # Genuine Playwright-captured UI screenshots
│
├── presentation/
│   └── VBRS_Project_Presentation.pptx        # 14-slide 16:9 widescreen PBL deck
│
├── frontend/                                 # Next.js 14 + Three.js + Leaflet client app
│   ├── README.md
│   ├── .env.example
│   ├── public/                               # Local car.glb, Draco decoders & images
│   ├── src/                                  # App Router pages, 3D viewers, maps & context
│   └── test/                                 # Playwright E2E regression suites
│
├── backend/                                  # NestJS 10 + Prisma + Socket.IO server
│   ├── README.md
│   ├── .env.example
│   ├── prisma/
│   │   ├── schema.prisma                     # 15 models & 9 enumerations
│   │   ├── migrations/                       # Versioned SQL DDL migrations
│   │   └── seed.ts                           # Local development baseline seeder
│   ├── src/                                  # 10 NestJS domain modules & security guards
│   └── test/                                 # 11 Jest E2E suites + unit specs
│
├── assets/
│   ├── diagrams/                             # 7 vectorized SVG UML & system diagrams
│   ├── images/                               # Project showcase renders
│   └── logos/                                # Official VBRS SVG branding assets
│
└── source-code/                              # Curated reference documentation
    ├── Important_Code_Snippets.md            # Core algorithms (Haversine, JWT, FSM, 3D shaders)
    └── API_Examples.md                       # Verified curl & JSON endpoint examples
```

---

## 8. Installation, Environment Setup & Startup Instructions

### Prerequisites
- **Node.js** `v20+` (or `v24 LTS`) & `npm` `v10+`
- **PostgreSQL 16** (local service, WSL2, or Docker Desktop)

### Step 1: Configure Environment Files (`.env.example` Templates)
```bash
cp .env.example .env
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
```
Update `DB_PASSWORD`, `DATABASE_URL`, `JWT_ACCESS_SECRET`, and `JWT_REFRESH_SECRET` in `.env` and `backend/.env` with strong local credentials (never commit `.env` files to Git).
Generate secure random secrets quickly via Node.js:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### Step 2: Initialize PostgreSQL & Run Prisma Migrations
If using Docker Compose (reads variables from root `.env`):
```bash
docker compose up -d postgres
```
Then set up Prisma client, migrations, and optional local demo seed data:
```bash
cd backend
npm install
npx prisma generate
npx prisma migrate deploy
npx ts-node prisma/seed.ts
```

### Step 3: Build & Start Backend (`http://localhost:4000`)
```bash
cd backend
npm run build
node dist/main.js
```
- **Swagger OpenAPI Sandbox:** `http://localhost:4000/api/docs`
- **System Health Endpoint:** `http://localhost:4000/api/health`

### Step 4: Build & Start Frontend (`http://localhost:3000`)
```bash
cd frontend
npm install
npm run build
npm run start
```
Open `http://localhost:3000` in Google Chrome / Edge / Firefox with WebGL 2.0 enabled.

---

## 9. Application Screenshots

| Public Landing Gateways | Customer Workspace |
| :---: | :---: |
| ![Public Landing](documentation/Screenshots/screenshot-landing-gateways.png) | ![Customer Home](documentation/Screenshots/screenshot-customer-original-3d.png) |
| **Mechanic Interactive 3D Hologram** | **Exploded CAD Subsystem Mode** |
| ![Mechanic Overview](documentation/Screenshots/screenshot-mechanic-overview-hologram.png) | ![3D Exploded Mode](documentation/Screenshots/screenshot-3d-exploded.png) |
| **Admin Real SQL Telemetry** | **Mobile Breakdown Intake** |
| ![Admin Dashboard](documentation/Screenshots/screenshot-admin-clean-fleet-metrics.png) | ![Mobile Intake](documentation/Screenshots/screenshot-mobile-intake.png) |

---

## 10. API Documentation & Automated Verification

- **API Specifications:** [documentation/API_Documentation.md](documentation/API_Documentation.md) & [source-code/API_Examples.md](source-code/API_Examples.md)
- **Testing & Audit Scorecard:** [documentation/Testing_and_Verification.md](documentation/Testing_and_Verification.md)
  - **Backend Jest Suite:** `171 / 171 passed` (`npx jest --config ./test/jest-e2e.json --runInBand` + unit specs)
  - **Frontend Playwright E2E:** Verified across Mobile (`390px`), Tablet (`768px`), Standard Desktop (`1440px`), and Wide Desktop (`1744px`).

---

## 11. Contributors & Academic Attribution

- **Institution:** Vasireddy Venkatadri International Technological University (VVITU)
- **Department:** Computer Science and Engineering (Artificial Intelligence & Machine Learning)
- **Subject:** Software Engineering – ABL / PBL Project (`2026–2027`)
- **Faculty Project Guide:** **Dr. Firoz**, Ph.D.
- **Project Team:**
 1. **Shaik Sahid** (`2025DAMBT11458`)
  2. **Shaik Sahana** (`2025DAMBT11457`)
  3. **Sajja niskala** (`2025DAMBT11456`)
  4. **Saikam Venkata Phanindra Reddy** (`2025DAMBT11455`)
  5. **Sai Dinesh Sakhamuri** (`2025DAMBT11454`)
---

## 12. License

Distributed under the **MIT License**. See [`LICENSE`](LICENSE) and [`frontend/public/models/LICENSE.md`](frontend/public/models/LICENSE.md) for full open-source and 3D model attribution terms.
