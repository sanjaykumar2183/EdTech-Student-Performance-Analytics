# Stage 1 – Database Setup and Data Quality

## Task 1.1: Database Connection Verification

### Objective
Verify that pgAdmin 4 is successfully connected to the intended PostgreSQL database.

### SQL Concepts Used
- `current_database()`
- `current_user`
- `version()`

### Execution Result

| Parameter | Result |
|---|---|
| Database | `edtech_analytics` |
| Connected User | `postgres` |
| PostgreSQL Version | 16.16 |
| Execution Status | Successful |
| Rows Returned | 1 |

### Interpretation
The PostgreSQL connection was successful. The active database is `edtech_analytics`, and the connected user is `postgres`.

### Conclusion
The database connection is verified and ready for further analysis.

### Status
Completed

---

## Task 1.2: Database Table Verification

### Objective
Identify and verify all base tables available in the public schema of the PostgreSQL database.

### SQL Concepts Used
- `information_schema.tables`
- `WHERE`
- `ORDER BY`

### Execution Result

| No. | Table Name |
|---:|---|
| 1 | attendance |
| 2 | mock_tests |
| 3 | students |
| 4 | test_results |
| 5 | topic_results |

**Total tables identified:** 5

**Execution status:** Successful

### Interpretation
The database contains all five expected base tables. These tables cover student information, mock tests, test results, attendance records and topic-level performance.

### Conclusion
The database table structure is present and ready for further schema and data-quality validation.

### Status
Completed

---

## Task 1.3: Table Columns and Data Types

### Objective
Inspect the columns, PostgreSQL data types and NULL constraints of all five database tables.

### SQL Concepts Used
- `information_schema.columns`
- `WHERE`
- `IN`
- `ORDER BY`
- `ordinal_position`

### Execution Result

| Table | Number of Columns |
|---|---:|
| attendance | 5 |
| mock_tests | 4 |
| students | 9 |
| test_results | 8 |
| topic_results | 6 |
| **Total** | **32** |

**Execution status:** Successful

**Rows returned:** 32

### Data Types Identified
- `character varying`
- `integer`
- `numeric`
- `date`

### Interpretation
The database contains 32 columns distributed across five tables. The schema uses data types for identifiers, descriptive fields, marks, counts, percentages and dates.

The `is_nullable` attribute identifies whether each column permits NULL values.

### Conclusion
The column structure and data types of all five tables have been inspected successfully. The schema information provides a baseline for subsequent constraint and data-quality validation.

### Status
Completed

---

## Task 1.4: Primary Keys, Foreign Keys and Constraints

### Objective
Inspect the database constraints applied to all five project tables and identify how the tables are connected through primary keys and foreign keys.

### SQL Concepts Used
- `pg_constraint`: Retrieves PostgreSQL constraint information.
- `PRIMARY KEY`: Uniquely identifies records in a table.
- `FOREIGN KEY`: Establishes relationships between tables.
- `CHECK`: Enforces specified conditions on column values.
- `STRING_AGG()`: Combines multiple column names into a single result.
- `pg_get_constraintdef()`: Displays the complete constraint definition.

### Execution Result

| Parameter | Result |
|---|---|
| Database | `edtech_analytics` |
| Schema | `public` |
| Tables inspected | 5 |
| Constraint records returned | 16 |
| Execution status | Successful |

### Constraints Identified

| Table | Constraint types identified |
|---|---|
| attendance | PRIMARY KEY, FOREIGN KEY, CHECK |
| mock_tests | PRIMARY KEY |
| students | PRIMARY KEY |
| test_results | PRIMARY KEY, FOREIGN KEY, CHECK |
| topic_results | PRIMARY KEY, FOREIGN KEY, CHECK |

### Important Observations

1. The `students` table uses `student_id` as its primary key.
2. The `mock_tests` table uses `test_id` as its primary key.
3. The `attendance` table uses a composite primary key consisting of `student_id` and `week_start`.
4. The `test_results` table uses a composite primary key consisting of `student_id` and `test_id`.
5. The `topic_results` table has a composite primary key consisting of `student_id`, `test_id`, `subject` and `topic`.
6. Foreign keys connect the related tables to `students` and `mock_tests`.
7. CHECK constraints are used to enforce data validation rules, including score, attendance and topic-mark conditions.

