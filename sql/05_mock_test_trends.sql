
-- ============================================================
-- STAGE 5: MOCK TEST PERFORMANCE TRENDS
-- Database: edtech_analytics
-- Tasks: 5.1 to 5.5
-- ============================================================


-- ============================================================
-- TASK 5.1: OVERALL MOCK TEST PERFORMANCE TRENDS
-- Purpose: Examine average scores across all mock tests.
-- ============================================================

SELECT
    mt.test_id,
    mt.test_name,
    mt.test_date,
    COUNT(tr.student_id) AS students_attempted,
    ROUND(AVG(tr.total_score), 2) AS average_score,
    ROUND(MIN(tr.total_score), 2) AS minimum_score,
    ROUND(MAX(tr.total_score), 2) AS maximum_score
FROM mock_tests mt
INNER JOIN test_results tr
    ON mt.test_id = tr.test_id
GROUP BY
    mt.test_id,
    mt.test_name,
    mt.test_date
ORDER BY mt.test_date, mt.test_id;

-- ============================================================
-- STAGE 5 - TASK 5.2
-- FIRST-TEST VS LAST-TEST PERFORMANCE
-- ============================================================

WITH ranked_tests AS (
    SELECT
        tr.student_id,
        tr.test_id,
        tr.total_score,
        mt.test_date,

        ROW_NUMBER() OVER (
            PARTITION BY tr.student_id
            ORDER BY mt.test_date ASC, tr.test_id ASC
        ) AS first_test_rank,

        ROW_NUMBER() OVER (
            PARTITION BY tr.student_id
            ORDER BY mt.test_date DESC, tr.test_id DESC
        ) AS last_test_rank

    FROM test_results AS tr
    INNER JOIN mock_tests AS mt
        ON tr.test_id = mt.test_id
),

student_first_last AS (
    SELECT
        student_id,

        MAX(total_score) FILTER (
            WHERE first_test_rank = 1
        ) AS first_test_score,

        MAX(total_score) FILTER (
            WHERE last_test_rank = 1
        ) AS last_test_score

    FROM ranked_tests
    GROUP BY student_id
)

SELECT
    COUNT(*) AS students_analyzed,

    ROUND(
        AVG(first_test_score),
        2
    ) AS average_first_test_score,

    ROUND(
        AVG(last_test_score),
        2
    ) AS average_last_test_score,

    ROUND(
        AVG(last_test_score - first_test_score),
        2
    ) AS average_score_change

FROM student_first_last;

-- ============================================================
-- STAGE 5 - TASK 5.3
-- STUDENT IMPROVEMENT AND DECLINE ANALYSIS
-- ============================================================

WITH ranked_tests AS (
    SELECT
        tr.student_id,
        tr.test_id,
        tr.total_score,
        mt.test_date,

        ROW_NUMBER() OVER (
            PARTITION BY tr.student_id
            ORDER BY mt.test_date ASC, tr.test_id ASC
        ) AS first_test_rank,

        ROW_NUMBER() OVER (
            PARTITION BY tr.student_id
            ORDER BY mt.test_date DESC, tr.test_id DESC
        ) AS last_test_rank

    FROM test_results AS tr
    INNER JOIN mock_tests AS mt
        ON tr.test_id = mt.test_id
),

student_first_last AS (
    SELECT
        student_id,

        MAX(total_score) FILTER (
            WHERE first_test_rank = 1
        ) AS first_test_score,

        MAX(total_score) FILTER (
            WHERE last_test_rank = 1
        ) AS last_test_score

    FROM ranked_tests
    GROUP BY student_id
),

student_classification AS (
    SELECT
        student_id,
        first_test_score,
        last_test_score,
        last_test_score - first_test_score AS score_change,

        CASE
            WHEN last_test_score > first_test_score
                THEN 'Improved'
            WHEN last_test_score < first_test_score
                THEN 'Declined'
            ELSE 'Unchanged'
        END AS performance_status

    FROM student_first_last
)

SELECT
    performance_status,
    COUNT(*) AS total_students,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage,

    ROUND(
        AVG(score_change),
        2
    ) AS average_score_change

FROM student_classification
GROUP BY performance_status
ORDER BY
    CASE performance_status
        WHEN 'Improved' THEN 1
        WHEN 'Declined' THEN 2
        WHEN 'Unchanged' THEN 3
    END;


-- ============================================================
-- TASK 5.4: BATCH-WISE PERFORMANCE TRENDS ACROSS TESTS
-- Purpose: Compare average test scores across batches for
-- each mock test.
-- ============================================================

SELECT
    mt.test_id,
    mt.test_name,
    mt.test_date,
    s.batch,
    COUNT(DISTINCT tr.student_id) AS students_attempted,
    ROUND(AVG(tr.total_score), 2) AS average_score
FROM test_results tr
INNER JOIN students s
    ON tr.student_id = s.student_id
INNER JOIN mock_tests mt
    ON tr.test_id = mt.test_id
GROUP BY
    mt.test_id,
    mt.test_name,
    mt.test_date,
    s.batch
ORDER BY
    mt.test_date,
    mt.test_id,
    s.batch;


-- ============================================================
-- TASK 5.5: OVERALL PERFORMANCE COMPARISON BY BATCH
-- Purpose: Compare batches using equal weight per student.
-- ============================================================

WITH student_averages AS (
    SELECT
        s.student_id,
        s.batch,
        AVG(tr.total_score) AS average_student_score
    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    GROUP BY
        s.student_id,
        s.batch
)
SELECT
    batch,
    COUNT(*) AS total_students,
    ROUND(AVG(average_student_score), 2) AS batch_average_score,
    ROUND(MIN(average_student_score), 2) AS lowest_student_average,
    ROUND(MAX(average_student_score), 2) AS highest_student_average
FROM student_averages
GROUP BY batch
ORDER BY batch_average_score DESC;
