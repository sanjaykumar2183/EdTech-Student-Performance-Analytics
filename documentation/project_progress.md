# Project Progress – EdTech Student Analytics

## 1. Project Overview

**Project:** EdTech Student Performance & Learning Analytics  
**Database:** `edtech_analytics`  
**DBMS:** PostgreSQL 16  
**Interface:** pgAdmin 4

The project analyses student academic performance, attendance, mock test trends, subject and topic performance, and dropout patterns using SQL.

The objective is to transform student-related data into meaningful analytical findings that can support academic monitoring, performance improvement and student-retention decisions.

**Database Summary:**
- Tables: 5
- Views: 8
- Total records: 236,754
- Total columns: 32

**Dataset note:** This portfolio project uses synthetic educational data to simulate student profiles, mock-test performance, attendance and topic-level results. The findings demonstrate analytical methods and should not be interpreted as actual institutional student outcomes.

## 2. Project Roadmap

The stage names below follow the project stage reports.

| Stage | Description | Status |
|---|---|---|
| 1 | Database Setup and Data Quality | Completed – documented |
| 2 | Student Performance Analysis | Completed – documented |
| 3 | Attendance Analysis | Completed – documented |
| 4 | Dropout Analysis | Completed – documented |
| 5 | Mock Test Performance Trends | Completed – documented |
| 6 | Subject & Topic Performance Analysis | Completed – documented |
| 7 | Advanced SQL Analysis | Completed – documented |
| 8 | SQL Query Optimization and Validation | Completed – documented |
| 9 | Business Recommendations | Completed – results and screenshots documented |
| 10 | Final Portfolio and Project Presentation | Completed – final portfolio and project sign-off complete |

**Note:** The completion statuses for Stages 1–8 reflect the existing project records and stage documentation. They do not independently certify that every SQL script has been rerun against the current live database.

## 3. Stage 10 – Final Portfolio Tasks

| Task | Description | Status |
|---|---|---|
| 10.1 | Final Project Structure and File Audit | Completed – project archive reviewed |
| 10.2 | Prepare Project README | Completed – README reviewed and updated |
| 10.3 | Prepare Executive Summary | Completed – updated with selected Stage 9 findings and synthetic-data disclaimer |
| 10.4 | Consolidate Key Business Insights | Completed – updated with Stage 9 findings |
| 10.5 | Create Project Presentation | Completed – 10-slide presentation included |
| 10.6 | Final Portfolio Review and Validation | Completed – final portfolio validation and project sign-off confirmed |

## 4. Documentation Files

The following documentation files are maintained as part of the project.

| File | Location | Purpose | Status |
|---|---|---|---|
| `README.md` | Project root | Introduces the project, objectives, database and project structure | Reviewed |
| `database_schema.md` | `documentation/` | Documents tables, columns, keys and relationships | Populated |
| `data_dictionary.md` | `documentation/` | Explains database columns and their meanings | Populated |
| `project_progress.md` | `documentation/` | Tracks project stages, tasks and completion status | Completed – final status documented |
| `executive_summary.md` | `insights/` | Summarises the project objectives, analytical findings and key outcomes | Updated |
| `key_business_insights.md` | `insights/` | Consolidates the main analytical findings and business insights | Updated |

## 5. Stage 9 Evidence Review

The result tables for Tasks 9.2–9.6 have been transcribed into `insights/stage_09_business_recommendations.md` using the pgAdmin screenshots supplied for review.

The screenshots are stored in `screenshots/stage_09/`.

| Task | Evidence and documentation status |
|---|---|
| 9.1 | KPI results documented; screenshot present |
| 9.2 | Nine batch-and-stream result rows documented; screenshot present |
| 9.3 | Three batch-level result rows documented; screenshot present |
| 9.4 | Nine batch-and-stream result rows documented; screenshot present |
| 9.5 | Fifteen subject-topic result rows documented; screenshot present |
| 9.6 | Nine batch-and-stream rows and all ten output fields documented using two screenshots; screenshots present |

**Evidence limitation:** Results were transcribed from the submitted pgAdmin screenshots. This review does not independently execute the SQL against the live PostgreSQL database.

## 6. Main Project Deliverables

- PostgreSQL database and SQL scripts for Stages 1–9.
- Stage-wise Markdown analysis reports.
- Stage-organized screenshots.
- Executive summary and key business insights.
- Project README.
- Final project presentation.
- Database schema documentation.
- Data dictionary.
- Project progress documentation.
- Synthetic dataset description and data preparation details.
- SQL query optimization and performance comparison documentation.

