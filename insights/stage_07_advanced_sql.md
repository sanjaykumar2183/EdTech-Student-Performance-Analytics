# Stage 7 – Advanced SQL Analysis

## Task 7.1 – Rank Students Within Each Batch

### Objective
Rank students according to their average mock-test scores separately within each batch.

### SQL Concepts Used
- Common Table Expressions (CTEs)
- INNER JOIN
- AVG()
- GROUP BY
- RANK() window function
- PARTITION BY
- ORDER BY

### Execution Results
- Query execution: Successful
- Total rows returned: 1,000
- Students analysed: 1,000
- Ranking groups: Morning, Evening and Weekend

### Key Finding
The highest-ranked student visible in the output is STU0958 (Student 0958), from the Evening batch, with an average score of 290.25 and a batch rank of 1.

### Interpretation
The `PARTITION BY batch` clause creates an independent ranking for each batch. Students are ranked in descending order of their average scores.

The `RANK()` function assigns the same rank to students with tied scores and skips subsequent rank numbers when ties occur.

### Conclusion
Task 7.1 successfully demonstrates how SQL window functions can rank students within separate groups without combining the rankings across batches.

### Status
- SQL execution: Completed
- Result verification: Completed
- Documentation: Completed
- Screenshot: Completed
## Task 7.2 – Find Each Student's Latest Mock Test

### Objective
Identify the latest mock-test record for each student using the `ROW_NUMBER()` window function.

### SQL Concepts Used
- Common Table Expression (CTE)
- `ROW_NUMBER()` window function
- `PARTITION BY`
- `ORDER BY DESC`
- Filtering ranked records using `WHERE`

### Execution Results
- Query execution: Successful
- Total rows returned: 1,000
- Students analysed: 1,000
- Records returned per student: 1
- Latest test selected using test date in descending order

### Key Finding
The query returned one latest mock-test record for every student. For example, STU0002 has the latest test T12 (Monthly Mock 12), dated 2026-06-01, with a total score of 172.

### Interpretation
`PARTITION BY student_id` creates a separate ranking for each student. `ORDER BY test_date DESC` places the most recent test first. `ROW_NUMBER()` assigns rank 1 to the latest record, which is selected in the final query.

The additional `test_id DESC` ordering provides a tie-breaker when test dates are identical.

### Conclusion
Task 7.2 successfully demonstrates how window functions can identify each student's latest mock-test record without returning multiple records per student.

### Status
- SQL execution: Completed
- Result verification: Completed
- Documentation: Completed
- Screenshot: Completed
## Task 7.3 – Student Performance Quartiles

### Objective
Divide students into four performance groups (quartiles) within each batch based on their average mock-test scores.

### SQL Concepts Used
- Common Table Expressions (CTEs)
- `AVG()` aggregate function
- `GROUP BY`
- `NTILE(4)` window function
- `PARTITION BY`
- `ORDER BY`

### Execution Results
- Query execution: Successful
- Total rows returned: 1,000
- Students analysed: 1,000
- Performance groups: 4 quartiles within each batch
- Ranking order: Average score in descending order

### Key Finding
The query assigned every student a performance quartile within their respective batch. Students with higher average scores were placed in the higher-performance quartiles.

### Interpretation
The `NTILE(4)` function divides the students into four approximately equal-sized groups. The `PARTITION BY batch` clause ensures that quartiles are calculated separately for Morning, Evening, and Weekend batches.

The `ORDER BY average_score DESC` clause places students with higher average scores in the earlier quartiles.

### Conclusion
Task 7.3 successfully demonstrates how SQL window functions can divide students into performance quartiles within separate batches, allowing batch-level performance comparisons.

### Status
- SQL execution: Completed
- Result verification: Completed
- Documentation: Completed
- Screenshot: Completed
## Task 7.4 – Consecutive Mock-Test Performance Changes

### Objective
Analyse changes in student scores between consecutive mock tests and classify each comparison as Improved, Declined, or No Change.

### SQL Concepts Used
- `LAG()` window function
- `PARTITION BY`
- `ORDER BY`
- `CASE` expressions
- Common Table Expressions (CTEs)
- Aggregate functions (`COUNT`, `SUM`)
- Percentage calculation

### Execution Results
- Query execution: Successful
- Total consecutive-test comparisons: 10,606
- Improved comparisons: 5,473 (51.60%)
- Declined comparisons: 4,879 (46.00%)
- No-change comparisons: 254 (2.39%)

### Key Findings
A total of 5,473 comparisons showed score improvement, representing 51.60% of all consecutive-test comparisons. Declining scores accounted for 46.00%, while 2.39% showed no change.

### Interpretation
The `LAG()` function retrieves the previous mock-test score for each student. Comparing the current score with the previous score makes it possible to identify changes in performance over consecutive tests.

The results show that improvements were more frequent than declines. However, these figures represent test-to-test comparisons, not the percentage of individual students who improved overall. A student can contribute multiple comparisons.

