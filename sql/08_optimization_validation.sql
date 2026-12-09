-- =====================================================
-- TASK 8.1: BASELINE QUERY PERFORMANCE
-- =====================================================

SELECT
    s.student_id,
    s.student_name,
    s.batch,

    (
        SELECT ROUND(AVG(tr.total_score)::NUMERIC, 2)
        FROM test_results tr
        WHERE tr.student_id = s.student_id
    ) AS average_score

FROM students s

ORDER BY average_score DESC;
-- =====================================================
-- TASK 8.2: QUERY EXECUTION PLAN ANALYSIS
-- =====================================================

EXPLAIN (ANALYZE, BUFFERS, VERBOSE)

SELECT
    s.student_id,
    s.student_name,
    s.batch,

    (
        SELECT ROUND(AVG(tr.total_score)::NUMERIC, 2)
        FROM test_results tr
        WHERE tr.student_id = s.student_id
    ) AS average_score

FROM students s

ORDER BY average_score DESC;
-- =====================================================
-- TASK 8.3: INDEX EFFECTIVENESS ANALYSIS
-- =====================================================

SELECT
    schemaname,
    tablename,
    indexname,
    indexdef

FROM pg_indexes

WHERE schemaname = 'public'

ORDER BY tablename, indexname;
-- INDEX USAGE STATISTICS

SELECT
    relname AS table_name,
    indexrelname AS index_name,
    idx_scan AS index_scans,
    idx_tup_read AS index_tuples_read,
    idx_tup_fetch AS index_tuples_fetched

FROM pg_stat_user_indexes

ORDER BY idx_scan DESC;
-- =====================================================
-- TASK 8.4: OPTIMIZED QUERY
-- =====================================================

WITH student_scores AS (

    SELECT
        student_id,
        ROUND(AVG(total_score)::NUMERIC, 2) AS average_score

    FROM test_results

    GROUP BY student_id

)

SELECT
    s.student_id,
    s.student_name,
    s.batch,
    ss.average_score

FROM students s

JOIN student_scores ss
    ON s.student_id = ss.student_id

ORDER BY ss.average_score DESC;
-- =====================================================
-- TASK 8.5: BEFORE-AND-AFTER RESULT VALIDATION
-- =====================================================

WITH baseline_result AS (

    SELECT
        s.student_id,
        s.student_name,
        s.batch,

        (
            SELECT ROUND(AVG(tr.total_score)::NUMERIC, 2)
            FROM test_results tr
            WHERE tr.student_id = s.student_id
        ) AS average_score

    FROM students s

),

optimized_result AS (

    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        ss.average_score

    FROM students s

    JOIN (
        SELECT
            student_id,
            ROUND(AVG(total_score)::NUMERIC, 2) AS average_score

        FROM test_results

        GROUP BY student_id

    ) ss

        ON s.student_id = ss.student_id

),

baseline_minus_optimized AS (

    SELECT * FROM baseline_result

    EXCEPT ALL

    SELECT * FROM optimized_result

),

optimized_minus_baseline AS (

    SELECT * FROM optimized_result

    EXCEPT ALL

    SELECT * FROM baseline_result

)

SELECT
    (SELECT COUNT(*) FROM baseline_result)
        AS baseline_records,

    (SELECT COUNT(*) FROM optimized_result)
        AS optimized_records,

    (SELECT COUNT(*) FROM baseline_minus_optimized)
        AS missing_from_optimized,

    (SELECT COUNT(*) FROM optimized_minus_baseline)
        AS missing_from_baseline,

    CASE

        WHEN NOT EXISTS (
            SELECT 1 FROM baseline_minus_optimized
        )
        AND NOT EXISTS (
            SELECT 1 FROM optimized_minus_baseline
        )

        THEN 'PASS - RESULTS MATCH'

        ELSE 'FAIL - RESULTS DIFFER'

    END AS validation_status;
    -- =====================================================
-- TASK 8.6: BASELINE PERFORMANCE MEASUREMENT
-- =====================================================

EXPLAIN (ANALYZE, BUFFERS)

SELECT
    s.student_id,
    s.student_name,
    s.batch,

    (
        SELECT ROUND(AVG(tr.total_score)::NUMERIC, 2)
        FROM test_results tr
        WHERE tr.student_id = s.student_id
    ) AS average_score

FROM students s

ORDER BY average_score DESC;
-- OPTIMIZED PERFORMANCE MEASUREMENT

EXPLAIN (ANALYZE, BUFFERS)

WITH student_scores AS (

    SELECT
        student_id,
        ROUND(AVG(total_score)::NUMERIC, 2) AS average_score

    FROM test_results

    GROUP BY student_id

)

SELECT
    s.student_id,
    s.student_name,
    s.batch,
    ss.average_score

FROM students s

JOIN student_scores ss
    ON s.student_id = ss.student_id

ORDER BY ss.average_score DESC;
