# Stage 9 – Business Recommendations

## Task 9.1 – Consolidated Business KPI Scorecard

### 1. Objective

Consolidate important academic performance, attendance, and student retention indicators into a single business KPI scorecard.

### 2. SQL Concepts Used

- Aggregate functions: `COUNT()`, `AVG()`
- Aggregate filtering: `FILTER (WHERE ...)`
- `ROUND()` for numerical formatting
- `NULLIF()` to prevent division by zero
- Querying an existing analytical view

### 3. Execution Results

| KPI | Result |
|---|---:|
| Total students | 1,000 |
| Overall average score | 181.19 |
| Average attendance | 64.85% |
| Total dropout students | 160 |
| Dropout percentage | 16.00% |

### 4. Interpretation

- The dataset represents 1,000 students.
- The overall average academic score is 181.19.
- Average student attendance is 64.85%.
- A total of 160 students are recorded as dropped out.
- The dropout rate is 16% of the student population.

These indicators provide a consolidated overview of academic performance, attendance, and student retention.

### 5. Conclusion

The consolidated KPI scorecard provides a useful starting point for identifying areas that require institutional attention. Attendance and student retention are important areas for further investigation.

### 6. Status

**Completed – SQL executed successfully and output documented.**

---

## Task 9.2 – Student Performance Improvement Priorities

### 1. Objective

Identify the batch and stream combinations with the highest proportion of students who need academic improvement.

### 2. Methodology

Students are classified as **Needs Improvement** when their average academic score is below 150.

The analysis groups students by batch and stream and calculates:

- Total number of students in each group.
- Number of students needing improvement.
- Percentage of students needing improvement.
- Average academic score for each group.

### 3. SQL Query

```sql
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
    ) AS priority_percentage,

    ROUND(AVG(average_score), 2) AS average_score

FROM student_learning_analytics
GROUP BY batch, stream
ORDER BY priority_percentage DESC;
```

### 4. Execution Results

The query returns nine batch-and-stream combinations.

The nine output rows below were transcribed from the submitted pgAdmin screenshot.

| Batch | Stream | Total Students | Students Needing Improvement | Priority Percentage | Average Score |
|---|---|---:|---:|---:|---:|
| Weekend | JEE Main | 128 | 42 | 32.81% | 175.77 |
| Morning | JEE Advanced | 108 | 32 | 29.63% | 178.59 |
| Weekend | JEE Advanced | 86 | 24 | 27.91% | 181.39 |
| Evening | JEE Main | 216 | 60 | 27.78% | 182.90 |
| Morning | JEE Main | 237 | 64 | 27.00% | 179.00 |
| Weekend | Foundation | 30 | 8 | 26.67% | 173.98 |
| Evening | Foundation | 43 | 10 | 23.26% | 184.76 |
| Evening | JEE Advanced | 89 | 18 | 20.22% | 187.27 |
| Morning | Foundation | 63 | 11 | 17.46% | 191.26 |

### 5. Interpretation

A higher priority percentage indicates that a larger proportion of students in that batch-stream group need academic improvement.

Weekend / JEE Main has the highest academic improvement priority percentage at 32.81%, representing 42 of 128 students.

Morning / Foundation has the lowest priority percentage at 17.46%, representing 11 of 63 students.

These groups can be considered priorities for additional academic support. The results identify where support may be needed; they do not establish the causes of lower performance.

### 6. Conclusion

The analysis provides a group-level view of academic improvement needs across batches and streams. It helps identify which groups should receive attention when planning academic support interventions.

### 7. Status

**Completed – all nine batch-and-stream result rows transcribed from the submitted pgAdmin screenshot.**

---

## Task 9.3 – Attendance-Related Intervention Priorities

### 1. Objective

Identify batches with higher levels of low student attendance to help prioritize attendance-related interventions.

### 2. Methodology

- Calculated each student's attendance percentage using total classes attended divided by total classes held.
- Classified students with attendance below 75% as having low attendance.
- Aggregated the results batch-wise.
- Compared low-attendance percentages and average attendance across batches.

### 3. SQL Concepts Used

