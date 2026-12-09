# Stage 6 – Subject & Topic Performance Analysis

## Task 6.1 – Overall Subject Performance Analysis

### 1. Objective

Compare overall student performance across Mathematics, Physics and Chemistry to identify the strongest and weakest subjects.

### 2. SQL Concepts Used

- `GROUP BY`
- `COUNT(DISTINCT)`
- `SUM()`
- `ROUND()`
- `NULLIF()`
- Aggregate calculations
- `ORDER BY`

### 3. Execution Results

The query returned three subject-level records.

| Subject | Students Analyzed | Topics Analyzed | Total Marks Obtained | Total Maximum Marks | Performance |
|---|---:|---:|---:|---:|---:|
| Mathematics | 1,000 | 5 | 704,157 | 1,160,600 | 60.67% |
| Physics | 1,000 | 5 | 702,639 | 1,160,600 | 60.54% |
| Chemistry | 1,000 | 5 | 700,509 | 1,160,600 | 60.36% |

### 4. Interpretation

- Mathematics recorded the highest overall performance at 60.67%.
- Physics followed closely at 60.54%.
- Chemistry recorded the lowest performance at 60.36%.
- The difference between Mathematics and Chemistry was only 0.31 percentage points.
- All three subjects included 1,000 students and five topics.

The percentages were calculated using total marks obtained divided by total maximum marks. This weighted calculation accounts for the total marks available rather than treating every individual percentage equally.

### 5. Conclusion

Student performance is relatively consistent across all three subjects. Mathematics has a slight lead, while Chemistry has the lowest overall percentage. The small difference suggests that further topic-level analysis is needed to identify specific areas of strength and weakness.

### 6. Task Status

- Task 6.1: Completed
- SQL execution and result verification: Complete
- SQL file verification: Complete
- Screenshot collection: Complete
- Markdown documentation and saved artifact verification: Complete

**Task 6.1 overall status: COMPLETE**

---

## Task 6.2 – Subject-wise Performance Trends Across Mock Tests

### 1. Objective

Analyse how student performance in Mathematics, Physics, and Chemistry changes across the 12 mock tests.

### 2. SQL Concepts Used

- `INNER JOIN`
- `GROUP BY`
- Aggregate functions: `COUNT()`, `SUM()`
- `ROUND()`
- `NULLIF()` to prevent division by zero
- Weighted percentage calculation
- `ORDER BY`

### 3. Execution Results

The query executed successfully and returned **36 records**.

- Mock tests analysed: 12
- Subjects analysed: 3
- Total result groups: 36

The number of students analysed per subject changed across the tests:

| Mock Test | Students Analysed |
|---|---:|
| T01–T07 | 1,000 per subject |
| T08 | 965 per subject |
| T09 | 944 per subject |
| T10 | 929 per subject |
| T11 | 897 per subject |
| T12 | 871 per subject |

### 4. Interpretation

The query provides a separate performance percentage for each subject in every mock test.

The number of students represented in the results decreases in the later mock tests. This should be considered when comparing performance across tests, because the participating student groups are not identical in size.

The subject performance percentage is calculated using total marks obtained divided by total maximum marks. This weighted calculation accounts for the total marks available.

### 5. Conclusion

This analysis provides a subject-wise view of performance across all 12 mock tests. It can help identify changes in Mathematics, Physics, and Chemistry performance over time.

The results are descriptive and do not independently establish the reasons for any performance changes.

### 6. Task Status

- Task 6.2 SQL execution: Complete
- SQL query verification: Complete
- Screenshot of query and results: Complete
- Screenshot showing the percentage column: Complete
- Markdown documentation: Complete

**Task 6.2 overall status: COMPLETE**

---

## Task 6.3 – Topic-wise Performance Analysis

### 1. Objective

Analyse student performance across individual topics in Mathematics, Physics, and Chemistry using the `topic_results` table.

### 2. SQL Concepts Used

- `GROUP BY`
- `COUNT(DISTINCT)`
- `SUM()`
- `ROUND()`
- `NULLIF()`
- `ORDER BY`

### 3. Execution Results

The query returned 15 rows covering 15 topics across three subjects.