### Interpretation
The database uses primary keys to identify records and foreign keys to maintain relationships between related tables. Composite primary keys are used where a record is identified by a combination of columns rather than a single column.

CHECK constraints provide additional validation at the database level.

### Conclusion
The constraint inspection confirms that primary keys, foreign keys and CHECK constraints are defined across the five project tables. These constraints provide a foundation for relational integrity and basic data validation.

### Status
Completed after query execution and output verification.

---

## Task 1.5: Record Count Verification

### Objective
Verify the total number of records stored in each of the five project tables to establish the database's initial data-volume baseline.

### SQL Concepts Used
- `COUNT(*)` – Counts all records in a table.
- `UNION ALL` – Combines the record counts from multiple tables.
- `ORDER BY` – Sorts the output by table name.

### Execution Results

**Execution Status:** Successful

**Rows Returned:** 5

| Table Name | Total Records |
|---|---:|
| attendance | 50,046 |
| mock_tests | 12 |
| students | 1,000 |
| test_results | 11,606 |
| topic_results | 174,090 |
| **Total** | **236,754** |

### Interpretation
The database contains **236,754 records** distributed across five project tables.

- The `topic_results` table contains the largest number of records, with 174,090.
- The `attendance` table contains 50,046 records.
- The `test_results` table contains 11,606 records.
- The `students` table contains 1,000 student records.
- The `mock_tests` table contains 12 mock-test records.

These counts establish the initial data-volume baseline for subsequent analysis and data-quality validation.

### Conclusion
The record-count verification was executed successfully. All five project tables contain records, and their individual record counts have been documented.

### Status
Completed after successful query execution and output verification.

---

## Task 1.6: Nullable Column Inspection

### Objective
Identify columns in the five project tables that allow NULL values.

### SQL Concepts Used
- `information_schema.columns`
- `WHERE`
- `IN`
- `ORDER BY`

### Execution Results
- Execution Status: Successful
- Rows Returned: 20
- Columns allowing NULL values: 20

### Interpretation
The schema inspection identified 20 columns across the five project tables that allow NULL values.

The `is_nullable = YES` result indicates that these columns permit NULL values at the database schema level. It does not confirm that NULL values are actually present in the records.

Actual missing-value counts are examined separately during Stage 2: Data Quality Validation.

### Conclusion
The nullable-column inspection was completed successfully. The results provide an overview of which columns permit missing values and establish a reference for subsequent data-quality checks.

### Status
Completed after successful query execution and output verification.

---

## Task 1.7: Index Inspection

### Objective
Identify the indexes created on the five project tables and understand their purpose.

### SQL Concepts Used
- `pg_indexes`
- `SELECT`
- `WHERE`
- `IN`
- `ORDER BY`

### Execution Results
- Execution Status: Successful
- Rows Returned: 5
- Tables Inspected: 5
- Indexes Identified: 5
- Index Method: B-tree
- Index Type: Unique indexes associated with primary keys

### Important Observations
1. The `students` table has a primary-key index on `student_id`.
2. The `mock_tests` table has a primary-key index on `test_id`.
3. The `attendance` table has a composite primary-key index on `student_id` and `week_start`.
4. The `test_results` table has a composite primary-key index on `student_id` and `test_id`.
5. The `topic_results` table has a composite primary-key index.

### Interpretation
PostgreSQL automatically creates unique B-tree indexes to enforce primary-key constraints.

These indexes help PostgreSQL enforce uniqueness and can improve the performance of queries that search or join using the indexed columns.

### Conclusion
The index inspection successfully identified five primary-key indexes across the five project tables. This confirms that primary-key indexing is present throughout the database.

### Status
Completed after successful query execution and output verification.

---

## Task 1.8: View Inspection

### Objective
Identify all views created in the `public` schema of the `edtech_analytics` database.

