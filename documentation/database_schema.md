# Database Schema – EdTech Analytics

## 1. Database Overview

- **Database name:** `edtech_analytics`
- **DBMS:** PostgreSQL 16
- **Schema:** `public`
- **Main tables:** 5

The database stores student information, mock test details, student test performance, attendance records, and topic-level performance.

## 2. Tables and Columns

### 2.1 students

Stores student demographic, enrollment, batch, and dropout information.

| Column | Data type | Nullable |
|---|---|---|
| student_id | VARCHAR(12) | No |
| student_name | VARCHAR(80) | No |
| batch | VARCHAR(20) | Yes |
| stream | VARCHAR(30) | Yes |
| city | VARCHAR(40) | Yes |
| scholarship_pct | NUMERIC(5,2) | Yes |
| enrollment_date | DATE | Yes |
| dropout_status | VARCHAR(20) | Yes |
| dropout_week | INTEGER | Yes |

**Primary key:** `student_id`

### 2.2 mock_tests

Stores mock test information.

| Column | Data type | Nullable |
|---|---|---|
| test_id | VARCHAR(10) | No |
| test_date | DATE | No |
| test_name | VARCHAR(50) | Yes |
| max_total_score | INTEGER | Yes |

**Primary key:** `test_id`

### 2.3 test_results

Stores student scores and performance for each mock test.

| Column | Data type | Nullable |
|---|---|---|
| student_id | VARCHAR(12) | No |
| test_id | VARCHAR(10) | No |
| math_score | INTEGER | Yes |
| physics_score | INTEGER | Yes |
| chem_score | INTEGER | Yes |
| total_score | INTEGER | Yes |
| time_spent_mins | INTEGER | Yes |
| rank | INTEGER | Yes |

**Primary key:** `(student_id, test_id)`

**Foreign keys:**
- `student_id` references `students.student_id`
- `test_id` references `mock_tests.test_id`

### 2.4 attendance

Stores weekly attendance records for students.

| Column | Data type | Nullable |
|---|---|---|
| student_id | VARCHAR(12) | No |
| week_start | DATE | No |
| classes_attended | INTEGER | Yes |
| classes_held | INTEGER | Yes |
| attendance_pct | NUMERIC(5,2) | Yes |

**Primary key:** `(student_id, week_start)`

**Foreign key:** `student_id` references `students.student_id`

### 2.5 topic_results

Stores student performance at subject and topic level for each test.

| Column | Data type | Nullable |
|---|---|---|
| student_id | VARCHAR(12) | No |
| test_id | VARCHAR(10) | No |
| subject | VARCHAR(20) | No |
| topic | VARCHAR(50) | No |
| marks_obtained | INTEGER | Yes |
| max_marks | INTEGER | Yes |

**Primary key:** `(student_id, test_id, subject, topic)`

**Foreign keys:**
- `student_id` references `students.student_id`
- `test_id` references `mock_tests.test_id`

## 3. Table Relationships

The database uses primary keys and foreign keys to connect student records, tests, attendance, and performance data.

- One student can have multiple attendance records.
- One student can have multiple test results.
- One mock test can have results for multiple students.
- One student can have multiple topic-level results.
- One mock test can contain topic-level results for multiple students.

## 4. Data Integrity Constraints

The database enforces the following checks:

- Attendance classes attended must be greater than or equal to zero.
- Classes held must be greater than or equal to classes attended.
- Mathematics scores must be between 0 and 100.
- Physics scores must be between 0 and 100.
- Chemistry scores must be between 0 and 100.
- Topic marks obtained must be between zero and the maximum marks.

Primary keys prevent duplicate key combinations, while foreign keys maintain valid relationships between tables.

## 5. Schema Summary

| Item | Count |
|---|---:|
| Main tables | 5 |
| Total columns | 32 |
| Primary keys | 5 |
| Foreign keys | 5 |
| Check constraints | 6 |

## 6. Conclusion

The `edtech_analytics` database uses a relational structure to connect student information with attendance, mock test performance, and topic-level results. Primary keys, foreign keys, and check constraints support data integrity and enable meaningful analytical queries across the tables.