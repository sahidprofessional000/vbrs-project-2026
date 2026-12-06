# REST API & WebSocket Protocol Documentation
## Vehicle Breakdown Reporting System (VBRS)

**API Prefix:** `/api`  
**Interactive Swagger / OpenAPI 3.0 Docs:** `http://localhost:4000/api/docs`  
**Authentication Scheme:** HTTP Bearer JWT (`Authorization: Bearer <accessToken>`) + HttpOnly Refresh Cookie (`refresh_token`)  
**Global Validation:** `ValidationPipe({ whitelist: true, transform: true, forbidNonWhitelisted: true })`  

---

## 1. Health & Telemetry (`/api/health`)
| Method | Endpoint | Access | Description |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/health` | Public | Verifies NestJS runtime health, process uptime, heap usage, and PostgreSQL connection latency (`SELECT 1`). |

---

## 2. Authentication & Profile (`/api/auth`)
| Method | Endpoint | Access | Payload / Behavior |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/auth/register` | Public | Registers `CUSTOMER` or `MECHANIC` (hashes password with bcrypt 12 rounds; creates `MechanicProfile` + initial location if mechanic). |
| `POST` | `/api/auth/login` | Public | Validates email & password; emits 15m JWT access token + rotates 7d SHA-256 refresh token cookie. |
| `POST` | `/api/auth/refresh` | Public / Cookie | Rotates refresh token cleanly; detects token reuse attacks and revokes user sessions. |
| `POST` | `/api/auth/logout` | Authenticated | Revokes refresh token(s) in database, clears cookie, and writes `USER_LOGGED_OUT` audit log. |
| `GET` | `/api/auth/me` | Authenticated | Returns full user entity (excluding `passwordHash`), `vehicles`, and `mechanicProfile`. |
| `PUT` | `/api/auth/profile` | Authenticated | Updates `fullName`, `phone`, and `avatarUrl`. |

---

## 3. Customer Experience & Saved Locations (`/api/customer`)
| Method | Endpoint | Roles | Description |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/customer/overview` | `CUSTOMER`, `ADMIN` | Aggregates customer fleet count, active incidents, history count, and saved addresses. |
| `GET` | `/api/customer/saved-addresses` | `CUSTOMER`, `ADMIN` | Lists bookmarked roadside pickup/garage coordinates for autofill. |
| `POST` | `/api/customer/saved-addresses` | `CUSTOMER` | Creates a new labeled dispatch location bookmark. |
| `DELETE` | `/api/customer/saved-addresses/:id` | `CUSTOMER`, `ADMIN` | Deletes saved address bookmark belonging to the caller. |

---

## 4. Customer Vehicle Garage (`/api/vehicles`)
| Method | Endpoint | Roles | Description |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/vehicles` | `CUSTOMER`, `ADMIN` | Lists all vehicles in the caller's garage ordered by primary flag & creation date. |
| `GET` | `/api/vehicles/:id` | `CUSTOMER`, `ADMIN` | Retrieves vehicle record (enforcing owner IDOR guard unless `ADMIN`). |
| `POST` | `/api/vehicles` | `CUSTOMER`, `ADMIN` | Registers vehicle (`make`, `model`, `year`, `licensePlate`, `vin`, `color`, `powertrain`). |
| `PUT` | `/api/vehicles/:id` | `CUSTOMER`, `ADMIN` | Updates vehicle details. |
| `PATCH` | `/api/vehicles/:id/default` | `CUSTOMER`, `ADMIN` | Sets vehicle as primary garage default. |
| `DELETE` | `/api/vehicles/:id` | `CUSTOMER`, `ADMIN` | Deletes vehicle from garage. |

---

## 5. Breakdown Incident Intake (`/api/breakdowns`)
| Method | Endpoint | Roles | Description |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/breakdowns` | `CUSTOMER`, `ADMIN` | Accepts `multipart/form-data` with up to 5 images (`<= 5 MB` JPEG/PNG/WebP), runs `BreakdownTriageService`, and atomically persists `BreakdownReport`, `ReportImage`, `ServiceRequest` (`SUBMITTED`), and `AuditLog`. |
| `GET` | `/api/breakdowns` | `CUSTOMER`, `ADMIN` | Returns caller's submitted breakdown reports. |
| `GET` | `/api/breakdowns/images/:filename` | Public | Serves sanitized uploaded incident photos from `uploads/breakdowns/` (path traversal blocked). |
| `GET` | `/api/breakdowns/:id` | `CUSTOMER`, `MECHANIC`, `ADMIN` | Returns full breakdown details & triage diagnosis. |
| `DELETE` | `/api/breakdowns/:id` | `CUSTOMER`, `ADMIN` | Deletes/cancels pending breakdown report before assignment. |

---

## 6. Mechanic Operations & Haversine Proximity (`/api/mechanic`, `/api/mechanics`)
| Method | Endpoint | Roles | Description |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/mechanic/profile` | `MECHANIC`, `ADMIN` | Fetches mechanic workshop profile, trade license, services, and GPS location. |
| `PUT` | `/api/mechanic/profile` | `MECHANIC` | Updates workshop info, operating radius, certifications; altering `tradeLicenseNumber` triggers `PENDING` re-vetting and audit log. |
| `GET` | `/api/mechanic/earnings` | `MECHANIC` | Computes genuine PostgreSQL career & recent revenue (`agreedQuote`, `diagnosticQuote`, `laborCost`, `partsCost`). |
| `PATCH` | `/api/mechanic/availability` | `MECHANIC` | Switches readiness beacon between `AVAILABLE`, `OFFLINE`, and `ON_JOB`. |
| `POST` | `/api/mechanic/location` | `MECHANIC` | Updates technician GPS latitude/longitude, heading, speed, and accuracy. |
| `GET` | `/api/mechanic/dispatches` | `MECHANIC` | Returns nearby unassigned breakdown dispatches filtered by Haversine radius. |
| `POST` | `/api/mechanic/dispatches/:id/accept` | `MECHANIC` | Atomically claims dispatch inside `$transaction`; throws `409 Conflict` if already claimed. |
| `GET` | `/api/mechanics/nearby` | Authenticated | Discovers nearby approved available mechanics ordered by spherical distance with privacy coordinate fuzzing. |