### SQL Concepts Used
- `pg_views` system catalog
- `WHERE`
- `ORDER BY`
- Column aliases

### Execution Results
- Execution Status: Successful
- Rows Returned: 8
- Schema Inspected: `public`
- Views Identified: 8

### Identified Views

1. `attendance_summary`
2. `student_attendance_summary`
3. `student_learning_analytics`
4. `student_performance_summary`
5. `topic_performance_summary`
6. `vw_mock_test_trend`
7. `vw_student_attendance`
8. `vw_student_performance`

### Interpretation
The inspection identified eight views in the public schema. These views provide saved query structures for accessing attendance, student performance, learning analytics, topic performance, and mock-test trends.

The inspection confirms that these views exist. Their individual definitions and calculation logic have not yet been validated by this task.

### Conclusion
View inspection was completed successfully. Eight views were identified and documented for reference in subsequent analytical tasks.

### Status
Completed after successful query execution and output verification.

---

## Task 1.9: View Definition Inspection

### Objective
Retrieve and inspect the SQL definitions of all views created in the `public` schema of the project database.

### SQL Concepts Used
- `pg_views` – PostgreSQL system catalog view containing information about database views.
- `schemaname` – Identifies the schema in which a view exists.
- `viewname` – Retrieves the name of each view.
- `definition` – Retrieves the SQL query used to define each view.
- `WHERE` – Filters views belonging to the `public` schema.
- `ORDER BY` – Sorts the results alphabetically by view name.

### Execution Results
- Execution Status: Successful
- Rows Returned: 8
- Views Inspected: 8
- SQL Definitions Retrieved: 8
- Schema Inspected: `public`

### Identified Views

1. `attendance_summary`
2. `student_attendance_summary`
3. `student_learning_analytics`
4. `student_performance_summary`
5. `topic_performance_summary`
6. `vw_mock_test_trend`
7. `vw_student_attendance`
8. `vw_student_performance`

### Interpretation
The query successfully retrieved the SQL definitions of all eight views available in the `public` schema.

These definitions show the underlying SQL logic used to generate the saved analytical views. They provide useful reference information for understanding how student attendance, academic performance, topic-level performance, and mock-test trends are summarized.

### Important Observation
This inspection confirms that the eight views exist and their SQL definitions can be retrieved. However, the correctness of their calculations and analytical logic has not been independently validated by this inspection.

### Conclusion
View definition inspection was completed successfully. Eight existing database views were identified, and their SQL definitions were retrieved for reference during subsequent analytical stages.

### Status
Completed after successful query execution and output verification.

---

## Task 1.10: Final Database Structure Verification

### Objective
Perform a final verification of the five project tables, their column counts, and their column data types.

### SQL Concepts Used
- `information_schema.columns`
- `COUNT()`
- `STRING_AGG()`
- `GROUP BY`
- `ORDER BY`

### Execution Results

The query executed successfully and returned five rows.

| Table | Number of Columns |
|---|---:|
| attendance | 5 |
| mock_tests | 4 |
| students | 9 |
| test_results | 8 |
| topic_results | 6 |
| **Total** | **32** |

### Interpretation
The database contains five verified project tables with a total of 32 columns. The query also retrieved the column names and their corresponding data types.

### Conclusion
The final database structure verification query executed successfully. It provides a consolidated overview of the database schema and completes the planned database setup inspection tasks.

### Status
**Completed – Query executed successfully and returned five table records.**

---

## Stage 1 – Overall Conclusion

The database setup and initial structure inspection established the foundation for the EdTech Student Performance and Learning Analytics project.

The inspection covered:
- Database connection verification.
- Base table identification.
- Column and data-type inspection.
- Primary keys, foreign keys and CHECK constraints.
- Table record counts.
- Nullable columns.
- Index inspection.
- View identification.
- View definition retrieval.
- Final database structure verification.

The database contains five base tables, 32 columns, eight views and 236,754 records across the five base tables.

These checks establish the structural baseline for the subsequent data-quality, student-performance, attendance, mock-test, subject/topic and dropout analyses.

**Overall Stage 1 Status: COMPLETED**