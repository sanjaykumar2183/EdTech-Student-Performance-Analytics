# Stage 5 – Mock Test Performance Trends

## 1. Objective

Analyze student performance across the 12 mock tests and examine how performance changes over time. Compare first-test and last-test scores, classify student performance trends, and compare results across batches.

## 2. Tasks Completed

### Task 5.1 – Overall Mock Test Performance Trends

**Purpose:** Examine average scores across all mock tests.

**Key results:**

- 12 mock tests were analyzed.
- Average score increased from 172.79 in T01 to 190.23 in T12.
- The number of students attempting each test decreased over time:
  - T01: 1,000 students
  - T08: 965 students
  - T12: 871 students

**Interpretation:**

The average score generally increased across the mock tests. However, the number of students attempting the tests decreased over time. Therefore, the increase in average scores should be interpreted alongside the changing number of participants.

### Task 5.2 – First-Test vs. Last-Test Performance

**Purpose:** Compare each student's first recorded mock-test score with their last recorded mock-test score.

**Results:**

| Metric | Result |
|---|---:|
| Students analyzed | 1,000 |
| Average first-test score | 172.79 |
| Average last-test score | 188.93 |
| Average score change | +16.14 |

**Interpretation:**

The average last-test score was 16.14 points higher than the average first-test score. This indicates an overall improvement among the analyzed students.

### Task 5.3 – Student Improvement and Decline Analysis

**Purpose:** Classify students according to the difference between their first and last recorded test scores.

**Results:**

| Performance status | Students | Percentage |
|---|---:|---:|
| Improved | 653 | 65.30% |
| Declined | 337 | 33.70% |
| Unchanged | 10 | 1.00% |
| **Total** | **1,000** | **100.00%** |

**Interpretation:**

Most students (65.30%) improved their scores between their first and last recorded tests. However, 33.70% experienced a decline, indicating that improvement was not consistent across all students.

### Task 5.4 – Batch-Wise Performance Trends Across Tests

**Purpose:** Compare average mock-test scores across Morning, Evening, and Weekend batches for each test.

**Analysis:**

- Each mock test was grouped by batch.
- The number of students attempting each test was counted.
- Average scores were calculated for each test and batch combination.
- The query returned 36 rows: 12 tests across 3 batches.

**Interpretation:**

This analysis allows batch-level performance to be compared over time. It also helps identify differences in performance patterns across batches and changes in participation.

### Task 5.5 – Overall Performance Comparison by Batch

**Purpose:** Compare batches using equal weight per student.

**Results:**

| Batch | Students | Average student score |
|---|---:|---:|
| Evening | 348 | 184.25 |
| Morning | 408 | 180.78 |
| Weekend | 244 | 177.53 |

**Interpretation:**

The Evening batch recorded the highest average student score (184.25), followed by Morning (180.78) and Weekend (177.53).

This calculation first determines each student's average score and then calculates the average of those student-level scores within each batch. Each student therefore receives equal weight.

## 3. SQL Concepts Used

- SELECT and FROM
- INNER JOIN
- GROUP BY and ORDER BY
- Aggregate functions: COUNT(), AVG(), MIN(), MAX()
- Common Table Expressions (CTEs)
- Window functions: ROW_NUMBER()
- FILTER clause
- CASE expressions
- Conditional aggregation
- ROUND()
- COUNT(DISTINCT)
- Window aggregation using SUM() OVER()

## 4. Important Calculation Notes

- Tasks 5.1 and 5.4 calculate averages across recorded test attempts.
- Tasks 5.2 and 5.3 compare each student's first and last recorded test.
- Task 5.4 compares batch performance separately for every mock test.
- Task 5.5 gives each student equal weight by averaging student-level averages.
- A higher average score does not necessarily mean that every student improved.
- Changes in test participation should be considered when interpreting trends.

## 5. Overall Stage 5 Conclusion

The analysis shows an increase in average mock-test scores over the 12 tests. The first-test versus last-test comparison shows an average improvement of 16.14 points, while 65.30% of students improved their individual scores.

The batch comparison shows that the Evening batch had the highest average student performance, followed by Morning and Weekend.

These findings provide a descriptive overview of mock-test performance trends. They do not establish the causes of improvement or decline.

## 6. Stage 5 Status

- Task 5.1: Completed
- Task 5.2: Completed
- Task 5.3: Completed
- Task 5.4: Completed
- Task 5.5: Completed

**SQL execution and result verification: COMPLETE**

**SQL file verification: COMPLETE**

**Screenshot collection: PROVIDED — 5 task results, with two screenshots for Task 5.4**

**Markdown documentation and saved artifact verification: COMPLETE**

**Stage 5 overall status: COMPLETE**