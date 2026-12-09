# EdTech Student Performance & Learning Analytics

## 1. Project Overview

The EdTech Student Performance & Learning Analytics project uses PostgreSQL and SQL to analyze student academic performance, attendance, mock test results, topic-level performance, and dropout patterns.

The objective is to transform educational data into meaningful insights that can support academic decision-making, student performance improvement, and retention strategies.

## 2. Project Objectives

- Analyze student academic performance across mock tests.
- Evaluate attendance patterns across students and batches.
- Identify performance trends and improvement patterns.
- Examine subject-wise and topic-wise performance.
- Investigate factors associated with student dropout.
- Develop evidence-based business recommendations.
- Apply SQL optimization and query validation techniques.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL 16 | Relational database |
| pgAdmin 4 | Database management and SQL execution |
| SQL | Data analysis and querying |
| Visual Studio Code | SQL scripts and project documentation |
| Markdown | Project documentation |

## 4. Database Overview

Database name: `edtech_analytics`

### Main Tables

| Table | Records | Description |
|---|---:|---|
| students | 1,000 | Student information |
| mock_tests | 12 | Mock test details |
| test_results | 11,606 | Student test performance |
| attendance | 50,046 | Student attendance records |
| topic_results | 174,090 | Subject and topic-level results |

### Analytical Views

- `attendance_summary`
- `student_attendance_summary`
- `student_learning_analytics`
- `student_performance_summary`
- `topic_performance_summary`
- `vw_mock_test_trend`
- `vw_student_attendance`
- `vw_student_performance`

## 5. Project Workflow

The project was completed through a structured 10-stage roadmap:

1. Database Setup and Data Quality
2. Student Performance Analysis
3. Attendance Analysis
4. Dropout Analysis
5. Mock Test Performance Trends
6. Subject & Topic Performance Analysis
7. Advanced SQL Analysis
8. SQL Query Optimization and Validation
9. Business Recommendations
10. Final Portfolio and Project Presentation

## 6. Key Analytical Areas

- Student performance classification
- Batch-wise and stream-wise comparisons
- Attendance and academic performance analysis
- Mock test performance trends
- Student improvement and consistency analysis
- Performance variability
- Subject and topic performance
- Dropout analysis
- Query execution plan analysis
- Index inspection and query optimization
- Evidence-based business recommendations

## 7. Business Value

The analysis supports educational institutions in:

- Identifying students who may need academic support.
- Monitoring attendance and identifying low-attendance groups.
- Understanding student performance trends.
- Identifying subjects and topics requiring additional attention.
- Recognizing student groups with higher dropout percentages.
- Prioritizing academic and student-retention interventions.

## 8. Project Structure

```text
EdTech-Student-Analytics/
├── README.md
├── sql/
├── insights/
├── screenshots/
├── documentation/
└── database_setup/
    ├── schema.sql
    ├── views.sql
    ├── SETUP.md
    └── data/
        ├── students.csv
        ├── mock_tests.csv
        ├── test_results.csv
        ├── attendance.csv
        └── topic_results.csv
```

## 9. How to Explore the Project

1. Review the SQL scripts in the `sql/` folder.
2. Read the corresponding stage documentation in `insights/`.
3. Review query outputs and evidence in `screenshots/`.
4. Use PostgreSQL and pgAdmin 4 to execute the SQL scripts against the project database.

## 10. Project Status

**Overall Project Status: COMPLETED**

All 10 stages of the EdTech Student Performance & Learning Analytics project have been completed, documented, reviewed, and validated.

The final portfolio includes:
- PostgreSQL database and SQL scripts.
- Nine stage-wise analytical reports.
- Query execution screenshots and evidence.
- Database schema and data dictionary.
- Executive summary and key business insights.
- Final project presentation.
- Project progress and validation documentation.

**Final validation and project sign-off: Completed.**

**Project Category:** Data Analytics / Business Analytics  
**Database:** PostgreSQL 16  
**Primary Language:** SQL

## 11. Database Reproducibility

The project includes a separate setup package to recreate the PostgreSQL database.

**Location:** `database_setup/`

Contents:
- `schema.sql` – creates the five database tables and constraints.
- `views.sql` – creates the eight analytical views.
- `data/` – contains the five CSV datasets.
- `SETUP.md` – provides step-by-step database restoration instructions.

### Rebuild validation

A separate database, `edtech_analytics_rebuild_test`, was successfully created using these files.

Validation confirmed:
- 5 tables created.
- 236,754 records imported.
- 8 views created.
- 16 constraints verified.
- Selected analytical outputs matched the original database.

The original `edtech_analytics` database was not modified.

### Dataset Note 
This portfolio project uses synthetic educational data to simulate student profiles, mock-test performance, attendance and topic-level results. The findings demonstrate analytical methods and should not be interpreted as actual institutional student outcomes.