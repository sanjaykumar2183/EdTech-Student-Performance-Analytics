# Executive Summary
## EdTech Student Performance & Learning Analytics

### 1. Project Overview

The EdTech Student Performance & Learning Analytics project uses PostgreSQL and SQL to analyze educational data and identify patterns in student academic performance, attendance, mock test results, topic-level performance, and dropout trends.

The project aims to convert raw educational records into meaningful analytical insights that can support academic planning and student-retention decisions.

### 2. Dataset Overview

The database contains the following records:

| Dataset | Records |
|---|---:|
| Students | 1,000 |
| Mock Tests | 12 |
| Test Results | 11,606 |
| Attendance | 50,046 |
| Topic Results | 174,090 |

**Data Disclaimer:** This project uses a synthetic educational dataset created for analytical and demonstration purposes. The findings and recommendations are illustrative and should not be interpreted as actual results from a real educational institution.

### 3. Key Findings

The consolidated business KPI analysis identified:

| KPI | Result |
|---|---:|
| Total Students | 1,000 |
| Overall Average Score | 181.19 |
| Average Attendance | 64.85% |
| Students Who Dropped Out | 160 |
| Dropout Percentage | 16.00% |

Additional analysis examined:
- Student performance across batches and streams.
- Academic improvement and performance consistency.
- Attendance patterns and their relationship with academic performance.
- Mock test trends and student-level performance variability.
- Subject-wise and topic-wise performance.
- Dropout patterns across student groups.

### 4. Technical Work

The project demonstrates practical SQL skills through:

- Relational database design and data quality checks.
- Joins, subqueries, CTEs, and aggregate functions.
- Window functions and advanced SQL analysis.
- Views for reusable analytical queries.
- Execution plan analysis using `EXPLAIN ANALYZE`.
- Index inspection and query optimization.
- Result validation using `EXCEPT ALL`.

### 5. Business Implications

The findings can help educational institutions:

1. Identify students who may need additional academic support.
2. Monitor low-attendance patterns.
3. Identify subjects and topics requiring further attention.
4. Understand dropout patterns across student groups.
5. Prioritize targeted academic and retention interventions.

These findings are descriptive and should not be interpreted as proof of causal relationships.

### 6. Conclusion

This project demonstrates how SQL and relational databases can be used to analyze educational data and support evidence-based decision-making.

It combines database management, analytical querying, performance optimization, validation, and business interpretation in one end-to-end data analytics project.

**Project Category:** Data Analytics / Business Analytics  
**Database Technology:** PostgreSQL  
**Primary Analytical Language:** SQL
