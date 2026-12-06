# VEHICLE BREAKDOWN REPORTING SYSTEM (VBRS)
### Comprehensive Software Engineering PBL Final Project Report
**Institution:** Vasireddy Venkatadri International Technological University (VVITU)  
**Department:** Department of Computer Science and Engineering (Artificial Intelligence & Machine Learning)  
**Subject:** Software Engineering – ABL / PBL Project  
**Academic Year:** 2026–2027  

---

### Faculty Project Guide:
**Dr. Firoz**, Ph.D.  
Department of Computer Science and Engineering (AI & ML)  
Vasireddy Venkatadri International Technological University  

### Project Team Members:
1. **Sajja Niskala** — Reg. No: 23BQ1A4248
2. **Shaik Sahana** — Reg. No: 23BQ1A4251
3. **Sai Dinesh Sakhamuri** — Reg. No: 23BQ1A4249
4. **Shaik Sahid** — Reg. No: 23BQ1A4253 (Lead Full-Stack & 3D Systems Architect)
5. **Saikam Venkata Phanindra Reddy** — Reg. No: 23BQ1A4250

---

## CERTIFICATE OF APPROVAL

This is to certify that the project entitled **"VEHICLE BREAKDOWN REPORTING SYSTEM (VBRS)"** is a bona fide record of the software engineering work carried out by **Sajja Niskala (23BQ1A4248), Shaik Sahana (23BQ1A4251), Sai Dinesh Sakhamuri (23BQ1A4249), Shaik Sahid (23BQ1A4253), and Saikam Venkata Phanindra Reddy (23BQ1A4250)**, students of B.Tech in the Department of Computer Science and Engineering (Artificial Intelligence & Machine Learning) at **Vasireddy Venkatadri International Technological University (VVITU)** during the academic year **2026–2027**, in partial fulfillment of the requirements for the **Software Engineering – ABL / PBL Project**.

The results documented in this report are verified directly against the implemented Next.js 14, NestJS 10, PostgreSQL 16, Prisma ORM, and Three.js codebase, including **171 automated Jest backend tests** and **15+ Playwright browser end-to-end verification suites**.

<br><br>
<table width="100%" style="border:none; margin-top:40px;">
  <tr>
    <td align="left" style="border:none;">
      ___________________________<br>
      <b>Dr. Firoz</b><br>
      Project Guide &amp; Faculty Mentor<br>
      Dept. of CSE (AI &amp; ML), VVITU
    </td>
    <td align="center" style="border:none;">
      ___________________________<br>
      <b>Head of Department</b><br>
      Dept. of CSE (AI &amp; ML)<br>
      VVITU
    </td>
    <td align="right" style="border:none;">
      ___________________________<br>
      <b>External Examiner</b><br>
      Board of Examiners<br>
      VVITU
    </td>
  </tr>
</table>

---

## DECLARATION

We hereby declare that the project report entitled **"VEHICLE BREAKDOWN REPORTING SYSTEM (VBRS)"** submitted to the Department of Computer Science and Engineering (Artificial Intelligence & Machine Learning), **Vasireddy Venkatadri International Technological University (VVITU)**, is an authentic record of our own design and engineering work executed under the mentorship of **Dr. Firoz**.

We affirm that:
1. All system descriptions, database entities, API routes, and 3D WebGL inspection capabilities documented herein match the verified source implementation in the repository.
2. Zero synthetic metrics, fabricated test counts, or commercial cloud secrets are included in this submission.
3. All third-party open-source assets and 3D vehicle geometries are properly attributed under their respective MIT and Creative Commons (CC-BY 4.0) licenses.

**Date:** December 2026  
**Place:** Guntur / Nambur, Andhra Pradesh  

---

## ACKNOWLEDGEMENT

We extend our sincere gratitude to our project guide, **Dr. Firoz**, Department of Computer Science and Engineering (AI & ML), **Vasireddy Venkatadri International Technological University (VVITU)**, for his continual technical mentorship, constructive reviews, and encouragement throughout every phase of the software engineering lifecycle.

We thank the **Head of the Department of CSE (AI & ML)** and the management of **VVITU** for providing laboratory compute infrastructure and academic support, as well as our peers and families for their encouragement.

---

## ABSTRACT

Roadside vehicle breakdowns on highways and urban corridors present acute safety hazards, high dispatch latency, and price opacity. Conventional rescue workflows depend on manual telephone hotlines, imprecise verbal landmarks, unverified contractors, and blind dispatch assignments that lack real-time coordination or preliminary mechanical triage.

