-- =============================================================================
-- STUDENT ATTENDANCE MANAGEMENT SYSTEM (ClassTrack)
-- Database : student_attendance_db
-- Total Tables : 10
-- Engine   : PostgreSQL
-- =============================================================================

-- =============================================================================
-- SECTION 1: AUTHENTICATION & ACCESS CONTROL
-- =============================================================================

-- 1. user_accounts
CREATE TABLE user_accounts (
    account_id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email            VARCHAR(150) NOT NULL UNIQUE,
    password_hash    TEXT NOT NULL,
    role             SMALLINT NOT NULL CHECK (role IN (1, 2)), -- 1: Teacher / Staff, 2: Student
    is_active        BOOLEAN DEFAULT TRUE,
    created_at       TIMESTAMPTZ DEFAULT NOW()
);


-- =============================================================================
-- SECTION 2: ACADEMIC STRUCTURE (Departments, Semesters, Sections)
-- =============================================================================

-- 2. tbldepartments
CREATE TABLE tbldepartments (
    department_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name  VARCHAR(100) NOT NULL UNIQUE,
    department_code  VARCHAR(20) UNIQUE,
    created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- 3. tblsemesters
CREATE TABLE tblsemesters (
    semester_id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    semester_number  INTEGER NOT NULL UNIQUE,
    semester_name    VARCHAR(50) NOT NULL,
    created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- 4. tblsections
CREATE TABLE tblsections (
    section_id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    section_name     VARCHAR(20) NOT NULL,
    department_id    BIGINT NOT NULL,
    semester_id      BIGINT NOT NULL,
    created_at       TIMESTAMPTZ DEFAULT NOW(),

    -- Foreign Keys
    FOREIGN KEY (department_id) REFERENCES tbldepartments(department_id),
    FOREIGN KEY (semester_id) REFERENCES tblsemesters(semester_id),

    -- Constraints
    UNIQUE (section_name, department_id, semester_id),
    UNIQUE (section_id, department_id, semester_id)
);


-- =============================================================================
-- SECTION 3: USERS & PROFILES (Teachers & Students)
-- =============================================================================

-- 5. tblteachers
CREATE TABLE tblteachers (
    teacher_id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    teacher_code     VARCHAR(30) NOT NULL UNIQUE,
    full_name        VARCHAR(100) NOT NULL,
    email            VARCHAR(150) NOT NULL UNIQUE,
    phone            VARCHAR(15),
    department_id    BIGINT NOT NULL,
    account_id       BIGINT NOT NULL UNIQUE,
    created_at       TIMESTAMPTZ DEFAULT NOW(),

    -- Foreign Keys
    FOREIGN KEY (department_id) REFERENCES tbldepartments(department_id),
    FOREIGN KEY (account_id) REFERENCES user_accounts(account_id)
);

-- 6. tblstudents
CREATE TABLE tblstudents (
    student_id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    roll_number      VARCHAR(30) NOT NULL UNIQUE,
    full_name        VARCHAR(100) NOT NULL,
    email            VARCHAR(150) NOT NULL UNIQUE,
    phone            VARCHAR(15),
    section_id       BIGINT NOT NULL,
    account_id       BIGINT NOT NULL UNIQUE,
    created_at       TIMESTAMPTZ DEFAULT NOW(),

    -- Foreign Keys
    FOREIGN KEY (section_id) REFERENCES tblsections(section_id),
    FOREIGN KEY (account_id) REFERENCES user_accounts(account_id)
);


-- =============================================================================
-- SECTION 4: COURSES & TEACHER ASSIGNMENTS
-- =============================================================================

-- 7. tblsubjects
CREATE TABLE tblsubjects (
    subject_id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    subject_code     VARCHAR(30) NOT NULL UNIQUE,
    subject_name     VARCHAR(100) NOT NULL,
    department_id    BIGINT NOT NULL,
    semester_id      BIGINT NOT NULL,
    created_at       TIMESTAMPTZ DEFAULT NOW(),

    -- Foreign Keys
    FOREIGN KEY (department_id) REFERENCES tbldepartments(department_id),
    FOREIGN KEY (semester_id) REFERENCES tblsemesters(semester_id),

    -- Constraints
    UNIQUE (subject_name, department_id, semester_id),
    UNIQUE (subject_id, department_id, semester_id)
);

-- 8. tblteachersubjects (Teacher Course Allotment)
CREATE TABLE tblteachersubjects (
    assignment_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    teacher_id       BIGINT NOT NULL,
    subject_id       BIGINT NOT NULL,
    section_id       BIGINT NOT NULL,
    academic_year    VARCHAR(20) NOT NULL,
    created_at       TIMESTAMPTZ DEFAULT NOW(),

    -- Foreign Keys
    FOREIGN KEY (teacher_id) REFERENCES tblteachers(teacher_id),
    FOREIGN KEY (subject_id) REFERENCES tblsubjects(subject_id),
    FOREIGN KEY (section_id) REFERENCES tblsections(section_id),

    -- Constraints
    UNIQUE (teacher_id, subject_id, section_id, academic_year)
);


-- =============================================================================
-- SECTION 5: CLASS SESSIONS & ATTENDANCE
-- =============================================================================

-- 9. tblclass_sessions
CREATE TABLE tblclass_sessions (
    session_id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    assignment_id    BIGINT NOT NULL,
    session_date     DATE NOT NULL,
    start_time       TIME NOT NULL,
    end_time         TIME NOT NULL,
    created_at       TIMESTAMPTZ DEFAULT NOW(),

    -- Foreign Keys
    FOREIGN KEY (assignment_id) REFERENCES tblteachersubjects(assignment_id),

    -- Constraints
    CHECK (end_time > start_time)
);

-- 10. tblattendance
CREATE TABLE tblattendance (
    attendance_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    session_id       BIGINT NOT NULL,
    student_id       BIGINT NOT NULL,
    status           VARCHAR(20) NOT NULL,
    remarks          TEXT,
    marked_at        TIMESTAMPTZ DEFAULT NOW(),

    -- Foreign Keys
    FOREIGN KEY (session_id) REFERENCES tblclass_sessions(session_id),
    FOREIGN KEY (student_id) REFERENCES tblstudents(student_id),

    -- Constraints
    CHECK (status IN ('Present', 'Absent', 'Late', 'Excused')),
    UNIQUE (session_id, student_id)
);


-- =============================================================================
-- SECTION 6: PERFORMANCE INDEXES
-- =============================================================================

CREATE INDEX idx_students_section          ON tblstudents(section_id);
CREATE INDEX idx_teachers_department       ON tblteachers(department_id);
CREATE INDEX idx_teacher_subjects_teacher  ON tblteachersubjects(teacher_id);
CREATE INDEX idx_class_sessions_date       ON tblclass_sessions(session_date);
CREATE INDEX idx_attendance_student        ON tblattendance(student_id);
CREATE INDEX idx_attendance_session        ON tblattendance(session_id);

-- =============================================================================
-- END OF DATABASE TABLE CREATION
-- =============================================================================
