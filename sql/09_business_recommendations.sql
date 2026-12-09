-- TASK 9.1: CONSOLIDATED BUSINESS KPI SCORECARD

SELECT
    COUNT(*) AS total_students,

    ROUND(AVG(average_score), 2)
        AS overall_average_score,

    ROUND(AVG(attendance_percentage), 2)
        AS average_attendance_percentage,

    COUNT(*) FILTER (
        WHERE dropout_status = 'Dropped Out'
    ) AS total_dropout_students,

    ROUND(
        COUNT(*) FILTER (
            WHERE dropout_status = 'Dropped Out'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS dropout_percentage

FROM student_learning_analytics;
-- TASK 9.2: STUDENT PERFORMANCE IMPROVEMENT PRIORITIES

SELECT
    batch,
    stream,

    COUNT(*) AS total_students,

    COUNT(*) FILTER (
        WHERE average_score < 150
    ) AS students_needing_improvement,

    ROUND(
        COUNT(*) FILTER (
            WHERE average_score < 150
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS improvement_priority_percentage,

    ROUND(AVG(average_score), 2)
        AS average_score

FROM student_learning_analytics

GROUP BY batch, stream

ORDER BY improvement_priority_percentage DESC;
-- =====================================================
-- TASK 9.3: ATTENDANCE-RELATED INTERVENTION PRIORITIES
-- =====================================================

WITH student_attendance AS (
    SELECT
        student_id,
        SUM(classes_attended) AS total_classes_attended,
        SUM(classes_held) AS total_classes_held,

        ROUND(
            SUM(classes_attended) * 100.0 /
            NULLIF(SUM(classes_held), 0),
            2
        ) AS attendance_percentage

    FROM attendance
    GROUP BY student_id
),

attendance_by_batch AS (
    SELECT
        s.batch,
        sa.student_id,
        sa.attendance_percentage

    FROM students s
    JOIN student_attendance sa
        ON s.student_id = sa.student_id
)

SELECT
    batch,
    COUNT(*) AS total_students,

    COUNT(*) FILTER (
        WHERE attendance_percentage < 75
    ) AS low_attendance_students,

    ROUND(
        COUNT(*) FILTER (
            WHERE attendance_percentage < 75
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS low_attendance_percentage,

    ROUND(AVG(attendance_percentage), 2)
        AS average_attendance_percentage

FROM attendance_by_batch
GROUP BY batch
ORDER BY low_attendance_percentage DESC;
-- =====================================================
-- TASK 9.4: STUDENT RETENTION AND DROPOUT PRIORITIES
-- =====================================================

SELECT
    batch,
    stream,
    COUNT(*) AS total_students,

    COUNT(*) FILTER (
        WHERE dropout_status = 'Dropped Out'
    ) AS dropout_students,

    ROUND(
        COUNT(*) FILTER (
            WHERE dropout_status = 'Dropped Out'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS dropout_percentage,

    ROUND(AVG(average_score), 2) AS average_score,

    ROUND(AVG(attendance_percentage), 2) AS average_attendance_percentage

FROM student_learning_analytics
GROUP BY batch, stream
ORDER BY dropout_percentage DESC;
-- =====================================================
-- TASK 9.5: SUBJECT AND TOPIC IMPROVEMENT PRIORITIES
-- =====================================================

SELECT
    subject,
    topic,
    COUNT(DISTINCT student_id) AS total_students,
    COUNT(*) AS total_test_attempts,

    SUM(marks_obtained) AS total_marks_obtained,
    SUM(max_marks) AS total_max_marks,

    ROUND(
        SUM(marks_obtained) * 100.0 /
        NULLIF(SUM(max_marks), 0),
        2
    ) AS performance_percentage

FROM topic_results
GROUP BY subject, topic
ORDER BY performance_percentage ASC;
-- =====================================================
-- TASK 9.6: EVIDENCE-BASED BUSINESS RECOMMENDATIONS
-- =====================================================

SELECT
    batch,
    stream,

    COUNT(*) AS total_students,

    ROUND(AVG(average_score), 2) AS average_score,

    COUNT(*) FILTER (
        WHERE average_score < 150
    ) AS students_needing_academic_support,

    ROUND(
        COUNT(*) FILTER (
            WHERE average_score < 150
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS academic_support_percentage,

    COUNT(*) FILTER (
        WHERE attendance_percentage < 75
    ) AS students_with_low_attendance,

    ROUND(
        COUNT(*) FILTER (
            WHERE attendance_percentage < 75
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS low_attendance_percentage,

    COUNT(*) FILTER (
        WHERE dropout_status = 'Dropped Out'
    ) AS dropout_students,

    ROUND(
        COUNT(*) FILTER (
            WHERE dropout_status = 'Dropped Out'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS dropout_percentage

FROM student_learning_analytics
GROUP BY batch, stream
ORDER BY
    dropout_percentage DESC,
    low_attendance_percentage DESC,
    academic_support_percentage DESC;
    