The **Vehicle Breakdown Reporting System (VBRS)** solves these operational bottlenecks through a full-stack, zero-budget ($0.00 Free and Open-Source Software) distributed spatial dispatch and diagnostics platform. Architected as a decoupled 3-tier system uniting **Next.js 14 (React 18)** on the client tier, **NestJS 10** on the modular application tier, and **PostgreSQL 16 via Prisma ORM 5.14** across 15 relational models on the persistence tier, VBRS provides real-time coordination across Customers, Certified Mechanics, and Administrators.

Key engineering contributions include:
1. **Zero-Budget Spatial Discovery:** Native TypeScript Great-Circle **Haversine** proximity matching paired with **Leaflet.js / OpenStreetMap** cartography, HTML5 Geolocation, coordinate privacy fuzzing (~1.1 km resolution until assignment), and local 5 MB Multer photographic evidence uploads.
2. **Atomic Concurrency & Real-Time Telemetry:** A strictly validated **9-state Service Request Finite State Machine** (`SUBMITTED -> SEARCHING -> ASSIGNED -> ACCEPTED -> EN_ROUTE -> ARRIVED -> IN_PROGRESS -> COMPLETED / CANCELLED`) protected by PostgreSQL `$transaction` locking (`409 Conflict` race-condition protection) and room-isolated **Socket.IO** GPS coordinate streaming.
3. **Interactive 3D Automotive Hologram CAD Digital Twin:** Hardware-accelerated Three.js / React Three Fiber visualization isolated exclusively inside Mechanic Overview and Workshop (`MechanicHologramViewer`), featuring **8 selectable automotive subsystems**, unrestricted 360° horizontal and 0 to π vertical orbit, X-Ray/Exploded/Isolated modes, and SAE DTC fault tables—while preserving the classic PBR clearcoat vehicle model (`OriginalVehicleViewer`) on Public, Customer, and Admin experiences.
4. **Trust, Expert Diagnostics & Governance:** SAE J1979-inspired rule-based diagnostic evaluator handling high-voltage EV/Hybrid and thermal coolant safety hazards, Bayesian-damped technician reputation scoring, credential vetting, dispute adjudication, and immutable audit logging verified by **171 automated Jest backend tests** and **15+ Playwright browser automation suites**.

---

## TABLE OF CONTENTS

- **Preliminary Pages:** Cover, Certificate, Declaration, Acknowledgement, Abstract, TOC, List of Figures & Abbreviations
- **Section 1:** Project Introduction & Motivation
- **Section 2:** Problem Statement
- **Section 3:** Existing System & Limitations
- **Section 4:** Proposed System & Zero-Budget ($0.00 FOSS) Paradigm
- **Section 5:** Project Objectives
- **Section 6:** Scope of the Project & Stakeholder Analysis
- **Section 7:** Functional Requirements
- **Section 8:** Non-Functional Requirements
- **Section 9:** Technology Stack
- **Section 10:** System Architecture
- **Section 11:** UML Use Case Diagram
- **Section 12:** Activity Diagram
- **Section 13:** Sequence Diagram
- **Section 14:** Entity-Relationship Diagram (ERD), Class Diagram & Finite State Machine
- **Section 15:** Database Design & Data Integrity Audit
- **Section 16:** Module Descriptions & Implementation Details
- **Section 17:** REST API & WebSocket Protocol Documentation
- **Section 18:** Application User Interface & Genuine Screenshots
- **Section 19:** Testing, Security Audit & Verification Results
- **Section 20:** Future Enhancements
- **Section 21:** Conclusion
- **Section 22:** References

---

## LIST OF FIGURES & ABBREVIATIONS

- **Figure 1:** VBRS Zero-Budget 3-Tier System Architecture (`../assets/diagrams/architecture_overview.svg`)
- **Figure 2:** UML Use Case Diagram across Customer, Mechanic & Admin Actors (`../assets/diagrams/use_case_diagram.svg`)
- **Figure 3:** End-to-End Dispatch & Repair Swimlane Activity Diagram (`../assets/diagrams/activity_diagram.svg`)
- **Figure 4:** Temporal Dispatch & Socket.IO Telemetry Sequence Diagram (`../assets/diagrams/sequence_diagram.svg`)
- **Figure 5:** 15-Model PostgreSQL Entity-Relationship Diagram (`../assets/diagrams/er_diagram.svg`)
- **Figure 6:** NestJS Controllers, Services, Guards & Gateway Class Diagram (`../assets/diagrams/class_diagram.svg`)
- **Figure 7:** 9-State Service Request Finite State Machine (`../assets/diagrams/state_diagram.svg`)
- **Figures 8–18:** Genuine Application Screenshots Captured via Playwright (`Screenshots/*.png`)