- Common Table Expressions (CTEs)
- `JOIN`
- Aggregate functions: `SUM()`, `COUNT()`, `AVG()`
- `FILTER` clause
- `GROUP BY` and `ORDER BY`
- `NULLIF()` to prevent division by zero

### 4. Results

| Batch | Total Students | Low Attendance Students | Low Attendance % | Average Attendance % |
|---|---:|---:|---:|---:|
| Evening | 348 | 250 | 71.84% | 64.75% |
| Morning | 408 | 290 | 71.08% | 64.51% |
| Weekend | 244 | 170 | 69.67% | 65.59% |

### 5. Interpretation

Evening has the highest low-attendance percentage at 71.84%, followed by Morning at 71.08%. Weekend has the lowest low-attendance percentage at 69.67%.

All three batches have more than 69% of students below the project's 75% attendance threshold. This indicates that attendance follow-up may be relevant across all batches, with Evening having the highest percentage in this result.

### 6. Business Relevance

- Prioritize batches with higher low-attendance percentages.
- Identify students who may benefit from attendance follow-up.
- Support targeted attendance improvement initiatives.

### 7. Conclusion

Batch-wise attendance analysis provides evidence to prioritize attendance-related interventions. The 75% threshold is an analytical threshold used in this project.

**Status:** Completed – all three batch-level result rows transcribed from the submitted pgAdmin screenshot.

---

## Task 9.4 – Student Retention and Dropout Intervention Priorities

### 1. Objective

Identify batch-and-stream groups with higher dropout percentages to help prioritize student-retention interventions.

### 2. Methodology

- Grouped student records by batch and stream.
- Counted total students and students whose `dropout_status` is `Dropped Out`.
- Calculated the dropout percentage for each group.
- Compared average student performance and average attendance to provide additional context.
- Sorted groups by dropout percentage in descending order.

### 3. SQL Concepts Used

- `COUNT()` and `AVG()` aggregate functions
- `FILTER` clause
- `ROUND()` and `NULLIF()`
- `GROUP BY` and `ORDER BY`

### 4. Results

| Batch | Stream | Total Students | Dropout Students | Dropout % | Average Score | Average Attendance % |
|---|---|---:|---:|---:|---:|---:|
| Weekend | Foundation | 30 | 7 | 23.33% | 173.98 | 67.22% |
| Evening | Foundation | 43 | 8 | 18.60% | 184.76 | 63.99% |
| Morning | JEE Main | 237 | 43 | 18.14% | 179.00 | 64.06% |
| Evening | JEE Main | 216 | 37 | 17.13% | 182.90 | 63.90% |
| Morning | Foundation | 63 | 10 | 15.87% | 191.26 | 66.66% |
| Weekend | JEE Main | 128 | 18 | 14.06% | 175.77 | 63.87% |
| Morning | JEE Advanced | 108 | 15 | 13.89% | 178.59 | 64.22% |
| Evening | JEE Advanced | 89 | 12 | 13.48% | 187.27 | 67.19% |
| Weekend | JEE Advanced | 86 | 10 | 11.63% | 181.39 | 67.57% |

### 5. Interpretation

Weekend / Foundation has the highest dropout percentage at 23.33%, representing 7 of 30 students.

Evening / Foundation has the second-highest dropout percentage at 18.60%, representing 8 of 43 students.

Weekend / JEE Advanced has the lowest dropout percentage at 11.63%, representing 10 of 86 students.

The results also show differences in average scores and attendance across the groups. These indicators can be examined together to guide further investigation, but the analysis is descriptive and does not establish that attendance or performance caused dropout.

### 6. Business Relevance

- Prioritize follow-up for groups with comparatively higher dropout percentages.
- Use attendance and performance indicators to guide further investigation.
- Help academic teams focus retention-support efforts where the data indicates a greater need.

### 7. Conclusion

The batch-and-stream analysis provides a segmented view of student dropout patterns and supporting performance and attendance indicators.

Weekend / Foundation is the highest-priority group based on the dropout percentage in this output. Further investigation is required to understand the reasons behind the observed dropout patterns.

