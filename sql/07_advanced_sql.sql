-- =====================================================
-- Task 7.1: Rank Students Within Each Batch
-- Objective: Rank students by average mock-test score
--            separately within each batch.
-- Concepts: CTE, AVG(), RANK(), PARTITION BY
-- =====================================================

WITH student_performance AS (
    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        ROUND(AVG(tr.total_score), 2) AS average_score
    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    GROUP BY
        s.student_id,
        s.student_name,
        s.batch
)

SELECT
    student_id,
    student_name,
    batch,
    average_score,
    RANK() OVER (
        PARTITION BY batch
        ORDER BY average_score DESC
    ) AS batch_rank
FROM student_performance
ORDER BY
    batch,
    batch_rank;
    -- =====================================================
-- Task 7.2: Find Each Student's Latest Mock Test
-- Objective: Retrieve the latest mock-test record
-- for each student using ROW_NUMBER().
-- =====================================================

WITH ranked_tests AS (
    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        mt.test_id,
        mt.test_name,
        mt.test_date,
        tr.total_score,

        ROW_NUMBER() OVER (
            PARTITION BY s.student_id
            ORDER BY mt.test_date DESC, mt.test_id DESC
        ) AS test_rank

    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    INNER JOIN mock_tests mt
        ON tr.test_id = mt.test_id
)

SELECT
    student_id,
    student_name,
    batch,
    test_id,
    test_name,
    test_date,
    total_score
FROM ranked_tests
WHERE test_rank = 1
ORDER BY student_id;
-- =====================================================
-- Task 7.3: Student Performance Quartiles Within Each Batch
-- Objective: Divide students into four performance
-- groups within each batch using NTILE().
-- =====================================================

WITH student_performance AS (
    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        ROUND(AVG(tr.total_score), 2) AS average_score
    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    GROUP BY
        s.student_id,
        s.student_name,
        s.batch
),

quartile_analysis AS (
    SELECT
        student_id,
        student_name,
        batch,
        average_score,

        NTILE(4) OVER (
            PARTITION BY batch
            ORDER BY average_score DESC
        ) AS performance_quartile

    FROM student_performance
)

SELECT
    student_id,
    student_name,
    batch,
    average_score,
    performance_quartile
FROM quartile_analysis
ORDER BY
    batch,
    performance_quartile,
    average_score DESC;
    -- =====================================================
-- Task 7.4: Consecutive Mock-Test Performance Changes
-- =====================================================

WITH test_progress AS (
    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        mt.test_id,
        mt.test_name,
        mt.test_date,
        tr.total_score,

        LAG(tr.total_score) OVER (
            PARTITION BY s.student_id
            ORDER BY mt.test_date, mt.test_id
        ) AS previous_score,

        LAG(mt.test_name) OVER (
            PARTITION BY s.student_id
            ORDER BY mt.test_date, mt.test_id
        ) AS previous_test_name

    FROM students s
    INNER JOIN test_results tr
        ON s.student_id = tr.student_id
    INNER JOIN mock_tests mt
        ON tr.test_id = mt.test_id
),

score_changes AS (
    SELECT
        *,
        total_score - previous_score AS score_change,

        CASE
            WHEN total_score > previous_score THEN 'Improved'
            WHEN total_score < previous_score THEN 'Declined'
            WHEN total_score = previous_score THEN 'No Change'
            ELSE 'First Test'
        END AS performance_status

    FROM test_progress
)

SELECT
    student_id,
    student_name,
    batch,
    previous_test_name,
    test_name AS current_test,
    previous_score,
    total_score AS current_score,
    score_change,
    performance_status

FROM score_changes
WHERE previous_score IS NOT NULL
ORDER BY
    student_id,
    test_date;
    WITH test_progress AS (
    SELECT
        tr.student_id,
        mt.test_date,
        tr.total_score,
        LAG(tr.total_score) OVER (
            PARTITION BY tr.student_id
            ORDER BY mt.test_date, mt.test_id
        ) AS previous_score
    FROM test_results tr
    JOIN mock_tests mt
        ON tr.test_id = mt.test_id
),
score_changes AS (
    SELECT
        CASE
            WHEN total_score > previous_score THEN 'Improved'
            WHEN total_score < previous_score THEN 'Declined'
            WHEN total_score = previous_score THEN 'No Change'
        END AS performance_status
    FROM test_progress
    WHERE previous_score IS NOT NULL
)
SELECT
    performance_status,
    COUNT(*) AS comparison_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM score_changes
GROUP BY performance_status
ORDER BY comparison_count DESC;


-- ============================================================
-- STAGE 7: ADVANCED SQL ANALYSIS
-- TASK 7.5: STUDENT-LEVEL PERFORMANCE CONSISTENCY ANALYSIS
-- ============================================================


-- ------------------------------------------------------------
-- QUERY 1: INDIVIDUAL STUDENT IMPROVEMENT ANALYSIS
-- Purpose:
-- Compare each student's consecutive mock-test scores and
-- calculate the number of improved, declined, and unchanged
-- comparisons.
-- ------------------------------------------------------------

WITH test_progress AS (
    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        mt.test_id,
        mt.test_name,
        mt.test_date,
        tr.total_score,

        LAG(tr.total_score) OVER (
            PARTITION BY s.student_id
            ORDER BY mt.test_date, mt.test_id
        ) AS previous_score

    FROM students s
    JOIN test_results tr
        ON s.student_id = tr.student_id
    JOIN mock_tests mt
        ON tr.test_id = mt.test_id
),

