# Stage 2 – Student Performance Analysis

## Task 2.1 – Overall Student Performance Summary

### Objective
Calculate the overall academic performance of students using their average mock test scores.

### SQL Concepts Used
- Common Table Expressions (CTEs)
- INNER JOIN
- AVG()
- MAX() and MIN()
- COUNT()
- GROUP BY
- ROUND()

### Execution Results

The query executed successfully and returned one summary record.

| Metric | Result |
|---|---:|
| Total students | 1,000 |
| Overall average score | 181.19 |
| Highest student average | 290.25 |
| Lowest student average | 34.92 |

### Interpretation
The average score across the individual student averages is 181.19. The highest individual student average is 290.25, while the lowest is 34.92.

The overall average is calculated by giving equal weight to each student's average score rather than treating every test attempt as an independent observation.

### Conclusion
The analysis establishes a baseline for understanding student academic performance. These results will be used as a reference for subsequent student-level performance analyses.

### Status
**Completed – Query executed successfully and results verified.**
## Task 2.2 – Highest and Lowest Student Performance

### Objective
Identify the students with the highest and lowest average mock test scores.

### SQL Concepts Used
- Common Table Expressions (CTEs)
- INNER JOIN
- AVG()
- COUNT()
- RANK() window function
- ORDER BY

### Execution Results

The query executed successfully and returned two records.

| Metric | Highest Performer | Lowest Performer |
|---|---|---|
| Student ID | STU0958 | STU0950 |
| Student Name | Student 0958 | Student 0950 |
| Batch | Evening | Morning |
| Stream | JEE Main | Foundation |
| Tests Attempted | 12 | 12 |
| Average Score | 290.25 | 34.92 |

### Interpretation
STU0958 achieved the highest average score of 290.25, while STU0950 recorded the lowest average score of 34.92.

Both students attempted all 12 mock tests. This makes the comparison based on the same number of test attempts.

### Conclusion
The analysis identifies the highest- and lowest-performing students in the dataset. These results provide useful reference points for further student performance analysis.

### Status
**Completed – Query executed successfully and both student records verified.**
## Task 2.3 – Student Performance Classification

### Objective
Classify students into four academic performance categories based on their average mock test scores.

### Classification Criteria

| Average Score | Category |
|---|---|
| 250 and above | Excellent |
| 200–249.99 | Good |
| 150–199.99 | Average |
| Below 150 | Needs Improvement |

### SQL Concepts Used
- Common Table Expressions (CTEs)
- CASE WHEN
- GROUP BY
- COUNT()
- Window functions
- SUM() OVER()
- ROUND()

### Execution Results

The query executed successfully and returned four performance categories.

| Category | Students | Percentage |
|---|---:|---:|
| Excellent | 89 | 8.90% |
| Good | 270 | 27.00% |
| Average | 372 | 37.20% |
| Needs Improvement | 269 | 26.90% |
| **Total** | **1,000** | **100.00%** |

### Interpretation
The Average category contains the largest number of students, with 372 students (37.20%).

A total of 359 students (35.90%) belong to the Excellent and Good categories. Meanwhile, 269 students (26.90%) fall into the Needs Improvement category.

### Conclusion
The classification provides an overview of academic performance across the student population. It helps identify the distribution of achievement levels and highlights the proportion of students who may require additional academic support.

### Status
**Completed – Query executed successfully and all four categories verified.**
## Task 2.4 – Average Student Performance by Batch

### Objective
Compare average student academic performance across the three batches: Evening, Morning, and Weekend.

### SQL Concepts Used
- Common Table Expressions (CTEs)
- `INNER JOIN`
- Aggregate functions: `AVG()`, `COUNT()`, `MIN()`, `MAX()`
- `GROUP BY`
- `ORDER BY`
- Rounding numerical results using `ROUND()`

### Execution Results

The query executed successfully and returned three records, one for each batch.

| Batch | Total Students | Batch Average Score | Lowest Student Average | Highest Student Average |
|---|---:|---:|---:|---:|
| Evening | 348 | 184.25 | 44.00 | 290.25 |
| Morning | 408 | 180.78 | 34.92 | 288.25 |
| Weekend | 244 | 177.53 | 55.20 | 289.25 |
| **Total** | **1,000** | | | |

### Interpretation

- The Evening batch recorded the highest average student score of **184.25**.
- The Morning batch recorded an average score of **180.78**.
- The Weekend batch recorded the lowest average score of **177.53**.
- The difference between the highest and lowest batch averages is **6.72 points**.

The query first calculates the average test score for each student and then calculates the average of those student averages within each batch. Therefore, each student contributes equally to the batch average.

### Conclusion

The Evening batch shows the strongest average academic performance among the three batches, while the Weekend batch has the lowest average. These results provide a batch-level comparison that can support further investigation into differences in student performance.

### Status

**Completed – Query executed successfully, returned three batch records, and results verified.**
## Task 2.5 – Students Above and Below Overall Average

### Objective
Identify how many students have an average test score above, below, or equal to the overall average student score.

### SQL Concepts Used
- Common Table Expressions (CTEs)
- `AVG()`
- `INNER JOIN`
- `CROSS JOIN`
- `CASE` expressions
- `COUNT()`
- Window functions
- `GROUP BY`
- `ORDER BY`

### Execution Results

The query executed successfully and returned two performance groups.

| Performance Group | Total Students | Percentage |
|---|---:|---:|
| Above Overall Average | 516 | 51.60% |
| Below Overall Average | 484 | 48.40% |
| **Total** | **1,000** | **100.00%** |

### Interpretation

- 516 students (51.60%) scored above the overall average.
- 484 students (48.40%) scored below the overall average.
- No students had an average exactly equal to the overall average.

The results show that a slightly larger proportion of students performed above the overall average.

### Conclusion

This analysis divides the student population into above-average and below-average performance groups. It provides a useful baseline for identifying students who may need additional academic support.

### Status

**Completed – Query executed successfully, returned two performance groups, and results verified.**
## Task 2.6 – Average Student Performance by Stream

### Objective
To compare average academic performance across Foundation, JEE Advanced, and JEE Main streams.

### SQL Concepts Used
- Common Table Expressions (CTEs)
- INNER JOIN
- AVG()
- COUNT()
- MIN() and MAX()
- GROUP BY
- ORDER BY

### Execution Results

The query executed successfully and returned three stream records.

| Stream | Total Students | Average Score | Lowest Student Average | Highest Student Average |
|---|---:|---:|---:|---:|
| Foundation | 136 | 185.40 | 34.92 | 288.25 |
| JEE Advanced | 283 | 182.17 | 60.55 | 288.00 |
| JEE Main | 581 | 179.73 | 43.08 | 290.25 |
| **Total** | **1,000** | | | |

### Interpretation

- Foundation recorded the highest average student score of **185.40**.
- JEE Advanced recorded an average score of **182.17**.
- JEE Main recorded the lowest stream average of **179.73**.
- The difference between the highest and lowest stream averages is **5.67 points**.

The query first calculates the average test score for each student. It then calculates the average of those student-level averages within each stream. This gives every student equal weight in the stream comparison.

### Conclusion

Foundation students recorded the highest average performance among the three streams. However, the differences between stream averages are relatively small. These results provide a descriptive comparison of academic performance across streams and do not establish why the differences exist.

### Status
**Completed – Query executed successfully, all three streams returned, and results verified.**