## 7. Cross-Document Review

The following cross-document consistency and documentation checks have been completed:

- **Stage naming consistency:** Verified that the stage names and sequence used in the README match the nine stage reports.
- **Project status consistency:** Checked that completion statuses across the README, `project_progress.md`, executive summary and presentation consistently reflect completion of all 10 project stages.
- **Stage 9 results consistency:** Updated the executive summary and key business insights using selected findings documented in `stage_09_business_recommendations.md`.
- **Stage 9 evidence traceability:** Checked that the documented results for Tasks 9.1–9.6 correspond to the submitted pgAdmin screenshot evidence recorded in `screenshots/stage_09/`.
- **Presentation consistency:** Reviewed the 10-slide presentation against the documented core KPIs, historical analysis, business insights and query optimization comparison.
- **Analytical report review:** Reviewed the Stage 1, Stage 6 and Stage 9 Markdown reports for the identified documentation corrections.
- **Database documentation coverage:** Checked that the database schema and data dictionary are included in the project documentation.
- **Synthetic-data disclosure:** Verified that synthetic educational data usage is disclosed consistently in the README, executive summary, project documentation and presentation (Slide 3).
- **Deliverable organization:** Checked the documented project structure for the SQL scripts, stage reports, screenshots, documentation files, executive summary, key business insights and final presentation.

**Review limitation:** These checks cover documentation consistency, evidence organization and portfolio completeness. They do not constitute a fresh execution of every SQL script against the live PostgreSQL database.

## 8. Current Project Status

All 10 project stages are completed and documented.

Stage 10 tasks 10.1–10.6 are completed.

The final portfolio review confirmed the presence and organization of the SQL scripts, stage reports, screenshots, documentation and presentation.

Existing pgAdmin execution evidence was retained. No fresh full rerun of all SQL scripts was performed during the final archive review.

The project owner confirmed the final database validation and project sign-off based on the existing project records and execution evidence.

**Current Overall Project Status: COMPLETED**

## 9. Final Validation

- [x] Project structure reviewed.
- [x] README reviewed and corrected.
- [x] All nine stage reports present.
- [x] All nine SQL scripts present.
- [x] Screenshot evidence organized.
- [x] Documentation reviewed.
- [x] Executive summary and key insights reviewed.
- [x] Ten-slide presentation reviewed.
- [x] Synthetic dataset usage clarified.
- [x] Stage 10 tasks 10.1–10.6 marked completed.
- [x] Final portfolio archive integrity checked.
- [x] Final project status and sign-off confirmed.
- [x] Synthetic dataset disclosure verified in the README, executive summary and project presentation.

**Final Portfolio Status: COMPLETED**

## 10. Final Goal and Project Sign-off

The objective of the project was to build, analyse, document and validate an EdTech Student Performance & Learning Analytics portfolio using PostgreSQL and SQL.

All 10 project stages have been completed. The analytical reports, SQL scripts, supporting screenshots, documentation, executive summary, key business insights and final presentation have been consolidated into the final portfolio.

The project owner has confirmed completion of the final database validation and project review. The archive review retained the existing pgAdmin execution evidence and did not perform a fresh full rerun of every SQL script.

**Final Project Status: COMPLETED – ALL 10 STAGES FINISHED AND FINAL PORTFOLIO READY.**

## Reproducibility Improvement – Completed

**Objective:** Make the EdTech Analytics database reproducible from the project files.

### Work completed
- Created `database_setup/schema.sql` to recreate the five database tables and their constraints.
- Created `database_setup/views.sql` to recreate all eight analytical views.
- Added the five original CSV datasets under `database_setup/data/`.
- Created `database_setup/SETUP.md` with database rebuild instructions.
- Created a separate database named `edtech_analytics_rebuild_test` to test the rebuild process.

### Validation
- Successfully recreated all five tables.
- Imported all 236,754 records.
- Successfully created all eight views.
- Verified all 16 constraints.
- Compared selected analytical outputs with the original database; the tested results matched.

### Status
**Completed – Reproducibility test successful for the structures, data counts, views, constraints, and selected analytical outputs tested.**

The original `edtech_analytics` database was not modified. Not every analytical query was re-executed during this test.
