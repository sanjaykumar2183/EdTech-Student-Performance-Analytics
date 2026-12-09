-- =====================================================
-- TASK 4.1: OVERALL DROPOUT DISTRIBUTION
-- =====================================================

SELECT
    dropout_status,
    COUNT(*) AS total_students,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM students),
        2
    ) AS percentage
FROM students
GROUP BY dropout_status
ORDER BY total_students DESC;
-- =====================================================
-- TASK 4.2: DROPOUT RATE BY BATCH
-- =====================================================

SELECT
    batch,
    COUNT(*) AS total_students,
    COUNT(*) FILTER (
        WHERE dropout_status = 'Dropped Out'
    ) AS dropped_out_students,
    COUNT(*) FILTER (
        WHERE dropout_status = 'Enrolled'
    ) AS enrolled_students,
    ROUND(
        COUNT(*) FILTER (
            WHERE dropout_status = 'Dropped Out'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS dropout_percentage
FROM students
GROUP BY batch
ORDER BY dropout_percentage DESC;
-- =====================================================
-- Task 4.3: Dropout Analysis by Stream
-- Purpose: Compare dropout rates across Foundation, JEE Main, and JEE Advanced.

SELECT
    stream,
    COUNT(*) AS total_students,

    COUNT(*) FILTER (
        WHERE dropout_status = 'Dropped Out'
    ) AS dropped_out_students,

    COUNT(*) FILTER (
        WHERE dropout_status = 'Enrolled'
    ) AS enrolled_students,

    ROUND(
        COUNT(*) FILTER (
            WHERE dropout_status = 'Dropped Out'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS dropout_percentage

FROM students
GROUP BY stream
ORDER BY dropout_percentage DESC;
-- =====================================================
-- TASK 4.4: DROPOUT RATE BY SCHOLARSHIP CATEGORY
-- =====================================================

WITH scholarship_groups AS (
    SELECT
        student_id,
        dropout_status,
        CASE
            WHEN scholarship_pct = 0
                THEN 'No Scholarship'
            WHEN scholarship_pct BETWEEN 1 AND 25
                THEN 'Low (1-25%)'
            WHEN scholarship_pct BETWEEN 26 AND 50
                THEN 'Medium (26-50%)'
            WHEN scholarship_pct > 50
                THEN 'High (>50%)'
            ELSE 'Not Specified'
        END AS scholarship_category
    FROM students
)

SELECT
    scholarship_category,
    COUNT(*) AS total_students,
    COUNT(*) FILTER (
        WHERE dropout_status = 'Dropped Out'
    ) AS dropped_out_students,
    COUNT(*) FILTER (
        WHERE dropout_status = 'Enrolled'
    ) AS enrolled_students,
    ROUND(
        COUNT(*) FILTER (
            WHERE dropout_status = 'Dropped Out'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS dropout_percentage
FROM scholarship_groups
GROUP BY scholarship_category
ORDER BY dropout_percentage DESC;
-- =====================================================
-- TASK 4.5: DROPOUT TIMING ANALYSIS
-- =====================================================

SELECT
    dropout_week,
    COUNT(*) AS students_dropped_out,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM students
         WHERE dropout_status = 'Dropped Out'),
        2
    ) AS percentage_of_total_dropouts
FROM students
WHERE dropout_status = 'Dropped Out'
  AND dropout_week IS NOT NULL
GROUP BY dropout_week
ORDER BY dropout_week;
-- =====================================================
-- TASK 4.6: ACADEMIC PERFORMANCE COMPARISON
-- =====================================================

WITH student_performance AS (
    SELECT
        student_id,
        AVG(total_score) AS average_score,
        COUNT(test_id) AS tests_attempted
    FROM test_results
    GROUP BY student_id
)

SELECT
    s.dropout_status,
    COUNT(*) AS total_students,
    ROUND(
        AVG(sp.average_score),
        2
    ) AS average_performance_score,
    ROUND(
        AVG(sp.tests_attempted),
        2
    ) AS average_tests_attempted,
    ROUND(
        MIN(sp.average_score),
        2
    ) AS lowest_student_average,
    ROUND(
        MAX(sp.average_score),
        2
    ) AS highest_student_average
FROM students s
INNER JOIN student_performance sp
    ON s.student_id = sp.student_id
GROUP BY s.dropout_status
ORDER BY average_performance_score DESC;