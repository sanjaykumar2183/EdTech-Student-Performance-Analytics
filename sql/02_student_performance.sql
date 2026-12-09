-- =====================================================
-- STAGE 2: STUDENT PERFORMANCE ANALYSIS
-- =====================================================

-- TASK 2.1: OVERALL STUDENT PERFORMANCE SUMMARY
-- Objective: Calculate overall academic performance
-- using each student's average mock test score.

WITH student_averages AS (
    SELECT
        s.student_id,
        s.student_name,
        AVG(tr.total_score) AS average_score
    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    GROUP BY
        s.student_id,
        s.student_name
)

SELECT
    COUNT(*) AS total_students,
    ROUND(AVG(average_score), 2) AS overall_average_score,
    ROUND(MAX(average_score), 2) AS highest_student_average,
    ROUND(MIN(average_score), 2) AS lowest_student_average
FROM student_averages;
-- =====================================================
-- TASK 2.2: HIGHEST AND LOWEST STUDENT PERFORMANCE
-- Objective: Identify students with the highest and
-- lowest average mock test scores.
-- =====================================================

WITH student_averages AS (
    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        s.stream,
        COUNT(tr.test_id) AS tests_attempted,
        ROUND(AVG(tr.total_score), 2) AS average_score
    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    GROUP BY
        s.student_id,
        s.student_name,
        s.batch,
        s.stream
),

ranked_students AS (
    SELECT
        *,
        RANK() OVER (ORDER BY average_score DESC) AS highest_rank,
        RANK() OVER (ORDER BY average_score ASC) AS lowest_rank
    FROM student_averages
)

SELECT
    student_id,
    student_name,
    batch,
    stream,
    tests_attempted,
    average_score,
    highest_rank,
    lowest_rank
FROM ranked_students
WHERE highest_rank = 1
   OR lowest_rank = 1
ORDER BY average_score DESC;
-- =====================================================
-- TASK 2.3: STUDENT PERFORMANCE CLASSIFICATION
-- Objective: Classify students based on their average
-- mock test scores.
-- =====================================================

WITH student_averages AS (
    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        AVG(tr.total_score) AS average_score
    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    GROUP BY
        s.student_id,
        s.student_name,
        s.batch
),

classified_students AS (
    SELECT
        student_id,
        student_name,
        batch,
        average_score,
        CASE
            WHEN average_score >= 250 THEN 'Excellent'
            WHEN average_score >= 200 THEN 'Good'
            WHEN average_score >= 150 THEN 'Average'
            ELSE 'Needs Improvement'
        END AS performance_category
    FROM student_averages
)

SELECT
    performance_category,
    COUNT(*) AS total_students,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM classified_students
GROUP BY performance_category
ORDER BY
    CASE performance_category
        WHEN 'Excellent' THEN 1
        WHEN 'Good' THEN 2
        WHEN 'Average' THEN 3
        WHEN 'Needs Improvement' THEN 4
    END;
    -- =====================================================
-- TASK 2.4: AVERAGE STUDENT PERFORMANCE BY BATCH
-- Objective: Compare average student performance across batches.
-- =====================================================

WITH student_averages AS (
    SELECT
        s.student_id,
        s.batch,
        AVG(tr.total_score) AS average_score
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
    ROUND(AVG(average_score), 2) AS batch_average_score,
    ROUND(MIN(average_score), 2) AS lowest_student_average,
    ROUND(MAX(average_score), 2) AS highest_student_average
FROM student_averages
GROUP BY batch
ORDER BY batch;
-- =====================================================
-- TASK 2.5: STUDENTS ABOVE AND BELOW OVERALL AVERAGE
-- Objective: Compare individual student averages
-- with the overall average student score.
-- =====================================================

WITH student_averages AS (
    SELECT
        s.student_id,
        AVG(tr.total_score) AS average_score
    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    GROUP BY s.student_id
),
overall_average AS (
    SELECT
        AVG(average_score) AS overall_avg
    FROM student_averages
)
SELECT
    CASE
        WHEN sa.average_score > oa.overall_avg
            THEN 'Above Overall Average'
        WHEN sa.average_score < oa.overall_avg
            THEN 'Below Overall Average'
        ELSE 'Equal to Overall Average'
    END AS performance_group,
    COUNT(*) AS total_students,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM student_averages sa
CROSS JOIN overall_average oa
GROUP BY
    CASE
        WHEN sa.average_score > oa.overall_avg
            THEN 'Above Overall Average'
        WHEN sa.average_score < oa.overall_avg
            THEN 'Below Overall Average'
        ELSE 'Equal to Overall Average'
    END
ORDER BY performance_group;
-- =====================================================
-- TASK 2.6: AVERAGE STUDENT PERFORMANCE BY STREAM
-- Objective: Compare average student performance across streams.
-- =====================================================

WITH student_averages AS (
    SELECT
        s.student_id,
        s.stream,
        AVG(tr.total_score) AS average_score
    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    GROUP BY
        s.student_id,
        s.stream
)

SELECT
    stream,
    COUNT(*) AS total_students,
    ROUND(AVG(average_score), 2) AS stream_average_score,
    ROUND(MIN(average_score), 2) AS lowest_student_average,
    ROUND(MAX(average_score), 2) AS highest_student_average
FROM student_averages
GROUP BY stream
ORDER BY stream_average_score DESC;