| Abbreviation | Full Form | Abbreviation | Full Form |
| :--- | :--- | :--- | :--- |
| **VBRS** | Vehicle Breakdown Reporting System | **FSM** | Finite State Machine |
| **SRS** | Software Requirements Specification | **ERD** | Entity-Relationship Diagram |
| **FOSS** | Free and Open-Source Software | **ORM** | Object-Relational Mapping |
| **RBAC** | Role-Based Access Control | **DTC** | Diagnostic Trouble Code (SAE J1979) |
| **JWT** | JSON Web Token | **R3F / GLB** | React Three Fiber / Binary GLTF |
| **IDOR** | Insecure Direct Object Reference | **OSM** | OpenStreetMap |

---

# SECTION 1 — PROJECT INTRODUCTION

Automotive mobility underpins daily commuting, urban commerce, and intercity logistics. Yet unexpected vehicular breakdowns—ranging from starter battery exhaustion and flat tyres to overheating coolants and high-voltage EV powertrain faults—remain an acute disruption. When immobilized on unfamiliar arterial highways, stranded motorists encounter personal safety risks, extreme logistical confusion, and uncoordinated roadside rescue response times.

The **Vehicle Breakdown Reporting System (VBRS)** is an enterprise-grade, distributed web platform engineered to transform emergency roadside rescue into an automated, deterministic spatial workflow connecting **Stranded Motorists (`CUSTOMER`)**, **Certified Field Mechanics (`MECHANIC`)**, and **Platform Administrators (`ADMIN`)**. Guided by academic software engineering methodologies preserved from the baseline Software Requirements Specification (`Vehicle_Breakdown_Reporting_System_Final_SRS-1.pdf`), VBRS delivers 60-second GPS breakdown intake, Great-Circle Haversine proximity matching, real-time Socket.IO responder tracking, an interactive 3D automotive CAD hologram for workshop diagnostics, and transparent database-backed governance.

# SECTION 2 — PROBLEM STATEMENT

From the baseline Software Requirements Specification, legacy roadside rescue workflows exhibit five systemic failures:
1. **Spatial Ambiguity on Highways:** Distressed callers struggle to articulate accurate landmarks via telephone calls, prolonging search latency and frequently sending responders to the wrong highway direction.
2. **Inaccurate Verbal Fault Triage:** Non-technical drivers misidentify mechanical symptoms (e.g., confusing alternator failure with starter damage or high-voltage EV faults), causing responders to arrive without the required tooling or flatbed recovery rigs.
3. **Dispatch Race Conditions & Double-Booking:** Uncoordinated contractor broadcasts allow multiple mechanics to pursue the same breakdown or abandon tickets without deterministic locking.
4. **Price Opacity & Unverified Operators:** Stranded drivers lack upfront visibility into technician credentials, verified customer ratings, and itemized parts/labor quotations.
5. **Absence of Governance & Auditability:** Emergency interactions lack tamper-evident status timelines, photographic evidence vaults, and administrative dispute adjudication.

# SECTION 3 — EXISTING SYSTEM & LIMITATIONS

Prevailing solutions include telephone automobile clubs, ad-hoc search engine workshop listings, and basic towing hail apps. Their principal limitations are:
- **High Dispatch Latency:** Call-center triage queues and manual contractor callbacks average 45–60 minutes before responder dispatch confirmation.
- **Commercial API Lock-In:** Standard dispatch prototypes rely heavily on paid Google Maps, Mapbox, Pusher, and AWS S3 subscriptions, raising recurring operational overhead.
- **Zero Mechanical Inspection Aid:** Existing platforms capture only freeform text, offering technicians no subsystem CAD visualization or preliminary rule-based safety warnings prior to travel.
- **Lack of Concurrency Guarantees:** Manual dispatch sheets permit overlapping claims without atomic database transaction locks.

# SECTION 4 — PROPOSED SYSTEM & ZERO-BUDGET ($0.00) PARADIGM

VBRS replaces legacy telephone dispatch with a modern, self-hosted Web platform adhering to a strict **$0.00 Zero-Budget FOSS Mandate**:
- **OpenStreetMap + Leaflet** replaces commercial mapping APIs for interactive GPS pinpointing and fallback offline grid rendering.
- **Native TypeScript Haversine Engine** replaces external distance matrix APIs, computing spherical earth distances in memory in under 15 ms.
- **Self-Hosted Socket.IO** on NestJS delivers sub-500ms room-isolated GPS telemetry without commercial pub/sub fees.
- **Local Disk Storage via Multer** with UUID v4 filename hashing, 5 MB payload limits, MIME whitelisting, and path-traversal isolation replaces external cloud buckets.
- **Three.js + React Three Fiber + Draco WASM** serves the locally licensed 3D vehicle asset (`car.glb`) and 8 selectable automotive subsystems completely offline.

