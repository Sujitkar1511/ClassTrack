# ClassTrack 🎓
### Smart College Attendance Management System

ClassTrack is a robust, full-stack college attendance management platform designed to streamline, automate, and modernize classroom attendance tracking. By integrating multiple verification methods—such as Dynamic QR Codes, OTP validation, Geolocation geofencing, and Manual verification—ClassTrack minimizes proxy attendance and reduces administrative overhead for educators.

---

## 👥 Contributors & Core Team

This project is actively developed and maintained by:

| Contributor | Role / Responsibilities | Profile / Contact |
|:---|:---|:---|
| **Sujit Kar** | Full-Stack Architecture, Backend & System Design | [![GitHub](https://img.shields.io/badge/GitHub-Sujitkar1511-181717?style=flat&logo=github)](https://github.com/Sujitkar1511) |
| **Deepjyoti Das** | Full-Stack Development, Core Features & Integration | Team Collaborator |

---

## 🚀 Key Features

### 1. Multi-Modal Attendance Verification
- 📱 **Dynamic QR Code Attendance:** Time-limited, rotating QR codes generated per lecture session to prevent screenshot sharing.
- 🔢 **OTP-Based Verification:** Fast, one-time passcode verification for instant student check-ins.
- 📍 **Location-Based (Geofencing) Verification:** Radius/coordinate checks (via GPS/Geopy) ensuring students are physically present in the classroom.
- ✍️ **Manual Attendance:** Teachers can manually mark, override, or update attendance status (Present, Absent, Late, Excused).
- 🚫 **Proxy Prevention:** Built-in validation prevents duplicate check-ins from the same device/session.

### 2. Role-Based Access Control (RBAC)
- 👨‍🏫 **Teacher / Faculty Portal:**
  - Create and manage classroom attendance sessions.
  - Generate live QR codes or OTPs for active classes.
  - Review student attendance histories, generate reports, and approve/reject correction requests.
- 👨‍🎓 **Student Portal:**
  - Check-in to active sessions via QR scan or OTP input.
  - View individual subject-wise attendance percentages and threshold warnings.
  - Submit attendance correction requests with reason/proof.
- 🏫 **Administrator Portal:**
  - Department, semester, subject, and user management.

### 3. Analytics & Reporting
- Subject-wise and semester-wise attendance metrics.
- Exportable attendance summaries (CSV / PDF / Excel).
- Low-attendance alerts for students below the required criteria (e.g., < 75%).

---

## 🛠️ Tech Stack

| Layer | Technologies |
|:---|:---|
| **Backend** | Python 3.14+, FastAPI, Uvicorn, Pydantic v2 |
| **Database & ORM** | PostgreSQL, SQLAlchemy, Alembic |
| **Authentication** | JWT (JSON Web Tokens), OAuth2 with Password Hashing (`bcrypt` / `passlib`) |
| **Frontend** | React.js, Vite, Tailwind CSS / Modern UI |
| **Utilities** | Python-jose, Geopy, Qrcode (PIL), Python-dotenv, Psycopg |

---

## 📁 Project Directory Structure

```text
ClassTrack/
├── backend/
│   ├── app/
│   │   ├── api/              # API router endpoints (auth, attendance, users, subjects)
│   │   ├── core/             # App configs, security, JWT helpers, dependencies
│   │   ├── crud/             # Database CRUD operations
│   │   ├── models/           # SQLAlchemy ORM models
│   │   ├── schemas/          # Pydantic request/response schemas
│   │   ├── services/         # QR generation, OTP handling, Geolocation calculation
│   │   └── main.py           # FastAPI application entrypoint
│   └── alembic/              # Database migration scripts
├── frontend/                 # React + Vite client application
├── .env                      # Local environment configurations (git-ignored)
├── .env.example              # Template for environment variables
├── .gitignore                # Git ignore rules
├── requirements.txt          # Python dependencies
└── README.md                 # Project documentation
```

---

## ⚙️ Getting Started & Local Setup

### 1. Prerequisites
- **Python:** 3.10 or higher
- **Node.js:** 18.x or higher & npm / pnpm
- **PostgreSQL:** Installed and running locally or a cloud database instance (e.g., Supabase / Neon / AWS RDS)
- **Git**

---

### 2. Clone the Repository
```bash
git clone https://github.com/Sujitkar1511/ClassTrack.git
cd ClassTrack
```

---

### 3. Backend Setup

#### a. Activate Virtual Environment
- **Windows (PowerShell):**
  ```powershell
  python -m venv venv
  .\venv\Scripts\Activate.ps1
  ```
- **macOS / Linux:**
  ```bash
  python3 -m venv venv
  source venv/bin/activate
  ```

#### b. Install Dependencies
```bash
pip install -r requirements.txt
```

#### c. Configure Environment Variables
Copy `.env.example` to `.env` and fill in your credentials:
```bash
cp .env.example .env
```
Ensure your database connection string and secret key are properly set:
```ini
DATABASE_URL=postgresql://postgres:your_password@localhost:5432/classtrack_db
SECRET_KEY=your_generated_secret_key_here
```

#### d. Run the Backend Server
```bash
uvicorn backend.app.main:app --reload --host 0.0.0.0 --port 8000
```
- Interactive API Documentation (Swagger UI): [http://localhost:8000/docs](http://localhost:8000/docs)
- Alternative Docs (ReDoc): [http://localhost:8000/redoc](http://localhost:8000/redoc)

---

### 4. Frontend Setup *(Coming Up / Under Development)*
```bash
cd frontend
npm install
npm run dev
```
Frontend development server runs by default on: [http://localhost:5173](http://localhost:5173)

---

## 🔒 Environment Variables Overview

| Key | Description | Example / Default |
|:---|:---|:---|
| `PROJECT_NAME` | Name of the project | `ClassTrack` |
| `DATABASE_URL` | PostgreSQL connection URL | `postgresql://user:pass@localhost:5432/db` |
| `SECRET_KEY` | JWT encryption secret key | 32-byte hex string |
| `ALGORITHM` | JWT signing algorithm | `HS256` |
| `ACCESS_TOKEN_EXPIRE_MINUTES` | Session token validity | `1440` (24 hours) |
| `QR_CODE_EXPIRY_SECONDS` | Lifetime of attendance QR code | `60` |
| `OTP_EXPIRY_SECONDS` | Lifetime of attendance OTP | `120` |
| `MAX_ALLOWED_DISTANCE_METERS` | Permissible radius for geofence | `100` |

---

## 📌 Development Roadmap

- [x] Project initiation & architecture planning
- [x] Environment configuration & dependency setup
- [ ] Database modeling (Users, Roles, Attendance, Sessions, Subjects)
- [ ] Authentication system (JWT, password encryption, role authorization)
- [ ] Dynamic QR code & OTP generation services
- [ ] Geolocation verification API
- [ ] Frontend setup (React + Vite + Tailwind CSS)
- [ ] Teacher & Student dashboard interfaces
- [ ] Attendance analytics & export features (PDF/Excel)

---

## 📄 License
This project is proprietary and developed for academic and institutional deployment. All rights reserved.
