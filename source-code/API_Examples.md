# Verified REST & WebSocket API Examples
## Vehicle Breakdown Reporting System (VBRS)

**Base URL:** `http://localhost:4000/api`  
**Swagger Interactive Sandbox:** `http://localhost:4000/api/docs`  

> Replace `<JWT_ACCESS_TOKEN>` and `<PASSWORD_PLACEHOLDER>` with runtime values during local testing.

---

## 1. System Health Check
```bash
curl -X GET http://localhost:4000/api/health
```
**Sample Response (`200 OK`):**
```json
{
  "status": "HEALTHY",
  "timestamp": "2026-12-06T10:15:00.000Z",
  "uptimeSeconds": 142,
  "environment": "development",
  "database": {
    "status": "CONNECTED",
    "latencyMs": 3,
    "provider": "PostgreSQL"
  }
}
```

---

## 2. User Authentication (`POST /api/auth/login`)
```bash
curl -X POST http://localhost:4000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "driver@example.com",
    "password": "<PASSWORD_PLACEHOLDER>"
  }'
```
**Sample Response (`200 OK`):**
```json
{
  "user": {
    "id": "a1b2c3d4-e5f6-7890-abcd-1234567890ab",
    "email": "driver@example.com",
    "fullName": "Alex Driver",
    "role": "CUSTOMER"
  },
  "tokens": {
    "accessToken": "<JWT_ACCESS_TOKEN>",
    "refreshToken": "<ROTATING_REFRESH_TOKEN>",
    "expiresInSeconds": 900
  }
}
```

---

## 3. Register Customer Vehicle (`POST /api/vehicles`)
```bash
curl -X POST http://localhost:4000/api/vehicles \
  -H "Authorization: Bearer <JWT_ACCESS_TOKEN>" \
  -H "Content-Type: application/json" \
  -d '{
    "make": "Toyota",
    "model": "Camry XSE",
    "year": 2022,
    "licensePlate": "AP16AB1234",
    "powertrain": "HYBRID",
    "color": "Graphite",
    "isDefault": true
  }'
```

---

## 4. Submit Roadside Breakdown with Evidence Photo (`POST /api/breakdowns`)
```bash
curl -X POST http://localhost:4000/api/breakdowns \
  -H "Authorization: Bearer <JWT_ACCESS_TOKEN>" \
  -F "category=OVERHEATING_COOLANT" \
  -F "severity=CRITICAL" \
  -F "description=White steam emerging under hood on NH-16 shoulder" \
  -F "latitude=16.4810" \
  -F "longitude=80.5050" \
  -F "addressText=NH-16 Bypass Near Nambur" \
  -F "images=@./sample-damage.jpg"
```

---

## 5. Discover Nearby Certified Mechanics (`GET /api/mechanics/nearby`)
```bash
curl -X GET "http://localhost:4000/api/mechanics/nearby?latitude=16.4810&longitude=80.5050&radiusKm=25" \
  -H "Authorization: Bearer <JWT_ACCESS_TOKEN>"
```

---

## 6. Atomic Dispatch Claim by Mechanic (`POST /api/mechanic/dispatches/:id/accept`)
```bash
curl -X POST "http://localhost:4000/api/mechanic/dispatches/<SERVICE_REQUEST_UUID>/accept" \
  -H "Authorization: Bearer <MECHANIC_JWT_TOKEN>"
```
*Returns `200 OK` on first responder claim, or `409 Conflict` if another mechanic claimed the emergency dispatch concurrently.*

---

## 7. Advance Lifecycle & Record Quote (`PATCH /api/service-requests/:id/status`)
```bash
curl -X PATCH "http://localhost:4000/api/service-requests/<SERVICE_REQUEST_UUID>/status" \
  -H "Authorization: Bearer <MECHANIC_JWT_TOKEN>" \
  -H "Content-Type: application/json" \
  -d '{
    "status": "EN_ROUTE",
    "notes": "Departing workshop with coolant pressure tester and flatbed unit"
  }'
```

---

## 8. Rule-Based Expert Diagnostics (`POST /api/diagnostics/evaluate`)
```bash
curl -X POST http://localhost:4000/api/diagnostics/evaluate \
  -H "Content-Type: application/json" \
  -d '{
    "category": "OVERHEATING_COOLANT",
    "severity": "CRITICAL",
    "powertrain": "PETROL",
    "description": "Temperature gauge pinned red with white smoke",
    "roadsideContext": "HIGHWAY_SHOULDER"
  }'
```

---

## 9. Live SQL Admin Analytics Overview (`GET /api/admin/analytics/overview`)
```bash
curl -X GET http://localhost:4000/api/admin/analytics/overview \
  -H "Authorization: Bearer <ADMIN_JWT_TOKEN>"
```