| Subject | Topic | Students | Tests | Performance |
|---|---|---:|---:|---:|
| Chemistry | Chemical Bonding | 1,000 | 12 | 60.55% |
| Chemistry | Physical Chemistry | 1,000 | 12 | 60.42% |
| Chemistry | Inorganic Chemistry | 1,000 | 12 | 60.37% |
| Chemistry | Equilibrium | 1,000 | 12 | 60.24% |
| Chemistry | Organic Chemistry | 1,000 | 12 | 60.20% |
| Mathematics | Coordinate Geometry | 1,000 | 12 | 60.72% |
| Mathematics | Trigonometry | 1,000 | 12 | 60.72% |
| Mathematics | Algebra | 1,000 | 12 | 60.71% |
| Mathematics | Vectors | 1,000 | 12 | 60.70% |
| Mathematics | Calculus | 1,000 | 12 | 60.51% |
| Physics | Electrostatics | 1,000 | 12 | 60.68% |
| Physics | Mechanics | 1,000 | 12 | 60.59% |
| Physics | Optics | 1,000 | 12 | 60.54% |
| Physics | Modern Physics | 1,000 | 12 | 60.47% |
| Physics | Thermodynamics | 1,000 | 12 | 60.43% |

### 4. Interpretation

- Coordinate Geometry and Trigonometry recorded the highest performance at 60.72%.
- Organic Chemistry recorded the lowest performance at 60.20%.
- The difference between the highest and lowest topic performance was 0.52 percentage points.
- All 15 topics included 1,000 students across 12 mock tests.

Performance percentages were calculated using total marks obtained divided by total maximum marks, providing a weighted performance measure.

### 5. Conclusion

Performance across the 15 topics was relatively consistent, with percentages ranging from 60.20% to 60.72%. The small differences provide a descriptive comparison of topic-level performance but do not establish the reasons behind those differences.

### 6. Task Status

- Task 6.3 SQL execution: Complete
- SQL query verification: Complete
- Result screenshot: Saved and verified
- Markdown documentation: Saved and verified
- Saved artifact verification: Complete

**Task 6.3 overall status: COMPLETE**

---

## Task 6.4 – Strongest and Weakest Topics

### 1. Objective

Identify the strongest-performing and weakest-performing topics using overall topic performance percentages.

### 2. SQL Concepts Used

- Common Table Expression (CTE)
- Aggregate functions: `SUM()` and `COUNT(DISTINCT)`
- `ROUND()` and `NULLIF()`
- Window function: `DENSE_RANK()`
- `ORDER BY`

### 3. Execution Results

| Performance | Subject | Topic | Percentage | Rank |
|---|---|---|---:|---:|
| Strongest | Mathematics | Coordinate Geometry | 60.72% | 1 |
| Strongest | Mathematics | Trigonometry | 60.72% | 1 |
| Weakest | Chemistry | Organic Chemistry | 60.20% | 14 |

- Total topics analysed: 15
- Students represented per topic: 1,000

### 4. Interpretation

- Coordinate Geometry and Trigonometry recorded the highest performance at 60.72%.
- Organic Chemistry recorded the lowest performance at 60.20%.
- The difference between the strongest and weakest topics was 0.52 percentage points.
- Two topics share rank 1 because their performance percentages are equal.

### 5. Conclusion

Performance across the topics is relatively consistent. The ranking identifies the strongest and weakest topics descriptively, but does not explain the reasons for the differences.

### 6. Task Status

- Task 6.4 SQL execution: Complete
- SQL query verification: Complete
- Result screenshot: Saved and verified
- Markdown documentation: Saved and verified
- Saved artifact verification: Complete

**Task 6.4 overall status: COMPLETE**

---

## Task 6.5 – Topic-wise Low-Score Analysis

### 1. Objective

Identify subject-topic combinations where students scored below 40% of the maximum marks. Calculate the number and percentage of students scoring below this threshold for each topic.

### 2. SQL Concepts Used

- Common Table Expressions (CTEs)
- `GROUP BY`
- `COUNT(*)`
- Aggregate functions
- `FILTER` clause
- `ROUND()`
- `NULLIF()`
- `ORDER BY`

### 3. Execution Results

The query successfully returned 15 subject-topic combinations.

| Subject | Topic | Students Below 40% | Low-Score Percentage |
|---|---|---:|---:|
| Physics | Modern Physics | 129 | 12.90% |
| Chemistry | Organic Chemistry | 128 | 12.80% |
| Mathematics | Trigonometry | 128 | 12.80% |
| Chemistry | Equilibrium | 125 | 12.50% |
| Mathematics | Calculus | 124 | 12.40% |
| Physics | Optics | 124 | 12.40% |
| Chemistry | Inorganic Chemistry | 122 | 12.20% |
| Chemistry | Physical Chemistry | 122 | 12.20% |
| Physics | Mechanics | 122 | 12.20% |
| Chemistry | Chemical Bonding | 121 | 12.10% |
| Mathematics | Vectors | 121 | 12.10% |
| Mathematics | Algebra | 119 | 11.90% |
| Mathematics | Coordinate Geometry | 118 | 11.80% |
| Physics | Thermodynamics | 118 | 11.80% |
| Physics | Electrostatics | 113 | 11.30% |

