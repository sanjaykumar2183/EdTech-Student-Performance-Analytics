# Data Dictionary – EdTech Analytics

## 1. Purpose

This document describes the columns in the `edtech_analytics` database, including their meanings and data types.

## 2. students

Contains student profile and enrollment information.

| Column | Data type | Description |
|---|---|---|
| student_id | VARCHAR(12) | Unique identifier for each student |
| student_name | VARCHAR(80) | Student's name |
| batch | VARCHAR(20) | Batch assigned to the student |
| stream | VARCHAR(30) | Academic stream of the student |
| city | VARCHAR(40) | Student's recorded city |
| scholarship_pct | NUMERIC(5,2) | Scholarship percentage recorded for the student |
| enrollment_date | DATE | Date of student enrollment |
| dropout_status | VARCHAR(20) | Recorded enrollment or dropout status |
| dropout_week | INTEGER | Week associated with the student's dropout record |

## 3. mock_tests

Contains information about mock tests conducted.

| Column | Data type | Description |
|---|---|---|
| test_id | VARCHAR(10) | Unique identifier for each mock test |
| test_date | DATE | Date of the mock test |
| test_name | VARCHAR(50) | Name of the mock test |
| max_total_score | INTEGER | Maximum total score for the test |

## 4. test_results

Contains student scores and performance information for each mock test.

| Column | Data type | Description |
|---|---|---|
| student_id | VARCHAR(12) | Identifies the student who attempted the test |
| test_id | VARCHAR(10) | Identifies the mock test |
| math_score | INTEGER | Marks obtained in Mathematics |
| physics_score | INTEGER | Marks obtained in Physics |
| chem_score | INTEGER | Marks obtained in Chemistry |
| total_score | INTEGER | Total marks obtained in the test |
| time_spent_mins | INTEGER | Time spent on the test, in minutes |
| rank | INTEGER | Recorded rank for the test |

## 5. attendance

Contains weekly student attendance information.

| Column | Data type | Description |
|---|---|---|
| student_id | VARCHAR(12) | Identifies the student |
| week_start | DATE | Starting date of the attendance week |
| classes_attended | INTEGER | Number of classes attended |
| classes_held | INTEGER | Total number of classes held |
| attendance_pct | NUMERIC(5,2) | Recorded attendance percentage |

## 6. topic_results

Contains student performance information at subject and topic level.

| Column | Data type | Description |
|---|---|---|
| student_id | VARCHAR(12) | Identifies the student |
| test_id | VARCHAR(10) | Identifies the mock test |
| subject | VARCHAR(20) | Subject associated with the result |
| topic | VARCHAR(50) | Topic associated with the result |
| marks_obtained | INTEGER | Marks obtained for the topic |
| max_marks | INTEGER | Maximum available marks for the topic |

## 7. Summary

The database contains five main tables covering:

- Student profiles and enrollment
- Mock test information
- Subject-wise test performance
- Weekly attendance
- Topic-level performance

These fields support student performance analysis, attendance analysis, learning progress tracking, and dropout analysis.