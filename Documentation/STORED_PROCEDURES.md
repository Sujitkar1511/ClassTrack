# ClassTrack — Stored Procedures & Functions Specification 📜

**Database:** `student_attendance_db` (PostgreSQL)  
**Schema Reference:** [Database/schema.sql](file:///d:/All_In_One/Project/ClassTrack/Database/schema.sql)  
**Core Collaborators:** Sujit Kar & Deepjyoti Das  
**Total Database Routines:** 49 (37 Stored Procedures + 12 Database Functions)  

---

## 📑 Summary Catalog

### 1. Authentication & User Management
| No. | SP / Function Name | Purpose & Description | Target Tables |
|:---:|:---|:---|:---|
| 1 | `sp_register_user()` | Create new Teacher or Student account with credentials | `user_accounts` |
| 2 | `sp_login_user()` | Retrieve credentials and verify user login state | `user_accounts` |
| 3 | `sp_get_user_profile()` | Fetch comprehensive profile based on user role | `user_accounts`, `tblteachers`, `tblstudents` |
| 4 | `sp_update_user_profile()` | Update contact and personal details for an account | `user_accounts`, `tblteachers`, `tblstudents` |
| 5 | `sp_change_password()` | Update security password hash for an account | `user_accounts` |
| 6 | `sp_deactivate_user()` | Toggle active/deactive status of a user account | `user_accounts` |

---

### 2. Teacher Management
| No. | SP / Function Name | Purpose & Description | Target Tables |
|:---:|:---|:---|:---|
| 7 | `sp_add_teacher()` | Create a new teacher record with department linkage | `tblteachers`, `user_accounts` |
| 8 | `sp_update_teacher()` | Update existing teacher information | `tblteachers` |
| 9 | `sp_delete_teacher()` | Soft-delete or remove a teacher record | `tblteachers`, `user_accounts` |
| 10 | `sp_get_all_teachers()` | Retrieve all teachers, optionally filtered by department | `tblteachers`, `tbldepartments` |
| 11 | `sp_get_teacher_details()` | Retrieve full profile details for a specific teacher | `tblteachers`, `tbldepartments`, `user_accounts` |
| 12 | `sp_get_teacher_assignments()` | List all subjects, sections, and years assigned to a teacher | `tblteachersubjects`, `tblsubjects`, `tblsections` |

---

### 3. Student Management
| No. | SP / Function Name | Purpose & Description | Target Tables |
|:---:|:---|:---|:---|
| 13 | `sp_add_student()` | Create a new student record linked to a section | `tblstudents`, `user_accounts` |
| 14 | `sp_update_student()` | Update student personal, roll number, or section details | `tblstudents` |
| 15 | `sp_delete_student()` | Soft-delete or remove a student record | `tblstudents`, `user_accounts` |
| 16 | `sp_get_all_students()` | Retrieve all registered students with pagination support | `tblstudents`, `tblsections`, `tbldepartments` |
| 17 | `sp_get_student_details()` | Fetch detailed student record including academic section | `tblstudents`, `tblsections`, `tblsemesters` |
| 18 | `sp_search_student()` | Search students by roll number or name (partial matching) | `tblstudents`, `tblsections` |
| 19 | `sp_get_students_by_section()` | List all students enrolled in a specific section | `tblstudents` |

---

### 4. Department, Semester, Section & Subject Management
| No. | SP / Function Name | Purpose & Description | Target Tables |
|:---:|:---|:---|:---|
| 20 | `sp_add_department()` | Create a new academic department | `tbldepartments` |
| 21 | `sp_get_departments()` | Retrieve all active departments | `tbldepartments` |
| 22 | `sp_add_semester()` | Create an academic semester entry | `tblsemesters` |
| 23 | `sp_get_semesters()` | Retrieve list of all semesters ordered by semester number | `tblsemesters` |
| 24 | `sp_add_section()` | Add a new section under a department and semester | `tblsections` |
| 25 | `sp_get_sections()` | List sections filtered by department and semester | `tblsections`, `tbldepartments`, `tblsemesters` |
| 26 | `sp_add_subject()` | Create a new curriculum subject | `tblsubjects` |
| 27 | `sp_get_subjects()` | Retrieve subjects by department and semester | `tblsubjects` |
| 28 | `sp_assign_teacher_subject()` | Assign a teacher to a subject, section, and academic year | `tblteachersubjects` |

---

### 5. Attendance Management *(Core Attendance Engine)*
| No. | SP / Function Name | Purpose & Description | Target Tables |
|:---:|:---|:---|:---|
| 29 | `sp_create_class_session()` | Open a new class session with date and time boundaries | `tblclass_sessions` |
| 30 | `sp_mark_attendance()` | Mark or upsert single student attendance status | `tblattendance` |
| 31 | `sp_bulk_mark_attendance()` | Mark attendance for an entire classroom via JSON array | `tblattendance` |
| 32 | `sp_update_attendance()` | Correct or override an existing attendance entry | `tblattendance` |
| 33 | `sp_get_attendance_by_session()` | Fetch complete student attendance sheet for a session | `tblattendance`, `tblstudents` |
| 34 | `sp_get_daily_attendance()` | Retrieve full attendance records for a specific calendar date | `tblattendance`, `tblclass_sessions` |
| 35 | `sp_get_student_attendance_history()` | Retrieve complete historical attendance log for a student | `tblattendance`, `tblclass_sessions`, `tblsubjects` |
| 36 | `sp_get_subject_attendance()` | List all attendance logs for a subject across all sessions | `tblattendance`, `tblclass_sessions`, `tblteachersubjects` |
| 37 | `sp_get_class_sessions()` | Fetch list of past and current class sessions for an assignment | `tblclass_sessions`, `tblteachersubjects` |

---

### 6. Attendance Reports & Calculation Functions
| No. | Function Name | Purpose & Description | Return Type |
|:---:|:---|:---|:---|
| 38 | `fn_get_student_attendance_percentage()` | Calculate overall or subject-specific percentage for a student | `NUMERIC(5,2)` |
| 39 | `fn_get_monthly_attendance_report()` | Generate monthly student-by-date attendance matrix | `TABLE` |
| 40 | `fn_get_daily_attendance_summary()` | Aggregated summary of Present, Absent, and Late for a day | `TABLE` |
| 41 | `fn_get_subject_attendance_percentage()` | Calculate overall attendance rate for a subject/section | `NUMERIC(5,2)` |
| 42 | `fn_get_total_present_classes()` | Total count of present classes attended by a student | `INTEGER` |
| 43 | `fn_get_total_absent_classes()` | Total count of absent classes for a student | `INTEGER` |
| 44 | `fn_get_low_attendance_students()` | Identify defaulter students with attendance below threshold (< 75%) | `TABLE` |
| 45 | `fn_get_class_attendance_summary()` | Statistical summary breakdown for a specific class session | `TABLE` |

---

### 7. Dashboard Functions
| No. | Function Name | Purpose & Description | Return Type |
|:---:|:---|:---|:---|
| 46 | `fn_get_teacher_dashboard()` | Today's schedule, active sessions, and student totals for teacher | `JSONB` |
| 47 | `fn_get_student_dashboard()` | Attendance percentage, upcoming classes, and alerts for student | `JSONB` |
| 48 | `fn_get_recent_attendance()` | List of the latest 5-10 conducted attendance sessions | `TABLE` |
| 49 | `fn_get_attendance_statistics()` | College-wide metrics and trend analytics for charts and graphs | `JSONB` |

---

## 🛠️ Detailed Technical Specifications

### 1. Authentication & User Management

#### 1.1 `sp_register_user`
- **Signature:**
  ```sql
  sp_register_user(
      IN  p_email         VARCHAR(150),
      IN  p_password_hash TEXT,
      IN  p_role          SMALLINT, -- 1: Teacher, 2: Student
      OUT o_account_id    BIGINT
  )
  ```
- **Description:** Inserts a record into `user_accounts` ensuring the email is unique and the role conforms to the check constraint `(role IN (1, 2))`. Returns the newly generated `account_id`.

#### 1.2 `sp_login_user`
- **Signature:**
  ```sql
  sp_login_user(
      IN  p_email         VARCHAR(150),
      OUT o_account_id    BIGINT,
      OUT o_password_hash TEXT,
      OUT o_role          SMALLINT,
      OUT o_is_active     BOOLEAN
  )
  ```
- **Description:** Fetches active account information by email for authentication and password hash verification.

#### 1.3 `sp_get_user_profile`
- **Signature:**
  ```sql
  sp_get_user_profile(
      IN p_account_id BIGINT
  ) RETURNS TABLE (...)
  ```
- **Description:** Returns account details and dynamically joins either `tblteachers` or `tblstudents` based on `user_accounts.role` to provide a complete user profile.

#### 1.4 `sp_update_user_profile`
- **Signature:**
  ```sql
  sp_update_user_profile(
      IN p_account_id BIGINT,
      IN p_full_name  VARCHAR(100),
      IN p_phone      VARCHAR(15)
  )
  ```
- **Description:** Updates the profile details (name and phone number) in the appropriate profile table (`tblteachers` or `tblstudents`) referenced by `account_id`.

#### 1.5 `sp_change_password`
- **Signature:**
  ```sql
  sp_change_password(
      IN p_account_id        BIGINT,
      IN p_new_password_hash TEXT
  )
  ```
- **Description:** Replaces the existing `password_hash` in `user_accounts` with a newly generated password hash.

#### 1.6 `sp_deactivate_user`
- **Signature:**
  ```sql
  sp_deactivate_user(
      IN p_account_id BIGINT,
      IN p_status     BOOLEAN
  )
  ```
- **Description:** Updates `user_accounts.is_active` to enable or suspend an account.

---

### 2. Teacher Management

#### 2.1 `sp_add_teacher`
- **Signature:**
  ```sql
  sp_add_teacher(
      IN  p_email         VARCHAR(150),
      IN  p_password_hash TEXT,
      IN  p_teacher_code  VARCHAR(30),
      IN  p_full_name     VARCHAR(100),
      IN  p_phone         VARCHAR(15),
      IN  p_department_id BIGINT,
      OUT o_teacher_id    BIGINT,
      OUT o_account_id    BIGINT
  )
  ```
- **Description:** Transactionally inserts an account into `user_accounts` (role = 1) and links it to a new record in `tblteachers`. Rollback on any constraint failure.

#### 2.2 `sp_update_teacher`
- **Signature:**
  ```sql
  sp_update_teacher(
      IN p_teacher_id    BIGINT,
      IN p_full_name     VARCHAR(100),
      IN p_phone         VARCHAR(15),
      IN p_department_id BIGINT
  )
  ```
- **Description:** Updates existing teacher information including contact number and department.

#### 2.3 `sp_delete_teacher`
- **Signature:**
  ```sql
  sp_delete_teacher(
      IN p_teacher_id BIGINT
  )
  ```
- **Description:** Safely disables or cascades deletion of the teacher record and associated `user_accounts` record.

#### 2.4 `sp_get_all_teachers`
- **Signature:**
  ```sql
  sp_get_all_teachers(
      IN p_department_id BIGINT DEFAULT NULL
  ) RETURNS TABLE (...)
  ```
- **Description:** Lists all teachers with their department names and codes. If `p_department_id` is supplied, filters results to that department.

#### 2.5 `sp_get_teacher_details`
- **Signature:**
  ```sql
  sp_get_teacher_details(
      IN p_teacher_id BIGINT
  ) RETURNS TABLE (...)
  ```
- **Description:** Returns full details of a specific teacher including department, contact details, and account status.

#### 2.6 `sp_get_teacher_assignments`
- **Signature:**
  ```sql
  sp_get_teacher_assignments(
      IN p_teacher_id    BIGINT,
      IN p_academic_year VARCHAR(20) DEFAULT NULL
  ) RETURNS TABLE (...)
  ```
- **Description:** Retrieves all subjects, semesters, and sections currently assigned to the teacher from `tblteachersubjects`.

---

### 3. Student Management

#### 3.1 `sp_add_student`
- **Signature:**
  ```sql
  sp_add_student(
      IN  p_email         VARCHAR(150),
      IN  p_password_hash TEXT,
      IN  p_roll_number   VARCHAR(30),
      IN  p_full_name     VARCHAR(100),
      IN  p_phone         VARCHAR(15),
      IN  p_section_id    BIGINT,
      OUT o_student_id    BIGINT,
      OUT o_account_id    BIGINT
  )
  ```
- **Description:** Transactionally creates an account in `user_accounts` (role = 2) and records student details in `tblstudents`.

#### 3.2 `sp_update_student`
- **Signature:**
  ```sql
  sp_update_student(
      IN p_student_id  BIGINT,
      IN p_roll_number VARCHAR(30),
      IN p_full_name   VARCHAR(100),
      IN p_phone       VARCHAR(15),
      IN p_section_id  BIGINT
  )
  ```
- **Description:** Updates student academic details, roll number, or assigned section.

#### 3.3 `sp_delete_student`
- **Signature:**
  ```sql
  sp_delete_student(
      IN p_student_id BIGINT
  )
  ```
- **Description:** Deactivates or removes a student record and associated user account.

#### 3.4 `sp_get_all_students`
- **Signature:**
  ```sql
  sp_get_all_students(
      IN p_section_id    BIGINT DEFAULT NULL,
      IN p_department_id BIGINT DEFAULT NULL
  ) RETURNS TABLE (...)
  ```
- **Description:** Returns a list of all enrolled students with optional section or department filtering.

#### 3.5 `sp_get_student_details`
- **Signature:**
  ```sql
  sp_get_student_details(
      IN p_student_id BIGINT
  ) RETURNS TABLE (...)
  ```
- **Description:** Retrieves complete profile information for a student including their section, department, and semester.

#### 3.6 `sp_search_student`
- **Signature:**
  ```sql
  sp_search_student(
      IN p_search_term VARCHAR(100)
  ) RETURNS TABLE (...)
  ```
- **Description:** Case-insensitive search on roll number or full name using pattern matching (`ILIKE`).

#### 3.7 `sp_get_students_by_section`
- **Signature:**
  ```sql
  sp_get_students_by_section(
      IN p_section_id BIGINT
  ) RETURNS TABLE (...)
  ```
- **Description:** Returns all active students enrolled in a specific section, ordered by roll number.

---

### 4. Department, Semester, Section & Subject Management

#### 4.1 `sp_add_department` & `sp_get_departments`
- **Description:** Creates a department with a unique code and retrieves the complete active department directory.

#### 4.2 `sp_add_semester` & `sp_get_semesters`
- **Description:** Adds an academic semester (e.g., Semester 1 through 8) and retrieves the ordered list of semesters.

#### 4.3 `sp_add_section` & `sp_get_sections`
- **Description:** Creates a section under a specific department and semester, and lists sections matching selected criteria.

#### 4.4 `sp_add_subject` & `sp_get_subjects`
- **Description:** Inserts a subject code and title mapped to a department/semester, and returns subject catalogs.

#### 4.5 `sp_assign_teacher_subject`
- **Signature:**
  ```sql
  sp_assign_teacher_subject(
      IN  p_teacher_id    BIGINT,
      IN  p_subject_id    BIGINT,
      IN  p_section_id    BIGINT,
      IN  p_academic_year VARCHAR(20),
      OUT o_assignment_id BIGINT
  )
  ```
- **Description:** Creates an allotment in `tblteachersubjects` enforced by the unique constraint on `(teacher_id, subject_id, section_id, academic_year)`.

---

### 5. Attendance Management (Core Engine)

#### 5.1 `sp_create_class_session`
- **Signature:**
  ```sql
  sp_create_class_session(
      IN  p_assignment_id BIGINT,
      IN  p_session_date  DATE,
      IN  p_start_time    TIME,
      IN  p_end_time      TIME,
      OUT o_session_id    BIGINT
  )
  ```
- **Description:** Opens a class session with validation check `(end_time > start_time)`. Returns the generated `session_id`.

#### 5.2 `sp_mark_attendance`
- **Signature:**
  ```sql
  sp_mark_attendance(
      IN p_session_id BIGINT,
      IN p_student_id BIGINT,
      IN p_status     VARCHAR(20), -- 'Present', 'Absent', 'Late', 'Excused'
      IN p_remarks    TEXT DEFAULT NULL
  )
  ```
- **Description:** Records or updates individual student attendance via PostgreSQL `ON CONFLICT (session_id, student_id) DO UPDATE` (Upsert).

#### 5.3 `sp_bulk_mark_attendance`
- **Signature:**
  ```sql
  sp_bulk_mark_attendance(
      IN p_session_id       BIGINT,
      IN p_attendance_data  JSONB
      -- Format: [{"student_id": 1, "status": "Present", "remarks": ""}, ...]
  )
  ```
- **Description:** Unnests a JSONB array and executes a set-based bulk upsert into `tblattendance` in a single transaction for maximum performance.

#### 5.4 `sp_update_attendance`
- **Signature:**
  ```sql
  sp_update_attendance(
      IN p_attendance_id BIGINT,
      IN p_new_status    VARCHAR(20),
      IN p_remarks       TEXT
  )
  ```
- **Description:** Allows teachers to modify a recorded status (e.g., from 'Absent' to 'Present' or 'Excused') and append audit remarks.

#### 5.5 `sp_get_attendance_by_session`
- **Signature:**
  ```sql
  sp_get_attendance_by_session(
      IN p_session_id BIGINT
  ) RETURNS TABLE (...)
  ```
- **Description:** Outputs roll call sheet for a session with student names, roll numbers, attendance status, and timestamp.

#### 5.6 `sp_get_daily_attendance`
- **Signature:**
  ```sql
  sp_get_daily_attendance(
      IN p_date          DATE,
      IN p_department_id BIGINT DEFAULT NULL
  ) RETURNS TABLE (...)
  ```
- **Description:** Aggregates all sessions and attendance records conducted across an institution on a specific calendar date.

#### 5.7 `sp_get_student_attendance_history`
- **Signature:**
  ```sql
  sp_get_student_attendance_history(
      IN p_student_id BIGINT,
      IN p_subject_id BIGINT DEFAULT NULL
  ) RETURNS TABLE (...)
  ```
- **Description:** Returns the chronological log of all class sessions attended by a student, with date, time, subject, and status.

#### 5.8 `sp_get_subject_attendance`
- **Signature:**
  ```sql
  sp_get_subject_attendance(
      IN p_subject_id BIGINT,
      IN p_section_id BIGINT
  ) RETURNS TABLE (...)
  ```
- **Description:** Summarizes attendance by subject and section across all conducted lecture sessions.

#### 5.9 `sp_get_class_sessions`
- **Signature:**
  ```sql
  sp_get_class_sessions(
      IN p_assignment_id BIGINT
  ) RETURNS TABLE (...)
  ```
- **Description:** Lists all sessions conducted under a specific teacher-subject allotment.

---

### 6. Attendance Reports & Calculation Functions

#### 6.1 `fn_get_student_attendance_percentage`
- **Signature:**
  ```sql
  fn_get_student_attendance_percentage(
      p_student_id BIGINT,
      p_subject_id BIGINT DEFAULT NULL
  ) RETURNS NUMERIC(5, 2)
  ```
- **Calculation:**
  $$\text{Percentage} = \left(\frac{\text{Count of 'Present' and 'Late'}}{\text{Total Sessions Held}}\right) \times 100$$

#### 6.2 `fn_get_monthly_attendance_report`
- **Signature:**
  ```sql
  fn_get_monthly_attendance_report(
      p_year       INTEGER,
      p_month      INTEGER,
      p_section_id BIGINT
  ) RETURNS TABLE (...)
  ```
- **Description:** Builds a pivot/matrix report showing daily attendance status for every student enrolled in the section over the month.

#### 6.3 `fn_get_daily_attendance_summary`
- **Signature:**
  ```sql
  fn_get_daily_attendance_summary(
      p_date DATE
  ) RETURNS TABLE (
      total_sessions INT,
      total_present  INT,
      total_absent   INT,
      total_late     INT,
      overall_pct    NUMERIC
  )
  ```
- **Description:** Provides institution-wide daily metrics for administrators and principals.

#### 6.4 `fn_get_subject_attendance_percentage`
- **Signature:**
  ```sql
  fn_get_subject_attendance_percentage(
      p_subject_id BIGINT,
      p_section_id BIGINT
  ) RETURNS NUMERIC(5, 2)
  ```
- **Description:** Returns the class-wide average attendance rate for a given course subject and section.

#### 6.5 `fn_get_total_present_classes` & `fn_get_total_absent_classes`
- **Signature:**
  ```sql
  fn_get_total_present_classes(p_student_id BIGINT, p_subject_id BIGINT DEFAULT NULL) RETURNS INTEGER;
  fn_get_total_absent_classes(p_student_id BIGINT, p_subject_id BIGINT DEFAULT NULL) RETURNS INTEGER;
  ```
- **Description:** Scalar helper functions returning absolute counts of present or absent classes.

#### 6.6 `fn_get_low_attendance_students`
- **Signature:**
  ```sql
  fn_get_low_attendance_students(
      p_subject_id BIGINT,
      p_section_id BIGINT,
      p_threshold  NUMERIC DEFAULT 75.0
  ) RETURNS TABLE (
      student_id  BIGINT,
      roll_number VARCHAR(30),
      full_name   VARCHAR(100),
      percentage  NUMERIC(5, 2)
  )
  ```
- **Description:** Identifies all students falling below the mandatory attendance threshold (default: 75%).

#### 6.7 `fn_get_class_attendance_summary`
- **Signature:**
  ```sql
  fn_get_class_attendance_summary(
      p_session_id BIGINT
  ) RETURNS TABLE (
      present_count INT,
      absent_count  INT,
      late_count    INT,
      excused_count INT,
      attendance_percentage NUMERIC(5, 2)
  )
  ```
- **Description:** Summary distribution breakdown immediately after a session is closed.

---

### 7. Dashboard Functions

#### 7.1 `fn_get_teacher_dashboard`
- **Signature:**
  ```sql
  fn_get_teacher_dashboard(
      p_teacher_id BIGINT
  ) RETURNS JSONB
  ```
- **Returns JSON:**
  - `assigned_subjects`: Count of active courses
  - `today_schedule`: Array of upcoming classes for today
  - `recent_sessions`: Latest sessions with attendance percentages
  - `pending_corrections`: Count of pending review requests

#### 7.2 `fn_get_student_dashboard`
- **Signature:**
  ```sql
  fn_get_student_dashboard(
      p_student_id BIGINT
  ) RETURNS JSONB
  ```
- **Returns JSON:**
  - `overall_attendance_pct`: Cumulative percentage across all courses
  - `subject_breakdown`: Array of subjects with attended/total counts and percentages
  - `low_attendance_warning`: Boolean alert if overall or any subject is < 75%
  - `recent_activity`: Last 5 marked attendance entries

#### 7.3 `fn_get_recent_attendance`
- **Signature:**
  ```sql
  fn_get_recent_attendance(
      p_limit INTEGER DEFAULT 10
  ) RETURNS TABLE (...)
  ```
- **Description:** Retrieves the latest completed attendance sessions with teacher name, subject, and total present count.

#### 7.4 `fn_get_attendance_statistics`
- **Signature:**
  ```sql
  fn_get_attendance_statistics(
      p_department_id BIGINT DEFAULT NULL
  ) RETURNS JSONB
  ```
- **Returns JSON:** High-level attendance trends, weekday distribution patterns, and semester-level comparison metrics for UI charts and dashboards.

---

## 📌 Implementation Priority Roadmap

| Phase | Procedures / Functions | Domain | Priority |
|:---|:---|:---|:---|
| **Phase 1** | SP 1–6, 7, 13 | Authentication & User Provisioning | 🔴 Critical |
| **Phase 2** | SP 20–28 | Academic Structure & Teacher Allotment | 🔴 Critical |
| **Phase 3** | SP 29–33 | Core Session Creation & Attendance Upsert | 🔴 Critical |
| **Phase 4** | SP 8–12, 14–19, 34–37 | Entity Management & History Queries | 🟡 High |
| **Phase 5** | FN 38, 41, 42, 43, 45 | Statistical Calculation Helpers | 🟡 High |
| **Phase 6** | FN 46, 47 | Teacher & Student Dashboard Endpoints | 🟡 Medium |
| **Phase 7** | FN 39, 40, 44, 48, 49 | Reporting, Threshold Alerts & Charts | 🟢 Low |

---
*Official specification reference maintained for the backend and database architecture of ClassTrack.*
