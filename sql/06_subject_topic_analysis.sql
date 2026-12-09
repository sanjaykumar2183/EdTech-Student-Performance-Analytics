
-- ============================================================
-- STAGE 6: SUBJECT AND TOPIC PERFORMANCE ANALYSIS
-- TASK 6.1: OVERALL SUBJECT PERFORMANCE
-- Purpose: Compare overall performance across subjects.
-- ============================================================

SELECT
    subject,
    COUNT(DISTINCT student_id) AS students_analyzed,
    COUNT(DISTINCT topic) AS topics_analyzed,
    SUM(marks_obtained) AS total_marks_obtained,
    SUM(max_marks) AS total_max_marks,
    ROUND(
        SUM(marks_obtained) * 100.0 /
        NULLIF(SUM(max_marks), 0),
        2
    ) AS overall_performance_pct
FROM topic_results
GROUP BY subject
ORDER BY overall_performance_pct DESC;

-- ============================================================
-- TASK 6.2: SUBJECT-WISE PERFORMANCE TRENDS ACROSS MOCK TESTS
-- Purpose: Compare subject performance across all mock tests.
-- ============================================================

SELECT
    mt.test_id,
    mt.test_name,
    mt.test_date,
    tr.subject,
    COUNT(DISTINCT tr.student_id) AS students_analyzed,
    SUM(tr.marks_obtained) AS total_marks_obtained,
    SUM(tr.max_marks) AS total_max_marks,
    ROUND(
        SUM(tr.marks_obtained) * 100.0 /
        NULLIF(SUM(tr.max_marks), 0),
        2
    ) AS subject_performance_pct

FROM topic_results tr
INNER JOIN mock_tests mt
    ON tr.test_id = mt.test_id

GROUP BY
    mt.test_id,
    mt.test_name,
    mt.test_date,
    tr.subject

ORDER BY
    mt.test_date,
    mt.test_id,
    tr.subject;
-- ============================================================
-- TASK 6.3: TOPIC-WISE PERFORMANCE ANALYSIS
-- Purpose: Compare student performance across individual topics.
-- ============================================================

SELECT
    subject,
    topic,
    COUNT(DISTINCT student_id) AS students_analyzed,
    COUNT(DISTINCT test_id) AS tests_analyzed,
    SUM(marks_obtained) AS total_marks_obtained,
    SUM(max_marks) AS total_max_marks,
    ROUND(
        SUM(marks_obtained) * 100.0 /
        NULLIF(SUM(max_marks), 0),
        2
    ) AS topic_performance_pct
FROM topic_results
GROUP BY
    subject,
    topic
ORDER BY
    subject,
    topic_performance_pct DESC;
    -- =========================================================
-- TASK 6.4: STRONGEST AND WEAKEST TOPICS
-- Purpose: Rank topics by their overall performance.
-- =========================================================

WITH topic_performance AS (
    SELECT
        subject,
        topic,
        COUNT(DISTINCT student_id) AS students_analyzed,
        SUM(marks_obtained) AS total_marks_obtained,
        SUM(max_marks) AS total_max_marks,
        ROUND(
            SUM(marks_obtained) * 100.0 /
            NULLIF(SUM(max_marks), 0),
            2
        ) AS topic_performance_pct
    FROM topic_results
    GROUP BY
        subject,
        topic
)

SELECT
    subject,
    topic,
    students_analyzed,
    total_marks_obtained,
    total_max_marks,
    topic_performance_pct,
    DENSE_RANK() OVER (
        ORDER BY topic_performance_pct DESC
    ) AS performance_rank
FROM topic_performance
ORDER BY
    performance_rank,
    subject,
    topic;
    -- =========================================================
-- TASK 6.5: TOPIC-WISE LOW-SCORE ANALYSIS
-- Purpose: Identify topics where students score below 40%.
-- =========================================================

WITH student_topic_scores AS (
    SELECT
        student_id,
        subject,
        topic,
        SUM(marks_obtained) AS total_marks_obtained,
        SUM(max_marks) AS total_max_marks,
        ROUND(
            SUM(marks_obtained) * 100.0 /
            NULLIF(SUM(max_marks), 0),
            2
        ) AS student_topic_pct
    FROM topic_results
    GROUP BY
        student_id,
        subject,
        topic
),

topic_low_scores AS (
    SELECT
        subject,
        topic,
        COUNT(*) AS students_assessed,
        COUNT(*) FILTER (
            WHERE student_topic_pct < 40
        ) AS students_below_40_pct
    FROM student_topic_scores
    GROUP BY
        subject,
        topic
)

SELECT
    subject,
    topic,
    students_assessed,
    students_below_40_pct,
    ROUND(
        students_below_40_pct * 100.0 /
        NULLIF(students_assessed, 0),
        2
    ) AS low_score_percentage
FROM topic_low_scores
ORDER BY
    low_score_percentage DESC,
    subject,
    topic;
    -- ============================================================
-- TASK 6.6: SUBJECT AND TOPIC PERFORMANCE SUMMARY
-- Purpose: Combine subject-level and topic-level performance
-- ============================================================

WITH student_topic_scores AS (
    SELECT
        student_id,
        subject,
        topic,
        SUM(marks_obtained) AS marks_obtained,
        SUM(max_marks) AS max_marks,
        SUM(marks_obtained) * 100.0 /
            NULLIF(SUM(max_marks), 0) AS performance_pct
    FROM topic_results
    GROUP BY
        student_id,
        subject,
        topic
),

subject_summary AS (
    SELECT
        subject,
        COUNT(DISTINCT topic) AS topics_analyzed,
        COUNT(DISTINCT student_id) AS students_analyzed,
        ROUND(
            SUM(marks_obtained) * 100.0 /
                NULLIF(SUM(max_marks), 0),
            2
        ) AS subject_performance_pct,
        COUNT(*) FILTER (
            WHERE performance_pct < 40
        ) AS low_score_student_topic_records
    FROM student_topic_scores
    GROUP BY subject
)

SELECT
    subject,
    topics_analyzed,
    students_analyzed,
    subject_performance_pct,
    low_score_student_topic_records
FROM subject_summary
ORDER BY subject_performance_pct DESC;