# SECTION 5 — PROJECT OBJECTIVES

1. Provide 60-second customer emergency intake integrating registered vehicle selection, GPS geolocation with manual Leaflet pin fallback, and damage photography.
2. Deliver deterministic geospatial discovery matching available, administratively verified mechanics via Great-Circle Haversine math within configurable operating radii (10–100 km).
3. Eliminate double-booking races via ACID PostgreSQL transactions returning atomic `409 Conflict` feedback and optimistic UI rollback.
4. Implement an interactive 3D Automotive Hologram CAD Digital Twin inside the Mechanic workspace featuring 8 individually selectable subsystems, unrestricted 360° free orbit, 4 visualization modes, and SAE DTC diagnostics while strictly keeping Public/Customer/Admin views isolated on the classic PBR vehicle viewer.
5. Maintain strict Role-Based Access Control (RBAC), OWASP Top 10 defenses, Bayesian-damped mechanic reputation scoring, and 100% authentic PostgreSQL analytics with zero fake data.

# SECTION 6 — SCOPE OF THE PROJECT & STAKEHOLDER MATRIX

| Stakeholder | Operational Capabilities & Responsibilities | Primary Application Routes |
| :--- | :--- | :--- |
| **Customer (`CUSTOMER`)** | Registration/login, digital vehicle garage CRUD, saved dispatch bookmarks, breakdown reporting with triage, live Socket.IO tracking, Bayesian reviews, dispute filing | `/customer/home`, `/customer/vehicles`, `/customer/profile`, `/report-breakdown`, `/customer/track/[id]` |
| **Mechanic (`MECHANIC`)** | Workshop profile & license governance, availability toggle (`AVAILABLE`/`OFFLINE`), operating radius & GPS beacon, inbound radar, atomic claim, 9-state FSM updates, quotes, 3D hologram CAD diagnostics | `/mechanic/home`, `/mechanic/overview`, `/mechanic/portal`, `/mechanic/profile` |
| **Administrator (`ADMIN`)** | Trade license verification queue (`APPROVED`/`REJECTED`), dispute investigation desk, real PostgreSQL SQL analytics charts, immutable `AuditLog` explorer | `/admin/dashboard` |

# SECTION 7 — FUNCTIONAL REQUIREMENTS

1. **`FR-AUTH` (Identity & Role Separation):** Bcrypt password hashing (12 salt rounds), HMAC-SHA256 JWT access tokens (15m), SHA-256 rotating refresh cookies (7d) with reuse revocation, and role guards across all controllers and frontend layouts.
2. **`FR-VEH` & `FR-CUST` (Fleet Garage & Bookmarks):** Multi-vehicle management (make, model, year, plate, VIN, color, powertrain, primary flag) and labeled saved GPS addresses.
3. **`FR-BDR` (Breakdown Reporting & Photo Vault):** Categorization across 10 `BreakdownCategory` enums, 3 severity levels (`LOW`, `MEDIUM`, `CRITICAL`), up to 5 validated images (≤ 5 MB), and automated rule-based triage.
4. **`FR-MEC` & `FR-MATCH` (Beacon & Proximity Engine):** Live location updating, availability toggling, Haversine filtering, 2-decimal (~1.1 km) privacy fuzzing before dispatch claim, and atomic claim locking.
5. **`FR-REQ` (Service Lifecycle & Live Telemetry):** Strictly ordered transitions across `SUBMITTED -> SEARCHING -> ASSIGNED -> ACCEPTED -> EN_ROUTE -> ARRIVED -> IN_PROGRESS -> COMPLETED / CANCELLED` recorded in `ServiceStatusHistory` and broadcast over `EventsGateway`.
6. **`FR-3D` (Role-Isolated 3D CAD Hologram):** 8 selectable subsystems (`engine`, `battery`, `transmission`, `brakes`, `wheels`, `suspension`, `cooling`, `electrical`), `standard`/`xray`/`exploded`/`isolated` render modes, unrestricted orbit controls, and SAE DTC specifications.
7. **`FR-DIAG`, `FR-REV`, `FR-ADM` (Expert Diagnostics, Bayesian Trust & Governance):** Preliminary fault hypotheses with high-voltage EV / scalding coolant warnings, verified customer reviews, Bayesian weighted rating recalculation, complaint adjudication, and real SQL analytics.

