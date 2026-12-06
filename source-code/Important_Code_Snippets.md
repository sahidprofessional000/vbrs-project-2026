# Important Core Code Snippets
## Vehicle Breakdown Reporting System (VBRS)

This document highlights verbatim architectural algorithms and engineering patterns extracted directly from the live `backend/` and `frontend/` source code.

---

## 1. Great-Circle Haversine Proximity & Privacy Fuzzing
**Source:** [`backend/src/common/utils/haversine.ts`](../backend/src/common/utils/haversine.ts)  
Replaces paid geospatial distance APIs with zero-cost deterministic spherical trigonometry (`R = 6,371 km`) and protects technician location privacy (~1.1 km resolution) until an emergency request is formally claimed.

```typescript
export function calculateHaversineDistance(
  lat1: number,
  lon1: number,
  lat2: number,
  lon2: number,
): number {
  const toRad = (deg: number) => (deg * Math.PI) / 180;
  const R = 6371; // Earth radius in kilometers

  const dLat = toRad(lat2 - lat1);
  const dLon = toRad(lon2 - lon1);

  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(toRad(lat1)) *
      Math.cos(toRad(lat2)) *
      Math.sin(dLon / 2) *
      Math.sin(dLon / 2);

  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return R * c;
}

export function fuzzCoordinates(
  latitude: number,
  longitude: number,
  decimals = 2,
): { latitude: number; longitude: number } {
  const factor = Math.pow(10, decimals);
  return {
    latitude: Math.round(latitude * factor) / factor,
    longitude: Math.round(longitude * factor) / factor,
  };
}
```

---

## 2. Fail-Closed JWT Strategy & Rotating Refresh Token Security
**Source:** [`backend/src/modules/auth/auth.service.ts`](../backend/src/modules/auth/auth.service.ts) & [`jwt.strategy.ts`](../backend/src/modules/auth/jwt.strategy.ts)  
Enforces 12-round bcrypt hashing, mandatory environment secret verification, 15-minute access tokens, and SHA-256 refresh token rotation with automatic compromise revocation.

```typescript
async refreshTokens(rawRefreshToken: string, res?: Response) {
  if (!rawRefreshToken) {
    throw new UnauthorizedException('Refresh token is required');
  }

  const tokenHash = this.hashToken(rawRefreshToken);
  const tokenRecord = await this.prisma.refreshToken.findUnique({
    where: { tokenHash },
    include: { user: true },
  });

  if (!tokenRecord) {
    throw new UnauthorizedException('Invalid refresh token');
  }

  if (tokenRecord.revokedAt) {
    // Possible token reuse attempt: invalidate all active sessions for security
    await this.prisma.refreshToken.updateMany({
      where: { userId: tokenRecord.userId },
      data: { revokedAt: new Date() },
    });
    throw new UnauthorizedException(
      'Revoked refresh token presented. All sessions terminated for security.',
    );
  }

  if (new Date() > tokenRecord.expiresAt) {
    throw new UnauthorizedException('Refresh token has expired. Please sign in again.');
  }

  await this.prisma.refreshToken.update({
    where: { id: tokenRecord.id },
    data: { revokedAt: new Date() },
  });

  const tokens = await this.generateTokens(
    tokenRecord.user.id,
    tokenRecord.user.email,
    tokenRecord.user.role,
  );
  if (res) this.setRefreshTokenCookie(res, tokens.refreshToken);
  return tokens;
}
```

---

## 3. Atomic Breakdown Intake Transaction & Audit Trail
**Source:** [`backend/src/modules/breakdowns/breakdowns.service.ts`](../backend/src/modules/breakdowns/breakdowns.service.ts)  
Validates vehicle ownership, runs rule triage classification, persists up to 5 uploaded disk images, initializes the `ServiceRequest` in `SUBMITTED` state, records initial history, and logs an immutable `AuditLog` in a single atomic database transaction.