### Conclusion
Task 7.4 demonstrates how SQL window functions can track consecutive test performance and classify score changes across the student dataset.

### Status
- SQL execution: Completed
- Result verification: Completed
- Documentation: Completed
- Screenshot: Completed
## Task 7.5 – Student-Level Performance Consistency Analysis

### Objective
Evaluate individual students' performance consistency by measuring how frequently their scores improve across consecutive mock tests.

### SQL Concepts Used
- `LAG()` window function
- `PARTITION BY`
- `ORDER BY`
- Common Table Expressions (CTEs)
- Aggregate functions (`COUNT`)
- `FILTER` clause
- `CASE` expressions
- Percentage calculation

### Execution Results
- Query execution: Successful
- Students analysed: 1,000
- Student-level records returned: 1,000

**Improvement group distribution:**

| Improvement group | Student count | Percentage |
|---|---:|---:|
| Moderate Improvement (50% to below 75%) | 547 | 54.70% |
| Low Improvement (below 50%) | 431 | 43.10% |
| High Improvement (75% or more) | 22 | 2.20% |
| **Total** | **1,000** | **100%** |

### Key Findings
Most students (547, or 54.70%) improved in 50% to below 75% of their consecutive-test comparisons. Only 22 students (2.20%) achieved an improvement rate of 75% or more.

### Interpretation
The `LAG()` function retrieves each student's previous test score. The query compares consecutive scores and calculates the percentage of comparisons in which the student improved.

Students are grouped using their improvement percentages:
- High improvement: 75% or more.
- Moderate improvement: 50% to below 75%.
- Low improvement: Below 50%.

These groups describe the frequency of score improvement, not the overall level of academic performance.

### Conclusion
Task 7.5 demonstrates how SQL window functions and conditional aggregation can measure individual performance consistency across consecutive mock tests.

### Status
- SQL execution: Completed
- Result verification: Completed
- Documentation: Completed
- Screenshots: Completed
## Task 7.6 – Latest Performance Compared with Historical Average

### Objective
Compare each student's latest mock-test score with their average score across previous mock tests.

### SQL Concepts
- Common Table Expressions (CTEs)
- `ROW_NUMBER()` window function
- `AVG()` aggregate function
- `CASE` conditional expression
- Multiple CTEs for step-by-step analysis

### Execution Results
- Query execution: Successful
- Total student records: 1,000
- Latest test identified: Monthly Mock 12
- Comparison: Latest score versus historical average

### Key Findings
The query identifies whether each student's latest score is above, below, or equal to their historical average. The result includes the score difference for each student.

### Interpretation
The `ROW_NUMBER()` function identifies each student's latest test. The historical average is calculated using their earlier test records, excluding the latest test.

The score difference helps identify whether a student's latest performance is stronger or weaker than their previous performance.

### Conclusion
Task 7.6 demonstrates how multiple CTEs and window functions can combine student test history into a meaningful latest-versus-historical performance comparison.

### Status
- SQL execution: Completed
- Result verification: Completed
- Documentation: Completed
- Screenshot: Completed
## Task 7.7 – Student-Level Performance Variability Analysis

### Objective
Measure how much each student's scores vary across their mock tests and identify students with the most inconsistent performance.

### SQL Concepts Used
- `COUNT()` – counts the number of tests attempted.
- `AVG()` – calculates each student's average score.
- `STDDEV_SAMP()` – measures variation in scores.
- `MIN()` and `MAX()` – identify the lowest and highest scores.
- `RANK()` – ranks students according to score variability.
- `GROUP BY` – calculates statistics separately for each student.

### Execution Results
- Query execution: Successful
- Total student records: 1,000
- Tests attempted per student in the displayed results: 12
- Variability measure: Sample standard deviation
- Ranking: Highest standard deviation first

### Key Findings
The analysis calculates the average score, standard deviation, lowest score, highest score, and score range for each student.

The highest observed score variability was:

| Student ID | Average Score | Standard Deviation |
|---|---:|---:|
| STU0616 | 169.08 | 50.18 |
| STU0326 | 148.67 | 47.38 |
| STU0347 | 194.42 | 45.11 |
| STU0695 | 179.33 | 44.63 |
| STU0980 | 255.58 | 44.45 |

### Interpretation
Standard deviation measures how widely a student's test scores differ from their average score.

- A higher standard deviation indicates greater variation in scores.
- A lower standard deviation indicates more consistent scores.

The ranking helps identify students whose performance fluctuates considerably across mock tests. High variability does not necessarily indicate poor academic performance; it indicates inconsistency in scores.

### Conclusion
Task 7.7 demonstrates how SQL aggregate functions and window functions can be used to measure and rank student-level performance variability across multiple mock tests.

### Status
- SQL execution: Completed
- Result verification: Completed
- Documentation: Completed
- Screenshot: Completed