# SECTION 8 — NON-FUNCTIONAL REQUIREMENTS

- **Performance:** Backend API queries < 300 ms (95th percentile); `/api/health` DB ping verified at ~4 ms; Haversine matching across candidate locations < 15 ms; WebGL 3D scene rendering at 55–60 FPS with 68% payload compression via Draco WASM.
- **Security (OWASP Top 10):** Zero hardcoded secrets in source control; SQL injection prevented by Prisma prepared queries & tagged `$queryRaw`; mass assignment neutralized via NestJS `ValidationPipe({ whitelist: true, forbidNonWhitelisted: true })`; strict security headers (`X-Frame-Options: DENY`, `X-Content-Type-Options: nosniff`, `X-XSS-Protection`, `Referrer-Policy`); horizontal IDOR ownership verification on every route.
- **Reliability & Data Integrity:** Transactional PostgreSQL ACID mutations; zero synthetic records or hardcoded dashboard fallbacks in production analytics.
- **Responsiveness:** Verified zero horizontal scroll across Mobile (`390px`), Tablet (`768px`), Standard Desktop (`1440px`), and Wide Desktop (`1744px`).

# SECTION 9 — TECHNOLOGY STACK

All technologies listed below were verified directly in `package.json`, `backend/package.json`, `frontend/package.json`, and `backend/prisma/schema.prisma`:

| Architectural Tier | Verified Technologies & Versions | Purpose in VBRS |
| :--- | :--- | :--- |
| **Frontend Framework** | Next.js `14.2.3` (App Router), React `18.3.1`, TypeScript `5.4.5` | SSR shells, client hydration, strict role-gated portal routing |
| **Styling & Motion** | Tailwind CSS `3.4.3`, Lucide React `0.378.0`, Framer Motion `11.2.6`, Recharts `2.12.7` | Architectural Cinema design system & real-time admin analytics |
| **3D WebGL Engine** | Three.js `0.165.0`, `@react-three/fiber` `8.17.10`, `@react-three/drei` `9.122.0`, Draco WASM | Dual clearcoat & CAD X-Ray automotive hologram viewer |
| **Geospatial Mapping** | Leaflet `1.9.4`, `react-leaflet` `4.2.1`, OpenStreetMap Raster Tiles | Zero-cost interactive pin-drop & responder tracking map |
| **Backend Core** | NestJS `10.3.8`, Node.js, Swagger/OpenAPI `7.3.1`, Socket.IO `4.7.5` | Modular monolith API gateway, OpenAPI docs, real-time rooms |
| **Database & ORM** | PostgreSQL 16 (Docker / WSL2 / Cloud), Prisma ORM `5.14.0` | ACID persistence across 15 relational models & 9 enums |
| **Auth & Security** | `passport-jwt` `4.0.1`, `@nestjs/jwt` `10.2.0`, `bcryptjs` `3.0.3`, `class-validator` `0.14.1` | 12-round password hashing, rotating tokens, DTO validation |
| **Testing Toolchain** | Jest `29.7.0`, Supertest `7.0.0`, Playwright `1.65.1` | 171 backend tests + 15+ cross-viewport Chromium E2E suites |

---

# SECTION 10 — SYSTEM ARCHITECTURE

![Figure 1: VBRS System Architecture](../assets/diagrams/architecture_overview.svg)  
*Figure 1: VBRS Zero-Budget ($0.00) 3-Tier Modular Monolith Architecture.*

VBRS cleanly separates responsibilities:
- **Presentation Tier (`frontend/`):** Isolates customer, mechanic, and admin workflows with client-side Leaflet maps, WebGL canvases, and `Socket.IO` room subscribers.
- **Application Tier (`backend/`):** Organizes business rules into 10 NestJS feature modules guarded globally by `JwtAuthGuard`, `RolesGuard`, `ValidationPipe`, and OWASP HTTP response headers.
- **Persistence Tier:** Enforces referential integrity across 15 PostgreSQL tables while keeping uploaded damage photographs sandboxed on local disk inside `uploads/breakdowns/`.

# SECTION 11 — USE CASE DIAGRAM

![Figure 2: VBRS UML Use Case Diagram](../assets/diagrams/use_case_diagram.svg)  
*Figure 2: UML Use Case Diagram depicting Customer, Mechanic, and Administrator interactions.*

# SECTION 12 — ACTIVITY DIAGRAM

![Figure 3: End-to-End Breakdown Dispatch Activity Diagram](../assets/diagrams/activity_diagram.svg)  
*Figure 3: Swimlane Activity Diagram from roadside breakdown reporting to Bayesian review completion.*

