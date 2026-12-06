# Software Requirements Specification (SRS)
## Vehicle Breakdown Reporting System (VBRS)

**Institution:** Vasireddy Venkatadri International Technological University (VVITU)  
**Department:** Computer Science and Engineering (Artificial Intelligence & Machine Learning)  
**Subject:** Software Engineering – ABL / PBL Project  
**Academic Year:** 2026–2027  
**Faculty Guide:** Dr. Firoz  
**Authors:** Sajja Niskala, Shaik Sahana, Sai Dinesh Sakhamuri, Shaik Sahid, Saikam Venkata Phanindra Reddy  

---

## 1. Introduction

### 1.1 Purpose
This Software Requirements Specification (SRS) defines the functional, non-functional, security, interface, and data requirements for the **Vehicle Breakdown Reporting System (VBRS)**. It preserves the academic foundation established in the baseline project specification (`Vehicle_Breakdown_Reporting_System_Final_SRS-1.pdf`) while documenting the finalized enterprise software architecture implemented in Next.js 14, NestJS 10, PostgreSQL 16, Prisma ORM, and Three.js.

### 1.2 Problem Statement
Motorists experiencing mechanical failures on highways and urban arterial corridors face high response latency, safety hazards, and severe information asymmetry:
1. Stranded drivers cannot reliably describe highway locations via voice calls.
2. Subjective verbal symptom reports lead mechanics to dispatch without appropriate tooling or towing equipment.
3. Uncoordinated contractor dispatch causes double-bookings or prolonged queues (45–60 minutes average wait).
4. Consumers lack verification of technician trade licenses and transparent itemized repair quotes.
5. Fleet governance and complaint resolution lack immutable audit trails.

### 1.3 Scope & Zero-Budget Mandate
VBRS operates under a strict **Zero-Budget (\$0.00)** Open-Source Software mandate:
- **Zero Commercial Subscriptions:** OpenStreetMap + Leaflet replaces paid mapping APIs; native TypeScript Haversine geometry replaces distance APIs; Socket.IO replaces paid WebSocket relays; local Multer storage replaces AWS S3.
- **Role-Isolated Workspaces:** Strictly decoupled portals for `CUSTOMER`, `MECHANIC`, and `ADMIN` roles.

### 1.4 Stakeholder Matrix
| Stakeholder | Primary Goals | Key System Touchpoints |
| :--- | :--- | :--- |
| **Customer (Driver)** | Fast breakdown intake, exact GPS pinpointing, verified responder discovery, live tracking, itemized quotes | `/customer/home`, `/customer/vehicles`, `/report-breakdown`, `/customer/track/[id]` |
| **Mechanic (Technician)** | Real-time proximity radar, 3D CAD subsystem diagnostics, atomic dispatch claiming, earnings ledger | `/mechanic/home`, `/mechanic/overview`, `/mechanic/portal`, `/mechanic/profile` |
| **Administrator** | Technician credential verification, dispute resolution, authentic SQL KPIs, audit log exploration | `/admin/dashboard` |

---

## 2. Functional Requirements

### 2.1 Identity, Authentication & Access Control (`FR-AUTH`)
- **FR-AUTH-01:** Register `CUSTOMER` or `MECHANIC` accounts with validated email uniqueness and password complexity (minimum 8 chars with uppercase, lowercase, number, and symbol).
- **FR-AUTH-02:** Hash credentials with `bcryptjs` (12 salt rounds) before persistence.
- **FR-AUTH-03:** Issue short-lived HMAC-SHA256 JWT access tokens (15m) and rotating SHA-256 hashed HttpOnly refresh tokens (7d).
- **FR-AUTH-04:** Enforce role-based access control (`JwtAuthGuard`, `RolesGuard`) at every API controller and redirect unauthorized browser route transitions.

### 2.2 Customer Garage & Bookmarks (`FR-VEH`, `FR-CUST`)
- **FR-VEH-01:** Multi-vehicle garage CRUD recording `make`, `model`, `year`, `licensePlate`, `vin`, `color`, and `powertrain` (`PETROL`, `DIESEL`, `ELECTRIC`, `HYBRID`, `CNG`).
- **FR-CUST-01:** Saved address bookmarks (`SavedAddress`) storing labeled GPS coordinates for one-tap emergency autofill.

