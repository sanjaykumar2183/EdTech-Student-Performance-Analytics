# Stage 4 – Dropout Analysis

## Objective

The objective of this stage is to analyze student dropout patterns and identify differences across student groups. The analysis examines overall dropout distribution, dropout rates by batch, stream and scholarship category, dropout timing, and academic performance differences between enrolled and dropped-out students.

## Task 4.1 – Overall Dropout Distribution

**Objective:** Calculate the number and percentage of enrolled and dropped-out students.

**Results:**

| Dropout Status | Students | Percentage |
|---|---:|---:|
| Enrolled | 840 | 84.00% |
| Dropped Out | 160 | 16.00% |
| **Total** | **1,000** | **100.00%** |

**Interpretation:** 160 out of 1,000 students have dropped out, representing 16% of the student population. The remaining 84% are enrolled.

## Task 4.2 – Dropout Analysis by Batch

**Objective:** Compare dropout rates across Morning, Evening and Weekend batches.

**Results:**

| Batch | Total Students | Dropped Out | Enrolled | Dropout Rate |
|---|---:|---:|---:|---:|
| Morning | 408 | 68 | 340 | 16.67% |
| Evening | 348 | 57 | 291 | 16.38% |
| Weekend | 244 | 35 | 209 | 14.34% |

**Interpretation:** Morning has the highest dropout rate at 16.67%, followed closely by Evening at 16.38%. Weekend has the lowest rate at 14.34%.

## Task 4.3 – Dropout Analysis by Stream

**Objective:** Compare dropout rates across Foundation, JEE Main and JEE Advanced streams.

**Results:**

| Stream | Total Students | Dropped Out | Enrolled | Dropout Rate |
|---|---:|---:|---:|---:|
| Foundation | 136 | 25 | 111 | 18.38% |
| JEE Main | 581 | 98 | 483 | 16.87% |
| JEE Advanced | 283 | 37 | 246 | 13.07% |

**Interpretation:** Foundation has the highest dropout rate at 18.38%, while JEE Advanced has the lowest at 13.07%.

## Task 4.4 – Dropout Analysis by Scholarship Category

**Objective:** Examine dropout rates across scholarship categories.

**Results:**

| Scholarship Category | Total Students | Dropped Out | Enrolled | Dropout Rate |
|---|---:|---:|---:|---:|
| Medium (26–50%) | 298 | 58 | 240 | 19.46% |
| No Scholarship | 299 | 49 | 250 | 16.39% |
| Low (1–25%) | 314 | 45 | 269 | 14.33% |
| High (>50%) | 89 | 8 | 81 | 8.99% |

**Interpretation:** The Medium scholarship category has the highest dropout rate at 19.46%. Students receiving High scholarships have the lowest dropout rate at 8.99%. These are descriptive differences and do not establish that scholarship level causes dropout.

## Task 4.5 – Dropout Timing by Week

**Objective:** Examine the distribution of dropped-out students across dropout weeks.

**Results:**

- Dropout timing was examined across 25 distinct week groups, from Week 28 to Week 52.
- Week 41 recorded the highest number of dropouts, with 12 students.
- These 12 students represent 7.50% of all 160 dropped-out students.

**Interpretation:** Dropouts occurred across multiple weeks rather than being concentrated in a single period. Week 41 recorded the largest number of dropouts. The weekly distribution can help identify periods for further investigation.

## Task 4.6 – Academic Performance by Dropout Status

**Objective:** Compare average academic performance and test participation between enrolled and dropped-out students.

**Results:**

| Dropout Status | Students | Average Performance Score | Average Tests Attempted | Lowest Student Average | Highest Student Average |
|---|---:|---:|---:|---:|---:|
| Enrolled | 840 | 182.81 | 12.00 | 34.92 | 290.25 |
| Dropped Out | 160 | 172.70 | 9.54 | 44.00 | 281.55 |

**Interpretation:** Enrolled students have a higher average performance score (182.81) than dropped-out students (172.70). Dropped-out students also attempted fewer tests on average (9.54 compared with 12.00). These differences describe the observed groups and do not establish causation.

## Overall Stage 4 Conclusion

The analysis identified an overall dropout rate of 16% across the 1,000 students.

Dropout rates varied across batches, streams and scholarship categories. Foundation students and students in the Medium scholarship category had the highest observed dropout rates in their respective group comparisons.

The weekly analysis showed that dropouts occurred from Week 28 through Week 52, with Week 41 recording the highest count.

The comparison of academic performance showed that enrolled students had higher average scores and attempted more tests than dropped-out students.

These findings provide a descriptive overview of student dropout patterns and can support further investigation into student retention and academic engagement.

## SQL Concepts Used

- COUNT() and GROUP BY
- Aggregate functions
- FILTER clause
- ROUND()
- NULLIF()
- Common Table Expressions (CTEs)
- INNER JOIN
- Conditional aggregation
- Sorting with ORDER BY

## Stage 4 Status

- Task 4.1: Completed
- Task 4.2: Completed
- Task 4.3: Completed
- Task 4.4: Completed
- Task 4.5: Completed
- Task 4.6: Completed

**SQL execution and result verification: COMPLETE**

**Documentation and saved artifact verification: COMPLETE**

**Stage 4 overall status: COMPLETE**