# SECTION 13 — SEQUENCE DIAGRAM

![Figure 4: Emergency Dispatch Sequence Diagram](../assets/diagrams/sequence_diagram.svg)  
*Figure 4: Temporal Sequence Diagram detailing HTTP intake, atomic dispatch locking, and Socket.IO telemetry.*

# SECTION 14 — ER DIAGRAM, CLASS DIAGRAM & FINITE STATE MACHINE

### 14.1 Relational Entity-Relationship Diagram (15 Prisma Models)
![Figure 5: PostgreSQL 15-Model ER Diagram](../assets/diagrams/er_diagram.svg)  
*Figure 5: Normalized Entity-Relationship Diagram of all 15 PostgreSQL models and 9 enumerations.*

### 14.2 NestJS Modular Class Architecture
![Figure 6: NestJS Class Diagram](../assets/diagrams/class_diagram.svg)  
*Figure 6: NestJS Controllers, Services, Guards, Socket.IO Gateway, and Prisma Provider class model.*

### 14.3 Service Request 9-State Finite State Machine
![Figure 7: Service Request 9-State Finite State Machine](../assets/diagrams/state_diagram.svg)  
*Figure 7: Deterministic 9-state Finite State Machine enforced by `ServiceRequestsService`.*

---

# SECTION 15 — DATABASE DESIGN & DATA INTEGRITY AUDIT

The PostgreSQL schema in `backend/prisma/schema.prisma` contains **15 normalized models**, **9 enumerations**, UUID v4 primary keys, B-tree indexes, and strict foreign key cascades (`Cascade` for owned entities like `Vehicle`, `RefreshToken`, `SavedAddress`, `ReportImage`; `SetNull` on `AuditLog.userId` and `ServiceStatusHistory.changedById` to preserve historical audit trails). Three migrations (`init`, `add_saved_addresses_and_mechanic_fields`, `add_diagnostic_quote`) maintain schema parity.

### Transactional Synthetic Purge & Real Database Integrity Audit
During final hardening (`backend/scripts/purge-synthetic-data.ts`), 244 confirmed automated test accounts and test fixtures were removed inside a single PostgreSQL ACID transaction (`prisma.$transaction`), and fallback heuristic constants (`|| 3.2`, `|| 24.5`) were completely removed from `AdminService`:

| PostgreSQL Model | Pre-Purge Rows | Purged Test Rows | Post-Purge Authentic Rows | Integrity Status |
| :--- | :---: | :---: | :---: | :--- |
| `User` | 250 | 244 | **6** | 0 orphan links |
| `MechanicProfile` | 83 | 81 | **2** | 0 orphan links |
| `Vehicle` | 37 | 33 | **4** | 0 orphan links |
| `BreakdownReport` | 183 | 151 | **32** | 0 orphan links |
| `ServiceRequest` | 183 | 151 | **32** | 0 orphan links |
| `Complaint` | 7 | 7 | **0** (Clean empty state) | 0 orphan links |
| `Review` | 11 | 8 | **3** | 0 orphan links |
| `AuditLog` | 1,036 | 665 | **371** | Immutable audit preserved |
| `RefreshToken` | 533 | 334 | **199** | 0 orphan links |
| `MechanicLocation` | 83 | 81 | **2** | 0 orphan links |
| `SavedAddress` | 2 | 0 | **2** | 100% preserved |

# SECTION 16 — MODULE DESCRIPTIONS & IMPLEMENTATION DETAILS

