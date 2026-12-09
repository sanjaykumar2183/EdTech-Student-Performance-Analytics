# EdTech Student Analytics — Database Setup Guide

## 1. Requirements

- PostgreSQL 16
- pgAdmin 4
- The five original CSV dataset files

## 2. Create a New Database

Create a separate database named:

`edtech_analytics_rebuild_test`

Do not use or modify the original `edtech_analytics` database.

## 3. Create the Tables

Open Query Tool for the new database and execute:

`schema.sql`

This creates the five base tables and their constraints.

## 4. Import the CSV Files

Import the CSV files from `database_setup/data/` into their corresponding tables.

Import in this order to respect foreign-key dependencies:

1. students.csv → students
2. mock_tests.csv → mock_tests
3. test_results.csv → test_results
4. attendance.csv → attendance
5. topic_results.csv → topic_results

Use pgAdmin's Import/Export Data option. Select CSV format, enable the header option, and verify the column mapping.

## 5. Create the Views

After all five datasets have been imported successfully, execute:

`views.sql`

This creates the eight analytical views.

## 6. Verify the Database

Confirm the following base-table row counts:

| Table | Expected rows |
|---|---:|
| students | 1,000 |
| mock_tests | 12 |
| test_results | 11,606 |
| attendance | 50,046 |
| topic_results | 174,090 |

Confirm that all eight views exist.

## 7. Important Notes

- The dataset is synthetic and represents a simulated EdTech coaching institute.
- The original database must remain unchanged.
- The rebuild test database is used to verify reproducibility.
- Do not treat the rebuild as successful until the table counts, constraints, views, and analytical outputs have been validated.

## Rebuild Test and Validation

A separate database, `edtech_analytics_rebuild_test`, was created to test whether the project database could be rebuilt from the supplied files.

### Rebuild steps completed
1. Executed `schema.sql` successfully.
2. Imported all five original CSV files.
3. Verified all expected row counts: 236,754 records across five tables.
4. Executed `views.sql` successfully.
5. Verified that all eight views were created.
6. Verified all 16 constraints: 5 primary keys, 5 foreign keys, and 6 check constraints.

### Validation results
Selected analytical outputs were compared between the original `edtech_analytics` database and the rebuilt database. The following results matched:

- Student performance summary
- Student attendance summary
- Student dropout counts
- Subject-wise topic performance
- Mock test performance trends across all 12 tests

**Result:** The rebuild test was successful for the database structures, data counts, views, constraints, and selected analytical outputs tested.

**Note:** The original `edtech_analytics` database was not modified. Not every analytical query was re-executed as part of this rebuild test.