**Status:** Completed – all nine batch-and-stream result rows transcribed from the submitted pgAdmin screenshot.

---

## Task 9.5 – Subject and Topic Improvement Priorities

### 1. Objective

Identify subjects and topics with comparatively lower student performance so that academic support can be prioritized.

### 2. Methodology

- Grouped topic-level test records by subject and topic.
- Counted distinct students and topic test attempts.
- Summed marks obtained and maximum possible marks.
- Calculated the weighted performance percentage using total marks obtained divided by total maximum marks.
- Sorted topics from the lowest performance percentage to the highest.

### 3. SQL Concepts Used

- `COUNT(DISTINCT ...)`
- `COUNT()` and `SUM()`
- `ROUND()` and `NULLIF()`
- `GROUP BY` and `ORDER BY`

### 4. Results

| Subject | Topic | Total Students | Total Test Attempts | Total Marks Obtained | Total Maximum Marks | Performance % |
|---|---|---:|---:|---:|---:|---:|
| Chemistry | Organic Chemistry | 1000 | 11606 | 139746 | 232120 | 60.20% |
| Chemistry | Equilibrium | 1000 | 11606 | 139839 | 232120 | 60.24% |
| Chemistry | Inorganic Chemistry | 1000 | 11606 | 140120 | 232120 | 60.37% |
| Chemistry | Physical Chemistry | 1000 | 11606 | 140257 | 232120 | 60.42% |
| Physics | Thermodynamics | 1000 | 11606 | 140278 | 232120 | 60.43% |
| Physics | Modern Physics | 1000 | 11606 | 140363 | 232120 | 60.47% |
| Mathematics | Calculus | 1000 | 11606 | 140447 | 232120 | 60.51% |
| Physics | Optics | 1000 | 11606 | 140514 | 232120 | 60.54% |
| Chemistry | Chemical Bonding | 1000 | 11606 | 140547 | 232120 | 60.55% |
| Physics | Mechanics | 1000 | 11606 | 140644 | 232120 | 60.59% |
| Physics | Electrostatics | 1000 | 11606 | 140840 | 232120 | 60.68% |
| Mathematics | Vectors | 1000 | 11606 | 140899 | 232120 | 60.70% |
| Mathematics | Algebra | 1000 | 11606 | 140924 | 232120 | 60.71% |
| Mathematics | Trigonometry | 1000 | 11606 | 140949 | 232120 | 60.72% |
| Mathematics | Coordinate Geometry | 1000 | 11606 | 140938 | 232120 | 60.72% |

### 5. Interpretation

Organic Chemistry has the lowest weighted performance percentage at 60.20%. Trigonometry and Coordinate Geometry have the highest displayed percentage at 60.72%.

The range across the 15 topic groups is narrow (0.52 percentage points), so the differences should be interpreted cautiously rather than as large performance gaps.

Each topic group includes 1,000 students and 11,606 test attempts in this output. The weighted percentage reflects combined marks obtained divided by combined maximum marks.

### 6. Business Relevance

- Identify topics that may benefit from additional teaching support or practice.
- Help academic teams prioritize revision sessions and learning resources.
- Use topic-level results to inform targeted academic improvement plans.

### 7. Conclusion

The subject-and-topic analysis identifies comparatively lower-performing areas using aggregated marks. Organic Chemistry is the lowest-ranked topic in this output, although the differences between topics are small.

**Status:** Completed – all 15 subject-topic result rows transcribed from the submitted pgAdmin screenshot.

---

## Task 9.6 – Evidence-Based Business Recommendations

### 1. Objective

Combine student performance, attendance, and dropout indicators to identify batch-and-stream groups that may require targeted academic or retention support.

### 2. Methodology

- Grouped students by batch and stream.
- Calculated average student performance.
- Identified students with average scores below 150.
- Identified students with attendance below 75%.
- Calculated dropout counts and percentages.
- Ranked groups using dropout, low-attendance, and academic-support percentages.

### 3. SQL Concepts Used

- Common table/view querying
- Aggregate functions: `COUNT()` and `AVG()`
- `FILTER` clause
- `ROUND()` and `NULLIF()`
- `GROUP BY` and `ORDER BY`