1. **AuthModule (`auth.controller.ts`, `auth.service.ts`, `jwt.strategy.ts`):** Handles customer/mechanic registration, bcrypt-12 hashing, 15m JWT access issuance, 7d SHA-256 refresh token rotation inside HttpOnly cookies, reuse detection, and mandatory fail-closed `JWT_ACCESS_SECRET` configuration.
2. **Customer & Vehicles Modules (`customer.controller.ts`, `vehicles.controller.ts`):** Manages customer vehicle garages, primary vehicle assignment, overview aggregations, and saved dispatch address bookmarks.
3. **Breakdowns & Upload Module (`breakdowns.controller.ts`, `breakdowns.service.ts`, `breakdown-triage.service.ts`):** Coordinates multipart uploads (up to 5 photos, 5 MB limit, UUID names), safe disk serving (`/api/breakdowns/images/:filename`), automatic rule triage, and atomic creation of `BreakdownReport` + `ServiceRequest`.
4. **Haversine Proximity & Mechanics Module (`mechanics.controller.ts`, `mechanics.service.ts`, `haversine.ts`):** Evaluates Great-Circle distances (`d = 2R · atan2(√a, √(1-a))`, Earth radius `R = 6,371 km`), fuzzes public coordinates to 2 decimal places (~1.1 km) for privacy, manages availability beacons & service radius, computes SQL earnings, and handles atomic `acceptDispatch()` transactions yielding HTTP `409 Conflict` under contention.
5. **Service Lifecycle & EventsGateway (`service-requests.controller.ts`, `service-requests.service.ts`, `events.gateway.ts`):** Enforces valid state transitions across 9 states (`VALID_TRANSITIONS`), logs history timestamps, records diagnostic/labor/parts quotes, and broadcasts updates over isolated `request:{id}` Socket.IO rooms.
6. **Rule-Based Expert Diagnostic Engine (`diagnostics.controller.ts`, `diagnostics.service.ts`):** Evaluates powertrain (`ELECTRIC`, `HYBRID`, `PETROL`, `DIESEL`, `CNG`), roadway hazards (`HIGHWAY_SHOULDER`, `TRAFFIC_LANE`), warning lights, and symptom keywords to produce towing mandates and critical life-safety warnings (400V–800V DC isolation & scalding coolant cautions).
7. **Reviews & Bayesian Reputation Module (`reviews.controller.ts`, `reviews.service.ts`):** Computes damped technician scores via **`S = (v / (v + m)) · R + (m / (v + m)) · C`** (with threshold `m = 5`), preventing single-rating distortion.
8. **Admin Command Center & Audits (`admin.controller.ts`, `complaints.controller.ts`, `admin.service.ts`):** Powers trade license approval/rejection, dispute moderation, real SQL operational KPIs via Prisma `$queryRaw`, and searchable security audit logs.
9. **Interactive 3D Automotive Hologram & Component Isolation (`OriginalVehicleViewer` & `MechanicHologramViewer`):** Uses Three.js, React Three Fiber, `@react-three/drei`, and local Draco WASM (`car.glb`) to provide a clean classic PBR vehicle showcase for public/customer/admin views while isolating the 8-subsystem CAD Hologram (unrestricted 360° & 0 to π orbit, X-Ray, Exploded View, Subsystem Isolation, SAE DTC codes) exclusively to Mechanic Overview & Workshop.

# SECTION 17 — REST API & WEBSOCKET DOCUMENTATION

Please see the full endpoint tables and DTO specifications in [API_Documentation.md](API_Documentation.md) and real request/response payloads in [../source-code/API_Examples.md](../source-code/API_Examples.md). All 10 backend controllers expose interactive Swagger OpenAPI 3.0 documentation at `/api/docs`.

---

# SECTION 18 — APPLICATION USER INTERFACE & GENUINE SCREENSHOTS

All visuals below are authentic Playwright captures of the running Next.js 14 application:

![Figure 8: Public Landing Original 3D Hero](Screenshots/screenshot-public-landing-original-3d.png)  
*Figure 8: Public Landing Page showcasing the Architectural Cinema hero and isolated `OriginalVehicleViewer` PBR 3D car model.*

![Figure 9: Public Portal Gateways](Screenshots/screenshot-landing-gateways.png)  
*Figure 9: Dual Public Portal Gateways separating Customer Emergency Access from Certified Mechanic Terminal entry.*

![Figure 10: Customer Portal Workspace](Screenshots/screenshot-customer-original-3d.png)  
*Figure 10: Customer Dashboard (`OriginalVehicleViewer` preserved alongside garage fleet and saved dispatch controls).*

![Figure 11: Mechanic Overview Interactive 3D Hologram](Screenshots/screenshot-mechanic-overview-hologram.png)  
*Figure 11: Mechanic Overview Homepage embedding `MechanicHologramViewer` in the right hero stage.*

![Figure 12: Mechanic Workshop 3D Inspection Terminal](Screenshots/screenshot-mechanic-workshop-terminal.png)  
*Figure 12: Full 2-Column Mechanic Workshop CAD Inspection Terminal displaying selectable automotive subsystems and SAE DTC tables.*

![Figure 13: 3D Automotive Hologram X-Ray Mode](Screenshots/screenshot-3d-hologram.png)  
*Figure 13: Interactive 3D Automotive Hologram in X-Ray mode highlighting mechanical subsystems.*

![Figure 14: Exploded-View CAD Disassembly](Screenshots/screenshot-3d-exploded.png)  
*Figure 14: Exploded-view mode separating Engine, Battery, Transmission, Brakes, Wheels, Suspension, Cooling, and Electrical assemblies.*

