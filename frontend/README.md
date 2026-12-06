# VBRS Frontend Client (Next.js 14 + Three.js + Leaflet)

The presentation tier of the **Vehicle Breakdown Reporting System (VBRS)**, built with **Next.js 14 (App Router)**, **React 18**, **TypeScript**, **Tailwind CSS**, **Three.js / React Three Fiber**, **Leaflet / OpenStreetMap**, and **Socket.IO Client**.

---

## Architecture Highlights
- **Role-Separated Experiences (`src/app/`):**
  - Public Gateways: `/`, `/login`, `/register`
  - Customer Workspace: `/customer/home`, `/customer/vehicles`, `/customer/profile`, `/report-breakdown`, `/customer/track/[id]`
  - Mechanic Workspace: `/mechanic/home`, `/mechanic/overview`, `/mechanic/portal`, `/mechanic/profile`
  - Admin Command Center: `/admin/dashboard`
- **Role-Isolated 3D Viewers (`src/components/`):**
  - `OriginalVehicleViewer`: Preserved strictly for Public Landing, Customer Portal, and Admin Dashboard (`/models/car.glb` + `/draco/` WASM).
  - `MechanicHologramViewer`: Restricted exclusively to Mechanic Overview & Workshop, featuring **8 selectable automotive subsystems** (`engine`, `battery`, `transmission`, `brakes`, `wheels`, `suspension`, `cooling`, `electrical`), unrestricted $360^\circ$ & $0$–$\pi$ free orbit, 4 CAD display modes (`standard`, `xray`, `exploded`, `isolated`), and SAE DTC fault tables.
- **Zero-Cost Spatial Mapping (`src/components/map/`):** OpenStreetMap raster tiles via Leaflet with HTML5 geolocation and interactive pin-drop fallback.

---

## Setup & Startup

### 1. Environment Configuration
```bash
cp .env.example .env
```
Default local configuration inside `.env`:
```env
NEXT_PUBLIC_API_URL=http://localhost:4000/api
NEXT_PUBLIC_SOCKET_URL=http://localhost:4000
NEXT_PUBLIC_APP_NAME="VBRS Roadside Emergency"
```

### 2. Install & Build
```bash
npm install
npm run build
```

### 3. Start Server
```bash
# Production build server (port 3000)
npm run start

# Or development hot-reload mode
npm run dev
```

---

## Playwright End-to-End Suites (`test/`)
Ensure the backend (port 4000) and frontend (port 3000) are running before executing browser suites:
```bash
npm run test:all
node test/role-separation.e2e.mjs
node test/vehicle-viewers-isolation.e2e.mjs
node test/hologram-free-movement.e2e.mjs
```