### 4. Results

| Batch | Stream | Total Students | Average Score | Students Needing Academic Support | Academic Support % | Students with Low Attendance | Low Attendance % | Dropout Students | Dropout % |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Weekend | Foundation | 30 | 173.98 | 8 | 26.67% | 19 | 63.33% | 7 | 23.33% |
| Evening | Foundation | 43 | 184.76 | 10 | 23.26% | 32 | 74.42% | 8 | 18.60% |
| Morning | JEE Main | 237 | 179.00 | 64 | 27.00% | 167 | 70.46% | 43 | 18.14% |
| Evening | JEE Main | 216 | 182.90 | 60 | 27.78% | 159 | 73.61% | 37 | 17.13% |
| Morning | Foundation | 63 | 191.26 | 11 | 17.46% | 44 | 69.84% | 10 | 15.87% |
| Weekend | JEE Main | 128 | 175.77 | 42 | 32.81% | 92 | 71.88% | 18 | 14.06% |
| Morning | JEE Advanced | 108 | 178.59 | 32 | 29.63% | 79 | 73.15% | 15 | 13.89% |
| Evening | JEE Advanced | 89 | 187.27 | 18 | 20.22% | 59 | 66.29% | 12 | 13.48% |
| Weekend | JEE Advanced | 86 | 181.39 | 24 | 27.91% | 59 | 68.60% | 10 | 11.63% |

### 5. Interpretation

The results provide a combined view of academic performance, attendance, and dropout patterns across batch-and-stream groups.

- Weekend / Foundation has the highest dropout percentage at 23.33% (7 of 30 students).
- Evening / Foundation has the highest low-attendance percentage at 74.42% (32 of 43 students).
- Weekend / JEE Main has the highest academic-support percentage at 32.81% (42 of 128 students).
- Morning / JEE Main has the largest number of students needing academic support, with 64 students.

Groups with higher academic-support, low-attendance, or dropout percentages may require closer investigation and targeted intervention.

These indicators show associations and patterns; they do not establish that low attendance or academic performance causes student dropout.

### 6. Business Recommendations

1. **Academic support:** Prioritize additional teaching support and practice for groups with a higher percentage of students scoring below 150.
2. **Attendance monitoring:** Follow up with students in groups showing higher low-attendance percentages.
3. **Retention support:** Investigate groups with higher dropout percentages and identify possible reasons for student disengagement.
4. **Targeted intervention:** Use the combined indicators to help academic teams prioritize support rather than applying the same intervention to every group.
5. **Continuous monitoring:** Reassess these indicators periodically to evaluate whether interventions are associated with improvements.

### 7. Conclusion

This analysis combines three important student indicators to support evidence-based academic and retention decisions. The results can help prioritize intervention efforts across batches and streams.

The findings are descriptive and should be used to guide further investigation and support planning rather than to assume causal relationships.

**Status:** Completed – all nine result rows and all ten output fields verified using the two submitted pgAdmin screenshots.

---

## Stage 9 – Overall Conclusion

Stage 9 consolidated the main findings from the earlier analytical stages and translated them into practical business recommendations.

The analysis covered:
- Overall academic, attendance and dropout KPIs.
- Batch-and-stream academic improvement priorities.
- Batch-wise attendance intervention priorities.
- Batch-and-stream dropout intervention priorities.
- Subject and topic improvement priorities.
- Combined academic, attendance and retention indicators.

The results highlight several areas for institutional attention:

- Weekend / Foundation has the highest dropout percentage in the segmented dropout analysis at 23.33%.
- Evening has the highest batch-level low-attendance percentage at 71.84%.
- Weekend / JEE Main has the highest academic improvement priority percentage at 32.81%.
- Organic Chemistry has the lowest topic performance percentage at 60.20%.

These findings provide a basis for prioritizing academic support, attendance monitoring and student-retention follow-up.

The recommendations are based on descriptive analysis of the available data. They do not establish causal relationships or guarantee that an intervention will produce a particular outcome.

**Overall Stage 9 Status: COMPLETED**