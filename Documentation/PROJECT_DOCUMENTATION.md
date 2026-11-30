# ClassTrack — Technical & Architecture Documentation 📘

**Project Name:** ClassTrack  
**System Type:** Smart College Attendance Management System  
**Core Developers & Collaborators:**
- **Sujit Kar** ([GitHub: @Sujitkar1511](https://github.com/Sujitkar1511)) — Full-Stack Architecture, Backend & System Design
- **Deepjyoti Das** — Full-Stack Development, Core Feature Engineering & Integrations

---

## 1. System Vision & Objective
Traditional roll-call and paper-based attendance systems are slow, prone to proxy attendance, and difficult to audit. **ClassTrack** modernizes attendance tracking in educational institutions by offering multi-modal verification:
1. **Dynamic QR Code Attendance:** Ephemeral QR codes that rotate every 30-60 seconds to defeat screenshot sharing.
2. **OTP Attendance:** Secure, short-lived numerical passcodes generated per lecture session.
3. **Geofenced Verification:** Location radius verification using student GPS coordinates and classroom centroids.
4. **Manual & Bulk Attendance:** Backup workflow for teachers with attendance correction and approval pipelines.

---

## 2. Core User Roles & Permissions (RBAC)

### 👑 Admin
- Manage departments, academic sessions, semesters, and subjects.
- Manage faculty and student accounts (provisioning, batch imports).
- View institution-wide attendance reports and compliance metrics.

### 👨‍🏫 Teacher / Faculty
- Schedule lectures and activate live attendance sessions.
- Project dynamic QR codes on screen or generate session OTPs.
- Override or manually mark student attendance (Present, Absent, Late, Excused).
- Review and approve/reject student attendance correction petitions.
- Export attendance logs by subject, date range, or student ID.

### 👨‍🎓 Student
- Scan active QR code or submit session OTP via student portal.
- Grant device geolocation permissions to verify physical presence inside the classroom geofence.
- Monitor real-time subject-wise attendance percentages and minimum criteria alerts (< 75%).
- Submit attendance correction requests accompanied by medical or institutional notes.

---

## 3. System Architecture & Workflows

### 3.1 Dynamic QR Code Attendance Flow
```
Teacher Screen                     Student Mobile/Laptop             ClassTrack Backend
      │                                      │                              │
      ├─── 1. Request Active Session QR ─────┼─────────────────────────────►│
      │◄── 2. Return Encrypted Token QR ─────┼──────────────────────────────┤
      │                                      │                              │
   [Displays rotating QR]                    │                              │
      │                                      │                              │
      │◄── 3. Student scans QR with camera ──┤                              │
      │                                      ├─── 4. Send QR Token + JWT ──►│
      │                                      │    (+ GPS Coordinates)       │
      │                                      │                              │
      │                                      │                              │ [Verify Session,
      │                                      │                              │  Token Expiry,
      │                                      │                              │  Geofence Radius,
      │                                      │                              │  Duplicate Check]
      │                                      │                              │
      │                                      │◄── 5. Attendance Success ────┤
      │◄── 6. Live Dashboard Counter Update ─┼──────────────────────────────┤
```

### 3.2 Geofencing (Location Verification) Logic
When enabled for a class session:
- Classroom coordinates: `(latitude_class, longitude_class)`
- Permissible radius: `R` meters (configured via `MAX_ALLOWED_DISTANCE_METERS`, typically 50m - 100m)
- Distance calculation uses the **Haversine Formula**:
  $$d = 2r \arcsin\left(\sqrt{\sin^2\left(\frac{\Delta \phi}{2}\right) + \cos(\phi_1)\cos(\phi_2)\sin^2\left(\frac{\Delta \lambda}{2}\right)}\right)$$
- If distance $d \le R$, check-in is accepted; otherwise, flagged as location mismatch.

---

## 4. Database Schema Design (PostgreSQL)

### Key Entities
1. **`users`**:
   - `id` (UUID / Integer, PK)
   - `email` (Unique), `hashed_password`
   - `full_name`, `role` (`admin`, `teacher`, `student`)
   - `student_id` / `employee_id` (Unique)
   - `department_id`, `created_at`
2. **`subjects`**:
   - `id` (PK), `code` (Unique), `name`, `department_id`, `semester`
3. **`classes` / `sessions`**:
   - `id` (PK), `subject_id`, `teacher_id`
   - `classroom_name`, `latitude`, `longitude`, `radius_meters`
   - `session_type` (`qr`, `otp`, `manual`)
   - `status` (`active`, `closed`, `cancelled`)
   - `start_time`, `end_time`
4. **`attendance_records`**:
   - `id` (PK), `session_id`, `student_id`
   - `status` (`present`, `absent`, `late`, `excused`)
   - `verification_method` (`qr`, `otp`, `manual`, `location`)
   - `student_lat`, `student_lng`, `verified_at`
5. **`attendance_corrections`**:
   - `id` (PK), `attendance_record_id`, `student_id`, `reason`, `status` (`pending`, `approved`, `rejected`), `reviewed_by`

---

## 5. Security & Anti-Fraud Measures
1. **Rotating Tokens:** Attendance QR tokens embed a cryptographically signed HMAC timestamp valid for only 30-60 seconds.
2. **Device & IP Fingerprinting:** Prevents a single student from logging in and submitting attendance for multiple peers.
3. **Strict Geofence Radius:** Coordinates validated server-side.
4. **Duplicate Prevention:** Unique constraint on `(session_id, student_id)` prevents multi-recording.
5. **Secure Authentication:** Standard JWT bearer tokens signed with SHA-256 (`HS256`) and hashed passwords using `bcrypt`.

---

## 6. Development Guidelines for Collaborators

### Git Workflow
- `main`: Production and stable release branch.
- `backend`: Backend development branch (FastAPI, Database, Models, APIs).
- `frontend`: Frontend UI development branch (React, Vite, Dashboards).
- Feature branches: `feature/<feature-name>` branched off `backend` or `frontend`.

### Environment Configuration
- Keep `.env` strictly local and never commit it to git.
- Always maintain `.env.example` when adding new configuration variables.