### 2.3 Breakdown Reporting & Preliminary Triage (`FR-BDR`)
- **FR-BDR-01:** Multipart emergency reporting wizard capturing breakdown category (10 categories), severity (`LOW`, `MEDIUM`, `CRITICAL`), vehicle selection, GPS coordinates (HTML5 Geolocation + draggable Leaflet OpenStreetMap pin), and up to 5 photographs ($\le 5\text{ MB}$ JPEG/PNG/WebP).
- **FR-BDR-02:** Execute deterministic rule-based triage (`BreakdownTriageService`) evaluating towing requirements and immediate safety warnings upon submission.

### 2.4 Mechanic Operations & Haversine Discovery (`FR-MEC`, `FR-MATCH`)
- **FR-MEC-01:** Availability toggling (`AVAILABLE`, `OFFLINE`, `ON_JOB`), operating radius configuration (km), and live GPS coordinate beaconing (`MechanicLocation`).
- **FR-MATCH-01:** Great-Circle Haversine calculation matching unassigned tickets to active mechanics within configured operating radii while fuzzing public coordinates (~1.1 km privacy resolution).
- **FR-MATCH-02:** Atomic transaction claiming (`prisma.$transaction`) returning `409 Conflict` on simultaneous dispatch claim races.

### 2.5 Interactive 3D Automotive Hologram (`FR-3D`)
- **FR-3D-01:** Exclusively within Mechanic Overview and Workshop (`MechanicHologramViewer`), render an interactive Three.js / React Three Fiber 3D vehicle twin with **8 selectable automotive subsystems** (`engine`, `battery`, `transmission`, `brakes`, `wheels`, `suspension`, `cooling`, `electrical`).
- **FR-3D-02:** Support unrestricted $360^\circ$ horizontal and $0$-to-$\pi$ vertical orbit rotation, wheel zoom, pan, touch gestures, and 4 CAD display modes (`standard`, `xray`, `exploded`, `isolated`) displaying SAE DTC fault codes and labor/parts estimates.
- **FR-3D-03:** Preserve the classic PBR clearcoat model (`OriginalVehicleViewer`) strictly on Public Landing, Customer, and Admin experiences.

### 2.6 Service Request Lifecycle, Live Telemetry & Diagnostics (`FR-REQ`, `FR-DIAG`)
- **FR-REQ-01:** Enforce strict 9-state FSM transitions (`SUBMITTED` -> `SEARCHING` -> `ASSIGNED` -> `ACCEPTED` -> `EN_ROUTE` -> `ARRIVED` -> `IN_PROGRESS` -> `COMPLETED` / `CANCELLED`) audited in `ServiceStatusHistory`.
- **FR-REQ-02:** Stream live coordinates and status transitions via room-isolated Socket.IO rooms (`request:{id}`).
- **FR-DIAG-01:** Provide an SAE J1979-inspired rule-based diagnostic evaluator (`/api/diagnostics/evaluate`) handling powertrain-specific EV/Hybrid high-voltage hazards and scalding coolant warnings.

### 2.7 Trust, Reputation & Admin Governance (`FR-REV`, `FR-ADM`)
- **FR-REV-01:** Restrict review creation strictly to completed service requests owned by the caller, computing Bayesian damped reputation scores.
- **FR-ADM-01:** Empower administrators to approve/reject mechanic trade licenses, adjudicate disputes (`Complaint`), monitor authentic SQL analytics, and inspect immutable `AuditLog` entries.

---

## 3. Non-Functional Requirements
- **Performance:** REST API response times $< 300\text{ ms}$ ($P_{95}$); WebSocket telemetry latency $< 500\text{ ms}$; 3D WebGL canvas at 55–60 FPS.
- **Security:** Zero hardcoded secrets; parameterized Prisma queries preventing SQL injection; `ValidationPipe` (`whitelist: true`, `forbidNonWhitelisted: true`) stopping mass assignment; HTTP security headers (`X-Content-Type-Options`, `X-Frame-Options: DENY`, `X-XSS-Protection`, `Referrer-Policy`); path traversal sandboxing for `/api/breakdowns/images/:filename`.
- **Data Integrity:** Zero hardcoded dashboard fallbacks and zero synthetic records in operational database metrics.
- **Responsiveness:** Full layout compatibility from 390px Mobile through 1744px Desktop Wide viewports.