![Figure 15: Unrestricted Underbody Free-Orbit Inspection](Screenshots/screenshot-free-orbit-underbody.png)  
*Figure 15: Full polar orbit (0 to π) enabling underbody mechanical inspection inside the Mechanic workspace.*

![Figure 16: Admin Control Desk Authentic SQL Metrics](Screenshots/screenshot-admin-clean-fleet-metrics.png)  
*Figure 16: Admin Control Desk rendering genuine PostgreSQL fleet telemetry after purging all synthetic fixtures.*

![Figure 17: Admin Technician Credential Vetting Desk](Screenshots/screenshot-admin-clean-technicians.png)  
*Figure 17: Field Technician verification console governing trade license approvals and suspensions.*

![Figure 18: Mobile Viewport Breakdown Intake](Screenshots/screenshot-mobile-intake.png)  
*Figure 18: Mobile viewport (390px) breakdown incident wizard demonstrating responsive stacking without overflow.*

---

# SECTION 19 — TESTING, SECURITY AUDIT & VERIFICATION RESULTS

| Verification Tier | Framework | Executed Scope | Result |
| :--- | :--- | :--- | :---: |
| **Backend Regression Suite** | Jest + Supertest (`vbrs_test_db`) | 12 suites (168 E2E integration tests + 3 Haversine unit tests) covering Auth, Vehicles, Breakdowns, Proximity Dispatch, 9-State FSM, Admin SQL Analytics, Diagnostics, Reviews, Security Hardening | **171 / 171 PASS (100%)** |
| **Browser Automation Suites** | Playwright Chromium + WebGL 2.0 | `run-all-e2e.mjs` (11 milestone E2E suites) + Experience Upgrade, Role Separation, Vehicle Viewer Isolation & 3D Free-Orbit Movement across 4 viewports (390px–1744px) | **All Suites PASS (100%)** |
| **Build Verification** | NestJS CLI & TypeScript | Verified compilation (`npm run build`) and unit test execution after final JWT secret hardening | **CLEAN BUILD (0 Errors)** |

Complete module-by-module test breakdowns and SRS `TC-01` through `TC-10` verification mappings are detailed in [Testing_and_Verification.md](Testing_and_Verification.md).

# SECTION 20 — FUTURE ENHANCEMENTS

1. **Native Mobile Companion Apps (React Native / Capacitor):** Enable background OS-level location streaming for mobile responders and native push alerts.
2. **Bluetooth OBD-II CAN Bus Telemetry:** Stream live vehicle DTC fault codes, coolant temperature, and battery voltage directly from onboard ports into the 3D hologram.
3. **Digital Escrow & Payment Gateway Integration:** Integrate Stripe/Razorpay checkout with automated milestone payouts.
4. **Computer Vision Damage Pre-Assessment:** Analyze uploaded breakdown photos to flag tyre bursts, coolant leaks, or collision damage automatically.
5. **Multilingual & Voice-Guided Highway Reporting:** Support regional Indian languages (Telugu, Hindi, Tamil) and hands-free accessibility for high-stress roadside conditions.

# SECTION 21 — CONCLUSION

The **Vehicle Breakdown Reporting System (VBRS)** demonstrates how classical software engineering rigor, modern TypeScript full-stack engineering, spatial spherical geometry, and client-side WebGL 3D diagnostics combine to solve a real-world emergency logistics problem at **$0.00 proprietary infrastructure cost**. Every layer—from PostgreSQL relational constraints and atomic dispatch locks to role-separated 3D vehicle viewers and automated test verification—operates cleanly, securely, and authentically, meeting all Software Engineering PBL standards at **VVITU**.

# SECTION 22 — REFERENCES

1. Sommerville, I. (2015). *Software Engineering* (10th ed.). Pearson Education.
2. Pressman, R. S., & Maxim, B. R. (2019). *Software Engineering: A Practitioner's Approach* (9th ed.). McGraw-Hill.
3. Vasireddy Venkatadri International Technological University (VVITU). *Vehicle Breakdown Reporting System Final SRS (`Vehicle_Breakdown_Reporting_System_Final_SRS-1.pdf`)*.
4. Sinnott, R. W. (1984). "Virtues of the Haversine." *Sky and Telescope*, 68(2), 159.
5. Next.js 14 Documentation (Vercel), NestJS 10 Documentation, Prisma ORM Documentation, PostgreSQL 16 Documentation, Three.js / React Three Fiber Documentation, Leaflet.js & OpenStreetMap Contributors, OWASP Top 10 (2021).