Each topic was assessed across 1,000 students.

### 4. Interpretation

- Modern Physics recorded the highest low-score percentage at 12.90%, representing 129 students.
- Electrostatics recorded the lowest low-score percentage at 11.30%, representing 113 students.
- Organic Chemistry and Trigonometry both recorded 12.80%.
- The low-score percentages across all 15 topics ranged from 11.30% to 12.90%.

The analysis identifies topics where a relatively larger proportion of students scored below 40%. It does not establish why students performed poorly.

### 5. Conclusion

The topic-wise low-score analysis highlights differences in the proportion of students scoring below 40% across Mathematics, Physics, and Chemistry topics.

Modern Physics had the highest proportion of low scores, while Electrostatics had the lowest. These findings can help identify topics that may deserve further academic review.

### 6. Task Status

- Task 6.5 SQL execution: Complete
- SQL query verification: Complete
- Result screenshot: Saved and verified
- Markdown documentation: Saved and verified
- Saved artifact verification: Complete

**Task 6.5 overall status: COMPLETE**

---

## Task 6.6 – Subject-wise Performance Analysis

### 1. Objective

Compare academic performance across Mathematics, Physics, and Chemistry using weighted subject-level performance percentages and identify differences in low-scoring student-topic records.

### 2. SQL Concepts Used

- Common Table Expressions (CTEs)
- `COUNT(DISTINCT)`
- `SUM()` and aggregate calculations
- `FILTER` clause
- `NULLIF()` to prevent division by zero
- `ROUND()` for percentage formatting
- `GROUP BY` and `ORDER BY`

### 3. Execution Results

| Subject | Topics Analysed | Students Analysed | Performance (%) | Low-score Records |
|---|---:|---:|---:|---:|
| Mathematics | 5 | 1,000 | 60.67 | 610 |
| Physics | 5 | 1,000 | 60.54 | 606 |
| Chemistry | 5 | 1,000 | 60.36 | 618 |

### 4. Interpretation

- Mathematics recorded the highest subject performance at 60.67%.
- Chemistry recorded the lowest subject performance at 60.36%.
- The difference between the highest and lowest subject performance was 0.31 percentage points.
- Chemistry had the highest number of low-score student-topic records (618).
- Physics had the lowest number of low-score student-topic records (606).
- All three subjects included 1,000 students across five topics.

Performance percentages were calculated using total marks obtained divided by total maximum marks, providing a weighted performance measure.

### 5. Conclusion

Performance across Mathematics, Physics, and Chemistry was relatively consistent, with percentages ranging from 60.36% to 60.67%.

Mathematics performed slightly better overall, while Chemistry had the largest number of low-score student-topic records. These results provide a descriptive comparison of subject performance but do not establish the reasons behind the differences.

### 6. Task Status

- Task 6.6 SQL execution: Complete
- SQL query verification: Complete
- Result screenshot: Saved and verified
- Markdown documentation: Saved and verified
- Saved artifact verification: Complete

**Task 6.6 overall status: COMPLETE**

---

## Stage 6 – Overall Conclusion

Stage 6 analysed academic performance at subject and topic levels using the `topic_results` data and mock-test results.

The analysis covered:
- Overall subject performance.
- Subject-wise trends across 12 mock tests.
- Topic-wise performance across 15 topics.
- Identification of strongest and weakest topics.
- Topic-level low-score analysis using a 40% threshold.
- Comparison of subject performance and low-score records.

The results show relatively consistent weighted performance across Mathematics, Physics and Chemistry. Mathematics recorded the highest overall subject performance at 60.67%, while Chemistry recorded 60.36%.

At the topic level, Coordinate Geometry and Trigonometry recorded the highest displayed performance at 60.72%. Organic Chemistry recorded the lowest at 60.20%. Modern Physics had the highest low-score percentage at 12.90%.

These results provide descriptive evidence to help identify areas for further academic review. They do not establish the causes of student performance differences.

**Overall Stage 6 Status: COMPLETED**