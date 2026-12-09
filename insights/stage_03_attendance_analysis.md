# Stage 3 – Attendance Analysis

## Objective

Analyze student attendance patterns across the EdTech dataset and investigate the relationship between attendance and academic performance.

## Dataset

- Students: 1,000
- Attendance records: 50,046
- Weekly attendance periods: 52

## Task 3.1 – Overall Attendance Analysis

**SQL concepts:** SUM(), COUNT(DISTINCT), NULLIF(), ROUND().

| Metric | Result |
|---|---:|
| Total students | 1,000 |
| Classes attended | 163,194 |
| Classes held | 250,180 |
| Overall weighted attendance | 65.23% |

**Interpretation:** Overall weighted attendance across all recorded classes is 65.23%.

## Task 3.2 – Attendance Analysis by Batch

**SQL concepts:** INNER JOIN, GROUP BY, aggregate functions, ORDER BY.

| Batch | Students | Attendance |
|---|---:|---:|
| Weekend | 244 | 65.95% |
| Evening | 348 | 65.16% |
| Morning | 408 | 64.87% |

**Interpretation:** Weekend students have the highest attendance at 65.95%, while Morning students have the lowest at 64.87%.

## Task 3.3 – Attendance Analysis by Stream

**SQL concepts:** INNER JOIN, GROUP BY, aggregate functions, ORDER BY.

| Stream | Students | Attendance |
|---|---:|---:|
| JEE Advanced | 283 | 66.42% |
| Foundation | 136 | 66.20% |
| JEE Main | 581 | 64.42% |

**Interpretation:** JEE Advanced has the highest attendance percentage, followed closely by Foundation. JEE Main has the lowest attendance.

## Task 3.4 – Weekly Attendance Trend Analysis

**SQL concepts:** GROUP BY, date-based aggregation, SUM(), COUNT(DISTINCT), ORDER BY.

- Weekly records analyzed: 52.
- Weekly attendance generally ranges around 64–67%.
- The number of students recorded decreases during later weeks.

**Interpretation:** Weekly attendance remains relatively consistent, although the number of students with recorded attendance decreases over time. This pattern may require further investigation.

## Task 3.5 – Low Attendance Student Identification

**SQL concepts:** Common Table Expression (CTE), SUM(), GROUP BY, INNER JOIN, WHERE.

- Low attendance threshold: Below 75%.
- Students identified: 710.
- Percentage of students below threshold: 71%.

**Interpretation:** A substantial proportion of students have attendance below the selected 75% threshold. These students may require further monitoring.

Note: The 75% threshold is an analytical threshold selected for this project, not a confirmed institutional policy.

## Task 3.6 – Attendance and Academic Performance Relationship

**SQL concepts:** CTE, AVG(), CORR(), INNER JOIN, aggregate functions.

| Metric | Result |
|---|---:|
| Students analyzed | 1,000 |
| Pearson correlation | +0.497 |
| Average student attendance | 64.85% |
| Average student performance | 181.19 |

**Interpretation:** The Pearson correlation of +0.497 indicates a moderate positive relationship between attendance and average academic performance. Students with higher attendance tend to have higher average mock-test scores.

This result indicates association and does not establish causation.

## Overall Stage 3 Conclusion

The attendance analysis identified differences across batches and streams, weekly attendance patterns, and a substantial group of students below the selected 75% attendance threshold.

The correlation analysis also identified a moderate positive relationship between student attendance and academic performance.

These findings can support further investigation into student engagement and academic outcomes.

## Status

- Task 3.1: Completed
- Task 3.2: Completed
- Task 3.3: Completed
- Task 3.4: Completed
- Task 3.5: Completed
- Task 3.6: Completed

**Stage 3 SQL execution and result verification: COMPLETE**

**Documentation and saved artifact verification: COMPLETE**