score_changes AS (
    SELECT
        student_id,
        student_name,
        batch,
        test_name,
        test_date,
        previous_score,
        total_score AS current_score,
        total_score - previous_score AS score_change,

        CASE
            WHEN total_score > previous_score THEN 'Improved'
            WHEN total_score < previous_score THEN 'Declined'
            WHEN total_score = previous_score THEN 'No Change'
        END AS performance_status

    FROM test_progress
    WHERE previous_score IS NOT NULL
)

SELECT
    student_id,
    student_name,
    batch,
    test_name AS current_test,
    previous_score,
    current_score,
    score_change,
    performance_status

FROM score_changes
ORDER BY
    student_id,
    test_date;


-- ------------------------------------------------------------
-- QUERY 2: STUDENT IMPROVEMENT GROUP SUMMARY
-- Purpose:
-- Group students according to the percentage of consecutive
-- mock-test comparisons in which they improved.
--
-- High Improvement: 75% or more
-- Moderate Improvement: 50% to below 75%
-- Low Improvement: Below 50%
-- ------------------------------------------------------------

WITH test_progress AS (
    SELECT
        s.student_id,
        s.student_name,
        s.batch,
        mt.test_id,
        mt.test_date,
        tr.total_score,

        LAG(tr.total_score) OVER (
            PARTITION BY s.student_id
            ORDER BY mt.test_date, mt.test_id
        ) AS previous_score

    FROM students s
    JOIN test_results tr
        ON s.student_id = tr.student_id
    JOIN mock_tests mt
        ON tr.test_id = mt.test_id
),

score_changes AS (
    SELECT
        student_id,
        CASE
            WHEN total_score > previous_score THEN 'Improved'
            WHEN total_score < previous_score THEN 'Declined'
            WHEN total_score = previous_score THEN 'No Change'
        END AS performance_status

    FROM test_progress
    WHERE previous_score IS NOT NULL
),

student_changes AS (
    SELECT
        student_id,
        COUNT(*) AS comparisons,

        COUNT(*) FILTER (
            WHERE performance_status = 'Improved'
        ) AS improved_count,

        COUNT(*) FILTER (
            WHERE performance_status = 'Declined'
        ) AS declined_count,

        COUNT(*) FILTER (
            WHERE performance_status = 'No Change'
        ) AS unchanged_count,

        ROUND(
            COUNT(*) FILTER (
                WHERE performance_status = 'Improved'
            ) * 100.0 / COUNT(*),
            2
        ) AS improvement_percentage

    FROM score_changes
    GROUP BY student_id
),

student_rates AS (
    SELECT
        student_id,
        comparisons,
        improved_count,
        declined_count,
        unchanged_count,
        improvement_percentage,

        CASE
            WHEN improvement_percentage >= 75
                THEN 'High Improvement (75% or more)'

            WHEN improvement_percentage >= 50
                THEN 'Moderate Improvement (50% to below 75%)'

            ELSE 'Low Improvement (below 50%)'
        END AS improvement_group

    FROM student_changes
)

SELECT
    improvement_group,
    COUNT(*) AS student_count,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage

FROM student_rates
GROUP BY improvement_group
ORDER BY student_count DESC;
-- Task 7.6: Latest Performance Compared with Historical Average

WITH ranked_tests AS (
    SELECT
        tr.student_id,
        s.student_name,
        s.batch,
        mt.test_name,
        mt.test_date,
        tr.total_score,
        ROW_NUMBER() OVER (
            PARTITION BY tr.student_id
            ORDER BY mt.test_date DESC, mt.test_id DESC
        ) AS test_rank
    FROM test_results tr
    JOIN students s
        ON tr.student_id = s.student_id
    JOIN mock_tests mt
        ON tr.test_id = mt.test_id
),

latest_scores AS (
    SELECT
        student_id,
        student_name,
        batch,
        test_name AS latest_test,
        total_score AS latest_score
    FROM ranked_tests
    WHERE test_rank = 1
),

historical_averages AS (
    SELECT
        student_id,
        ROUND(AVG(total_score), 2) AS historical_average
    FROM ranked_tests
    WHERE test_rank > 1
    GROUP BY student_id
),

performance_comparison AS (
    SELECT
        l.student_id,
        l.student_name,
        l.batch,
        l.latest_test,
        l.latest_score,
        h.historical_average,
        ROUND(
            l.latest_score - h.historical_average,
            2
        ) AS score_difference
    FROM latest_scores l
    JOIN historical_averages h
        ON l.student_id = h.student_id
)

SELECT
    *,
    CASE
        WHEN score_difference > 0 THEN 'Above Historical Average'
        WHEN score_difference < 0 THEN 'Below Historical Average'
        ELSE 'Equal to Historical Average'
    END AS performance_status
FROM performance_comparison
ORDER BY score_difference DESC;
-- Task 7.7: Student Performance Variability Analysis

WITH student_variability AS (
    SELECT
        tr.student_id,
        s.student_name,
        s.batch,
        COUNT(*) AS tests_attempted,
        ROUND(AVG(tr.total_score), 2) AS average_score,
        ROUND(STDDEV_SAMP(tr.total_score), 2) AS score_std_deviation,
        MIN(tr.total_score) AS lowest_score,
        MAX(tr.total_score) AS highest_score,
        MAX(tr.total_score) - MIN(tr.total_score) AS score_range
    FROM test_results tr
    JOIN students s
        ON tr.student_id = s.student_id
    GROUP BY
        tr.student_id,
        s.student_name,
        s.batch
)

SELECT
    *,
    RANK() OVER (
        ORDER BY score_std_deviation DESC
    ) AS variability_rank
FROM student_variability
ORDER BY score_std_deviation DESC;
