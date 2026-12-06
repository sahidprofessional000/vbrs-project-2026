# Database Design & Relational Schema Specification
## Vehicle Breakdown Reporting System (VBRS)

**Database Engine:** PostgreSQL 16 (Relational ACID Compliance)  
**ORM / Migration Tool:** Prisma ORM 5.14 (`backend/prisma/schema.prisma`)  
**Total Entities:** 15 Models, 9 Enumerations, 3 Applied Migrations  

---

## 1. Entity-Relationship Diagram (ERD)

![PostgreSQL 15-Model ER Diagram](../assets/diagrams/er_diagram.svg)

---

## 2. Relational Models & Column Inventory

All tables use UUID v4 primary keys (`@default(uuid())`) generated deterministically, neutralizing sequential IDOR enumeration attacks.

| # | Model Name | Purpose | Primary Foreign Keys & Cascades | Key Indexes |
| :---: | :--- | :--- | :--- | :--- |
| 1 | `User` | Core accounts, bcrypt-12 hashes, roles | None | `email` (Unique), `role` |
| 2 | `RefreshToken` | SHA-256 hashed rotating session tokens | `userId -> User(id)` (`Cascade`) | `tokenHash` (Unique), `userId` |
| 3 | `Vehicle` | Customer digital vehicle garage | `userId -> User(id)` (`Cascade`) | `userId`, `licensePlate` |
| 4 | `SavedAddress` | Customer dispatch GPS bookmarks | `userId -> User(id)` (`Cascade`) | `userId` |
| 5 | `MechanicProfile` | Trade license, verification, availability, radius | `userId -> User(id)` (`Cascade`, `Unique`) | `verificationStatus`, `availabilityStatus`, `ratingAverage` |
| 6 | `MechanicService` | Service competencies & price bands | `mechanicId -> MechanicProfile(id)` (`Cascade`) | `[mechanicId, category]` |
| 7 | `MechanicLocation` | Real-time technician GPS beacon coordinates | `mechanicId -> MechanicProfile(id)` (`Cascade`, `Unique`) | `[latitude, longitude]` |
| 8 | `BreakdownReport` | Incident category, severity, coordinates, triage | `customerId -> User(id)` (`Cascade`), `vehicleId -> Vehicle(id)` (`SetNull`) | `customerId`, `category`, `[latitude, longitude]`, `createdAt` |
| 9 | `ReportImage` | Local Multer photo file metadata | `reportId -> BreakdownReport(id)` (`Cascade`) | `reportId` |
| 10 | `ServiceRequest` | Operational dispatch job, costs, lifecycle timestamps | `breakdownReportId -> BreakdownReport(id)` (`Cascade`, `Unique`), `customerId -> User(id)` (`Cascade`), `mechanicId -> MechanicProfile(id)` (`SetNull`) | `currentStatus`, `customerId`, `mechanicId`, `createdAt` |
| 11 | `ServiceStatusHistory` | Immutable transition audit log per dispatch | `serviceRequestId -> ServiceRequest(id)` (`Cascade`), `changedById -> User(id)` (`SetNull`) | `serviceRequestId`, `timestamp` |
| 12 | `Review` | Customer 1–5 star & itemized feedback | `serviceRequestId` (`Unique`), `customerId`, `mechanicId` (`Cascade`) | `mechanicId`, `rating` |
| 13 | `Complaint` | Service disputes and resolution outcomes | `serviceRequestId`, `filedById` (`Cascade`), `targetUserId` (`SetNull`) | `status`, `filedById`, `serviceRequestId` |
| 14 | `Notification` | Targeted system & dispatch alerts | `userId -> User(id)` (`Cascade`) | `[userId, isRead]`, `createdAt` |
| 15 | `AuditLog` | Platform security & admin action ledger | `userId -> User(id)` (`SetNull`) | `action`, `entityName`, `timestamp` |

---

## 3. Enumeration Types (9 Verified Enums)
1. **`Role`:** `CUSTOMER`, `MECHANIC`, `ADMIN`
2. **`PowertrainType`:** `PETROL`, `DIESEL`, `ELECTRIC`, `HYBRID`, `CNG`
3. **`BreakdownCategory`:** `ENGINE_FAILURE`, `TRANSMISSION_ISSUE`, `FLAT_TIRE_WHEEL`, `BATTERY_DEAD_ELECTRICAL`, `BRAKE_SYSTEM_FAILURE`, `OVERHEATING_COOLANT`, `FUEL_EMPTY_OR_CONTAMINATED`, `LOCKOUT_KEY_LOST`, `COLLISION_ACCIDENT`, `OTHER_UNKNOWN`
4. **`SeverityLevel`:** `LOW`, `MEDIUM`, `CRITICAL`
5. **`VerificationStatus`:** `PENDING`, `APPROVED`, `REJECTED`
6. **`AvailabilityStatus`:** `OFFLINE`, `AVAILABLE`, `ON_JOB`
7. **`ServiceRequestStatus`:** `SUBMITTED`, `SEARCHING`, `ASSIGNED`, `ACCEPTED`, `EN_ROUTE`, `ARRIVED`, `IN_PROGRESS`, `COMPLETED`, `CANCELLED`
8. **`ComplaintStatus`:** `PENDING`, `INVESTIGATING`, `RESOLVED`, `DISMISSED`
9. **`NotificationType`:** `REQUEST_UPDATE`, `DISPATCH_OFFER`, `ASSIGNMENT`, `COMPLETION`, `ADMIN_ALERT`, `GENERAL`

---

## 4. Migrations History (`backend/prisma/migrations/`)
1. `20261122065830_init`: Core 14-model relational schema and enums.
2. `20261122182500_add_saved_addresses_and_mechanic_fields`: Added `SavedAddress` model plus `workshopAddress`, `certifications`, `specializations`, and `bio` on `MechanicProfile`.
3. `20261123044057_add_diagnostic_quote`: Added `diagnosticQuote` float field on `ServiceRequest` for transparent workshop quotation itemization.

---

## 5. Data Integrity & Synthetic Purge Verification
Every operational query in `AdminService` executes real SQL aggregations via Prisma and tagged `$queryRaw` queries with zero hardcoded fallbacks. During the production hardening audit:
- **244 confirmed synthetic test users** and associated test rows were safely removed inside a transactional cascade (`backend/scripts/purge-synthetic-data.ts`).
- Database totals transitioned cleanly from synthetic state to authentic baseline (`User: 250 -> 6`, `MechanicProfile: 83 -> 2`, `Vehicle: 37 -> 4`, `BreakdownReport: 183 -> 32`, `ServiceRequest: 183 -> 32`, `Complaint: 7 -> 0`, `Review: 11 -> 3`, `AuditLog: 1,036 -> 371`, `RefreshToken: 533 -> 199`, `MechanicLocation: 83 -> 2`, `SavedAddress: 2 -> 2`).
- Foreign key integrity checks confirmed **0 orphan records** across all relational tables.
