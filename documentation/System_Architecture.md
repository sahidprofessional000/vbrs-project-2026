# System Architecture Document
## Vehicle Breakdown Reporting System (VBRS)

**Architecture Pattern:** Zero-Budget (\$0.00 FOSS) 3-Tier Modular Monolith & Real-Time Event Engine  
**Backend Stack:** NestJS 10 + Node.js + Prisma ORM 5.14 + PostgreSQL 16 + Socket.IO  
**Frontend Stack:** Next.js 14 (App Router) + React 18 + TypeScript + Tailwind CSS + Three.js (R3F) + Leaflet  

---

## 1. High-Level System Topology

![System Architecture Overview](../assets/diagrams/architecture_overview.svg)

VBRS decouples presentation, application domain logic, and ACID persistence across three clear architectural tiers:
1. **Presentation Layer (`frontend/`):** Next.js 14 App Router manages role-isolated portals (`/customer/*`, `/mechanic/*`, `/admin/*`), interactive OpenStreetMap/Leaflet cartography, Socket.IO real-time listeners, and dual hardware-accelerated 3D WebGL components.
2. **Application Layer (`backend/`):** NestJS 10 orchestrates 10 REST API controllers, Passport JWT authentication + HttpOnly refresh rotation, Haversine spatial matching, deterministic FSM transitions, diagnostic classification, and isolated WebSocket gateways.
3. **Persistence & Media Layer:** PostgreSQL 16 (via Prisma ORM) guarantees referential integrity across 15 models and 9 enums, paired with local Multer UUID-hashed image storage (`uploads/breakdowns/`).

---

## 2. Role-Separated Frontend & 3D Graphics Architecture

A strict component isolation pattern ensures that distinct user roles experience specialized 3D interfaces without visual cross-contamination:
- **`OriginalVehicleViewer` (`frontend/src/components/vehicle/original-vehicle-viewer.tsx`):** Used on Public Landing (`/`), Customer Portal (`/customer/home`), and Admin Dashboard (`/admin/dashboard`). Renders the PBR clearcoat `car.glb` vehicle model with turntable rotation, studio lighting, and 4 paint swatches.
- **`MechanicHologramViewer` (`frontend/src/components/vehicle/mechanic-hologram-viewer.tsx`):** Isolated exclusively to Mechanic Overview (`/mechanic/overview`) and Mechanic Workshop (`/mechanic/home`). Wraps `InspectionTerminal` and `HologramScene`, delivering 8 individually selectable automotive subsystems (`engine`, `battery`, `transmission`, `brakes`, `wheels`, `suspension`, `cooling`, `electrical`), unrestricted $360^\circ$ horizontal and $0$–$\pi$ vertical `OrbitControls`, 4 CAD modes (`standard`, `xray`, `exploded`, `isolated`), and SAE DTC fault diagnostics.

---

## 3. Geospatial Proximity & Dispatch Mathematics

### 3.1 Haversine Great-Circle Engine (`backend/src/common/utils/haversine.ts`)
Rather than relying on paid distance matrix APIs, VBRS computes spherical earth distance directly in TypeScript:
$$a = \sin^2\left(\frac{\Delta\phi}{2}\right) + \cos(\phi_1)\cos(\phi_2)\sin^2\left(\frac{\Delta\lambda}{2}\right)$$
$$d = 2R \cdot \text{atan2}\left(\sqrt{a}, \sqrt{1-a}\right), \quad R = 6371\text{ km}$$

Active technicians must satisfy $d \le \text{operatingRadiusKm}$ (configurable 10–100 km) and maintain an `AVAILABLE` status beacon with `APPROVED` verification. Public coordinate discovery protects technician privacy via 2-decimal coordinate fuzzing (~1.1 km resolution) until assignment confirmation.

---

## 4. Behavioral & Structural UML Models

### 4.1 UML Use Case Model
![UML Use Case Diagram](../assets/diagrams/use_case_diagram.svg)

### 4.2 NestJS Modular Class Hierarchy
![NestJS Class Diagram](../assets/diagrams/class_diagram.svg)

### 4.3 End-to-End Dispatch Activity Flow
![Activity Diagram](../assets/diagrams/activity_diagram.svg)

### 4.4 Real-Time Dispatch & Telemetry Sequence
![Sequence Diagram](../assets/diagrams/sequence_diagram.svg)

### 4.5 Service Request 9-State Finite State Machine
![Service Request State Machine](../assets/diagrams/state_diagram.svg)

State transitions are guarded inside `ServiceRequestsService.transitionStatus()` (`VALID_TRANSITIONS` adjacency map). Concurrent mechanic acceptance locks via Prisma interactive transactions (`$transaction`), returning `409 Conflict` if a competing technician claims the request first—enabling smooth optimistic rollback on the frontend.

---

## 5. Reputation & Rule-Based Expert Diagnostics

### 5.1 Bayesian Damped Reputation Scoring (`ReviewsService`)
Prevents single-review distortion using Bayesian damping:
$$S = \frac{v}{v + m} \cdot R + \frac{m}{v + m} \cdot C$$
where $v$ is verified review count, $R$ is technician raw mean rating, $m = 5$ is prior confidence weight, and $C$ is platform baseline rating.

### 5.2 Deterministic Rule Matrix (`DiagnosticsService` & `BreakdownTriageService`)
Evaluates `BreakdownCategory`, `SeverityLevel`, `PowertrainType` (`ELECTRIC`/`HYBRID` 400V–800V back-EMF hazards vs combustion faults), dashboard warning lights, and roadway placement (`HIGHWAY_SHOULDER`, `TRAFFIC_LANE`) to deliver life-safety advisories, recommended field equipment, and towing verdicts (`MANDATORY FLATBED RECOVERY` vs mobile roadside repair).