---

## 7. Service Request Lifecycle & Quotations (`/api/service-requests`)
| Method | Endpoint | Roles | Description |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/service-requests/active` | Authenticated | Retrieves currently active mission (mechanic) or emergency incident (customer). |
| `GET` | `/api/service-requests/history` | Authenticated | Returns past completed/cancelled requests with itemized costs and reviews. |
| `GET` | `/api/service-requests/:id/tracking` | Authenticated | Returns live telemetry, mechanic GPS (when consented/en route), and milestone timeline. |
| `PATCH` | `/api/service-requests/:id/status` | `CUSTOMER`, `MECHANIC`, `ADMIN` | Enforces 9-state FSM (`ACCEPTED -> EN_ROUTE -> ARRIVED -> IN_PROGRESS -> COMPLETED`). |
| `POST` | `/api/service-requests/:id/quote` | `MECHANIC` | Records & broadcasts `agreedQuote`, `diagnosticQuote`, `laborCost`, `partsCost`, and `resolutionNotes`. |
| `POST` | `/api/service-requests/:id/cancel` | Authenticated | Cancels active service request with mandatory reason prior to completion. |
| `PATCH` | `/api/service-requests/:id/location-consent` | Authenticated | Updates live customer GPS sharing preference. |

---

## 8. Expert Diagnostics, Reviews, Complaints & Admin
| Group | Method | Endpoint | Description |
| :--- | :--- | :--- | :--- |
| **Diagnostics** | `POST` | `/api/diagnostics/evaluate` | Rule-based SAE J1979 diagnostic hypotheses, safety warnings, and flatbed towing verdict. |
| **Diagnostics** | `GET` | `/api/diagnostics/disclaimer` | Retrieves official advisory disclaimer & ISO 20488 / SAE J1979 notice. |
| **Reviews** | `POST` | `/api/reviews` | Submits 1–5 star itemized rating on `COMPLETED` request; updates mechanic Bayesian score. |
| **Reviews** | `GET` | `/api/reviews/mechanic/:mechanicId` | Lists verified reviews for a technician. |
| **Reviews** | `GET` | `/api/reviews/request/:serviceRequestId` | Checks whether a review has been submitted for a service request. |
| **Reviews** | `GET` | `/api/reviews/mechanic/:mechanicId/reputation` | Computes rating breakdown and Bayesian weighted reputation score. |
| **Complaints** | `POST` | `/api/complaints` | Files dispute/grievance linked to a service request (restricted to involved customer/mechanic). |
| **Complaints** | `GET` | `/api/complaints` | Lists disputes scoped to caller role (Admins inspect all; users inspect own). |
| **Admin** | `GET` | `/api/admin/mechanics` | Lists mechanic profiles filtered by optional `VerificationStatus`. |
| **Admin** | `PATCH` | `/api/admin/mechanics/:id/verify` | Approves or rejects mechanic license credential with audit log entry. |
| **Admin** | `PATCH` | `/api/admin/complaints/:id/status` | Updates dispute investigation status & resolution notes. |
| **Admin** | `GET` | `/api/admin/analytics/overview` | Live PostgreSQL SQL operational KPIs, response timing, category counts, and top technicians. |
| **Admin** | `GET` | `/api/admin/audit-logs` | Paginated security audit log explorer. |

---

## 9. Socket.IO Real-Time Events (`EventsGateway`)
- **Client -> Server:** `join:mechanics`, `leave:mechanics`, `join:request` (`{ requestId }`), `leave:request` (`{ requestId }`)
- **Server -> Client:**
  - `request:status_update` / `request:status` — Lifecycle status changes emitted to room `request:{id}`
  - `mechanic:location_update` — Live responder GPS coordinate stream emitted to room `request:{id}`
  - `quote:updated` — Diagnostic, labor, and parts cost update broadcast