```typescript
const result = await this.prisma.$transaction(async (tx) => {
  const report = await tx.breakdownReport.create({
    data: {
      customerId,
      vehicleId: dto.vehicleId || null,
      category: dto.category,
      severity,
      description: dto.description.trim(),
      latitude: dto.latitude,
      longitude: dto.longitude,
      addressText: dto.addressText?.trim() || null,
      ruleDiagnosis: triage.ruleDiagnosis,
      requiresTowing: triage.requiresTowing,
    },
  });

  for (const file of files) {
    await tx.reportImage.create({
      data: {
        reportId: report.id,
        filePath: file.path.replace(/\\/g, '/'),
        fileName: file.filename,
        fileSize: file.size,
        mimeType: file.mimetype,
      },
    });
  }

  const serviceRequest = await tx.serviceRequest.create({
    data: {
      breakdownReportId: report.id,
      customerId,
      currentStatus: ServiceRequestStatus.SUBMITTED,
    },
  });

  await tx.serviceStatusHistory.create({
    data: {
      serviceRequestId: serviceRequest.id,
      fromStatus: null,
      toStatus: ServiceRequestStatus.SUBMITTED,
      changedById: customerId,
      notes: `Breakdown reported: ${dto.category}. Towing required: ${triage.requiresTowing}.`,
    },
  });

  return { report, serviceRequest };
});
```

---

## 4. Strict 9-State Service Lifecycle FSM Transition Map
**Source:** [`backend/src/modules/service-requests/service-requests.service.ts`](../backend/src/modules/service-requests/service-requests.service.ts)  
Prevents invalid state jumps or backward reversals across emergency dispatch stages.

```typescript
const VALID_TRANSITIONS: Record<ServiceRequestStatus, ServiceRequestStatus[]> = {
  [ServiceRequestStatus.SUBMITTED]: [
    ServiceRequestStatus.SEARCHING,
    ServiceRequestStatus.ASSIGNED,
    ServiceRequestStatus.ACCEPTED,
    ServiceRequestStatus.CANCELLED,
  ],
  [ServiceRequestStatus.SEARCHING]: [
    ServiceRequestStatus.ASSIGNED,
    ServiceRequestStatus.ACCEPTED,
    ServiceRequestStatus.CANCELLED,
  ],
  [ServiceRequestStatus.ASSIGNED]: [
    ServiceRequestStatus.ACCEPTED,
    ServiceRequestStatus.CANCELLED,
  ],
  [ServiceRequestStatus.ACCEPTED]: [
    ServiceRequestStatus.EN_ROUTE,
    ServiceRequestStatus.CANCELLED,
  ],
  [ServiceRequestStatus.EN_ROUTE]: [
    ServiceRequestStatus.ARRIVED,
    ServiceRequestStatus.CANCELLED,
  ],
  [ServiceRequestStatus.ARRIVED]: [
    ServiceRequestStatus.IN_PROGRESS,
    ServiceRequestStatus.CANCELLED,
  ],
  [ServiceRequestStatus.IN_PROGRESS]: [
    ServiceRequestStatus.COMPLETED,
    ServiceRequestStatus.CANCELLED,
  ],
  [ServiceRequestStatus.COMPLETED]: [],
  [ServiceRequestStatus.CANCELLED]: [],
};
```

---

## 5. Role-Isolated Interactive 3D CAD Automotive Hologram Shader Logic
**Source:** [`frontend/src/components/hologram/hologram-scene.tsx`](../frontend/src/components/hologram/hologram-scene.tsx) & [`mechanic-hologram-viewer.tsx`](../frontend/src/components/vehicle/mechanic-hologram-viewer.tsx)  
Dynamically switches material pipelines between Obsidian Carbon PBR clearcoat, translucent X-Ray Holographic cyan transmission, Exploded chassis opacity, and Component Isolation using local Draco-compressed geometry (`/draco/`, `/models/car.glb`).

```tsx
if (displayMode === 'xray') {
  mesh.material = new THREE.MeshPhysicalMaterial({
    color: new THREE.Color('#38bdf8'),
    roughness: 0.1,
    metalness: 0.3,
    transmission: 0.88,
    transparent: true,
    opacity: 0.14,
    wireframe: false,
    depthWrite: false,
  });
} else if (displayMode === 'exploded' && (name === 'body' || name === 'glass' || name === 'trim')) {
  mesh.material = new THREE.MeshPhysicalMaterial({
    color: new THREE.Color('#1f2329'),
    metalness: 0.8,
    roughness: 0.3,
    transparent: true,
    opacity: 0.35,
    depthWrite: false,
  });
}
```
