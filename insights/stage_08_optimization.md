# Stage 8 – SQL Query Optimization and Validation

## 1. Objective

The objective of Stage 8 is to examine SQL query performance, understand PostgreSQL execution plans, inspect index usage, optimize a student performance query, and verify that the optimized query produces exactly the same results as the original query.

This stage focuses on improving query execution efficiency without changing the correctness of the analytical results.

## 2. Database Information

- **Database:** `edtech_analytics`
- **DBMS:** PostgreSQL 16
- **Primary tables used:** `students`, `test_results`
- **Schema:** `public`

## 3. Tasks Completed

### Task 8.1 – Baseline Performance Measurement

**Objective:** Establish the original query's output and performance before optimization.

The baseline query calculates each student's average mock-test score using a correlated subquery.

**SQL concepts used:**
- `SELECT`
- Aggregate function: `AVG()`
- Correlated subquery
- `ORDER BY`

**Execution results:**
- Total student records returned: 1,000
- Highest student average score: 290.25
- Highest-performing student: STU0958
- Query returned the student performance results successfully.

**Interpretation:**

The baseline query calculates the average score separately for each student. This provides a reference result against which the optimized query can be compared.

### Task 8.2 – Execution Plan Analysis

**Objective:** Understand how PostgreSQL executes the baseline query.

The query was examined using:

```sql
EXPLAIN (ANALYZE, BUFFERS)
```

**Observed execution-plan details:**
- PostgreSQL used a `Seq Scan` on the `students` table.
- PostgreSQL used an `Index Scan` on `test_results_pkey`.
- The correlated subquery's aggregate operation executed 1,000 times.
- Planning time: 0.444 ms
- Execution time: 8.326 ms

**Interpretation:**

The correlated subquery executes once for each student. This creates repeated aggregate operations.

PostgreSQL uses the primary-key index on `test_results` to retrieve records for individual students. Although the index helps retrieve matching records, repeating the subquery 1,000 times introduces additional execution work.

### Task 8.3 – Index Effectiveness Analysis

**Objective:** Inspect existing indexes and their usage statistics.

The analysis used:
- `pg_indexes`
- `pg_stat_user_indexes`

Five primary-key indexes were identified.

**Observed index usage statistics:**

| Table | Index scans | Index tuples read | Index tuples fetched |
|---|---:|---:|---:|
| students | 235,920 | 235,940 | 235,940 |
| mock_tests | 185,708 | 185,708 | 185,708 |
| test_results | 3,017 | 57,250 | 45,502 |
| attendance | 30 | 51,557 | 51,531 |
| topic_results | 16 | 16 | 0 |

**Interpretation:**

The database already has primary-key indexes on all five tables.

The statistics show that these indexes have been used by database queries. However, index usage counts alone do not establish whether an index is effective for every query.

No additional index was introduced as part of this task.

### Task 8.4 – Optimized Query

**Objective:** Rewrite the baseline query to reduce repeated calculations.

The optimized query calculates the average score for every student once using a grouped Common Table Expression (CTE), then joins the result to the `students` table.

**Optimization techniques used:**
- Common Table Expression (`WITH`)
- `AVG()` aggregation
- `GROUP BY`
- `JOIN`
- Removal of the repeated correlated subquery

**Optimized query structure:**

```sql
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
```

**Execution results:**
- Total student records returned: 1,000
- Highest average score: 290.25
- Highest-performing student: STU0958

**Interpretation:**

The optimized query first groups the test results by student and calculates each student's average score. It then joins these calculated averages with the student details.

This avoids repeatedly executing a separate aggregate subquery for every student.

### Task 8.5 – Result Validation

**Objective:** Confirm that optimization has not changed the query results.

The baseline and optimized query results were compared using:
- Common Table Expressions
- `EXCEPT ALL`
- `COUNT(*)`
- `NOT EXISTS`

The validation checked for records present in one result but missing from the other.

**Validation checks:**

| Validation measure | Expected result |
|---|---:|
| Baseline records | 1,000 |
| Optimized records | 1,000 |
| Records missing from optimized result | 0 |
| Records missing from baseline result | 0 |
| Validation status | PASS – RESULTS MATCH |

**Interpretation:**

Both queries returned 1,000 records, and neither result contained records missing from the other.

The validation confirmed that the optimized query preserved the baseline query results.

### Task 8.6 – Final Performance Comparison

**Objective:** Compare the execution plans of the baseline and optimized queries.

Both queries were examined using:

```sql
EXPLAIN (ANALYZE, BUFFERS)
```

**Observed performance results:**

| Metric | Baseline query | Optimized query |
|---|---:|---:|
| Planning time | 0.444 ms | 0.356 ms |
| Execution time | 8.326 ms | 5.389 ms |
| Records returned | 1,000 | 1,000 |

**Execution time improvement:**

Baseline execution time = 8.326 ms

Optimized execution time = 5.389 ms

Improvement:

\[
\frac{8.326 - 5.389}{8.326}\times100
= 35.30\%
\]

The optimized query showed an approximately **35.30% lower execution time** in the observed execution plans.

**Interpretation:**

The optimized query completed faster in the observed comparison while returning the same 1,000 student records.

The reduction in repeated aggregation work helped improve execution efficiency.

These timings represent the observed executions, not a repeated benchmark. Execution time can vary due to caching, database activity, and system conditions.

## 4. Overall Findings

1. The baseline query successfully calculated average mock-test scores for 1,000 students.
2. Execution-plan analysis identified repeated execution of the correlated subquery.
3. Five existing primary-key indexes were identified and their usage statistics were inspected.
4. The correlated subquery was replaced with a grouped CTE and join.
5. Result validation confirmed that the baseline and optimized results matched.
6. The optimized query showed approximately 35.30% lower execution time in the observed comparison.

## 5. Conclusion

Stage 8 demonstrated how SQL query optimization can improve query execution efficiency without changing analytical results.

The original correlated-subquery approach was replaced with a grouped aggregation using a CTE and a join. The optimized query returned the same 1,000 student records and showed a lower execution time in the observed comparison.

This stage provided practical experience with PostgreSQL execution plans, index statistics, query rewriting, result validation, and performance comparison.

## 6. SQL Concepts Learned

- `EXPLAIN`
- `EXPLAIN ANALYZE`
- `BUFFERS`
- Correlated subqueries
- Common Table Expressions (CTEs)
- Aggregate functions
- `GROUP BY`
- `JOIN`
- `EXCEPT ALL`
- `NOT EXISTS`
- PostgreSQL system catalog views
- Index usage statistics
- Query performance comparison

## 7. Project Artifacts

| Artifact | File location |
|---|---|
| SQL queries | `sql/08_optimization_validation.sql` |
| Stage documentation | `insights/stage_08_optimization.md` |
| Execution screenshots | `screenshots/stage_08/` |

## 8. Stage Status

**Status: Completed – SQL execution and validation documented.**

The six Stage 8 tasks were executed, and the observed results were documented. The baseline and optimized query results matched, with an approximately 35.30% lower observed execution time for the optimized query.
