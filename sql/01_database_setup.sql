
-- =====================================================
-- PROJECT: EdTech Student Performance & Learning Analytics
-- STAGE 1: Database Setup and Data Quality
-- TASK 1: Verify Database Connection
-- =====================================================

-- Objective:
-- Confirm the active database, connected user,
-- and PostgreSQL server version.

SELECT
    current_database() AS database_name,
    current_user AS connected_user,
    version() AS postgresql_version;

-- =====================================================
-- TASK 2: Verify Database Tables
-- =====================================================

-- Objective:
-- Identify all base tables in the public schema.

SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- =====================================================
-- TASK 3: Inspect Table Columns and Data Types
-- =====================================================

-- Objective:
-- Inspect column names, data types and nullability
-- for all five project tables.

SELECT
    table_name,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name IN (
      'students',
      'mock_tests',
      'test_results',
      'attendance',
      'topic_results'
  )
ORDER BY table_name, ordinal_position;

-- =====================================================
-- TASK 4: Inspect Primary Keys, Foreign Keys and Constraints
-- =====================================================

-- Objective:
-- Identify constraints and accurately map their columns
-- and referenced tables across all five project tables.

SELECT
    t.relname AS table_name,
    c.conname AS constraint_name,

    CASE c.contype
        WHEN 'p' THEN 'PRIMARY KEY'
        WHEN 'f' THEN 'FOREIGN KEY'
        WHEN 'u' THEN 'UNIQUE'
        WHEN 'c' THEN 'CHECK'
        WHEN 'x' THEN 'EXCLUSION'
        ELSE c.contype::text
    END AS constraint_type,

    STRING_AGG(
        a.attname,
        ', ' ORDER BY cols.ordinality
    ) AS columns,

    rt.relname AS referenced_table,

    STRING_AGG(
        ra.attname,
        ', ' ORDER BY cols.ordinality
    ) AS referenced_columns,

    pg_get_constraintdef(c.oid) AS constraint_definition

FROM pg_constraint AS c

JOIN pg_class AS t
    ON c.conrelid = t.oid

JOIN pg_namespace AS n
    ON t.relnamespace = n.oid

LEFT JOIN pg_class AS rt
    ON c.confrelid = rt.oid

LEFT JOIN LATERAL
    UNNEST(c.conkey) WITH ORDINALITY
    AS cols(attnum, ordinality)
    ON TRUE

LEFT JOIN pg_attribute AS a
    ON a.attrelid = t.oid
    AND a.attnum = cols.attnum

LEFT JOIN LATERAL
    UNNEST(c.confkey) WITH ORDINALITY
    AS refcols(attnum, ordinality)
    ON refcols.ordinality = cols.ordinality

LEFT JOIN pg_attribute AS ra
    ON ra.attrelid = rt.oid
    AND ra.attnum = refcols.attnum

WHERE n.nspname = 'public'
    AND t.relname IN (
        'students',
        'mock_tests',
        'test_results',
        'attendance',
        'topic_results'
    )

GROUP BY
    t.relname,
    c.conname,
    c.contype,
    rt.relname,
    c.oid

ORDER BY
    t.relname,
    constraint_type,
    c.conname;

-- =====================================================
-- TASK 1.5: RECORD COUNT VERIFICATION
-- Objective: Count records in all five project tables.
-- =====================================================

SELECT 'attendance' AS table_name, COUNT(*) AS total_records
FROM attendance

UNION ALL

SELECT 'mock_tests', COUNT(*)
FROM mock_tests

UNION ALL

SELECT 'students', COUNT(*)
FROM students

UNION ALL

SELECT 'test_results', COUNT(*)
FROM test_results

UNION ALL

SELECT 'topic_results', COUNT(*)
FROM topic_results

ORDER BY table_name;
-- =====================================================
-- TASK 1.6: NULLABLE COLUMN INSPECTION
-- Objective: Identify columns that allow NULL values.
-- =====================================================

SELECT
    table_name,
    column_name,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name IN (
      'students',
      'mock_tests',
      'test_results',
      'attendance',
      'topic_results'
  )
  AND is_nullable = 'YES'
ORDER BY table_name, ordinal_position;
-- =====================================================
-- TASK 1.7: INDEX INSPECTION
-- Objective: Identify indexes created on project tables.
-- =====================================================

SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
  AND tablename IN (
      'students',
      'mock_tests',
      'test_results',
      'attendance',
      'topic_results'
  )
ORDER BY tablename, indexname;
-- =====================================================
-- TASK 1.8: VIEW INSPECTION
-- Objective: Identify views created in the project database.
-- =====================================================

SELECT
    schemaname AS schema_name,
    viewname AS view_name
FROM pg_views
WHERE schemaname = 'public'
ORDER BY viewname;
-- =====================================================
-- TASK 1.9: VIEW DEFINITION INSPECTION
-- Objective: Retrieve the SQL definitions of project views.
-- =====================================================

SELECT
    schemaname AS schema_name,
    viewname AS view_name,
    definition AS view_definition
FROM pg_views
WHERE schemaname = 'public'
ORDER BY viewname;
-- =====================================================
-- TASK 1.10: FINAL DATABASE STRUCTURE VERIFICATION
-- Objective: Verify the columns and data types of all
-- five project tables in the public schema.
-- =====================================================

SELECT
    table_name,
    COUNT(*) AS total_columns,
    STRING_AGG(
        column_name || ' (' || data_type || ')',
        ', ' ORDER BY ordinal_position
    ) AS column_details
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name IN (
      'students',
      'mock_tests',
      'test_results',
      'attendance',
      'topic_results'
  )
GROUP BY table_name
ORDER BY table_name;
