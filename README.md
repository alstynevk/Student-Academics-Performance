# Student Academic Performance Analysis

A portfolio project demonstrating an end-to-end education analytics workflow using **MS SQL Server, MS Excel and Power BI**.

## Dataset
- 600 synthetic examination-result rows
- 600 unique student IDs
- Departments: B.Com, BBA, BCA, MBA
- Fields: student, department, semester, subject, exam year, attendance, internal marks, marks, result, grade and percentage.

> **Data ethics:** This is synthetic demonstration data generated for portfolio practice. It is not real student data and must not be represented as institutional records.

## Business questions
1. Which departments and subjects have the strongest average marks?
2. What are the overall and department-wise pass rates?
3. Which semesters and exam years show weaker performance?
4. Is attendance associated with marks and pass outcomes?
5. Which students may need academic support?
6. How are grades distributed across departments?

## Tools and skills
- SQL Server: schema design, data quality checks, aggregations, joins-ready relational analysis, CTEs, window functions, stored procedures.
- Excel: IF, nested IF, formulas, summary tables, PivotTable-ready dataset and charts.
- Power BI: KPI measures, DAX, slicers and interactive dashboard design.

## Repository structure
```text
Student_Academic_Performance_Portfolio/
├── data/student_results.csv
├── sql/01_database_schema.sql
├── sql/02_30_analysis_queries.sql
├── sql/03_import_instructions.txt
├── excel/Student_Result_Analysis.xlsx
├── powerbi/DAX_Measures.txt
├── powerbi/Dashboard_Build_Guide.md
├── screenshots/
└── reports/
```

## Key results (synthetic dataset)
- Overall average marks: **68.1/100**
- Overall pass rate: **99.0%**
- Average attendance: **81.9%**
- Highest average department: **BCA**

## Run the project
1. Import `data/student_results.csv` into SQL Server using the instructions in `sql/03_import_instructions.txt`.
2. Run the database schema and analysis scripts in SSMS.
3. Open the Excel workbook and explore Raw_Data, summaries and formulas.
4. Load the CSV into Power BI Desktop and follow the dashboard build guide.
5. Compare SQL, Excel and Power BI totals to validate consistency.

## Screenshots
The `screenshots/` folder contains illustrative PNG evidence generated from this dataset. SQL editor/result images are mock portfolio illustrations, not screenshots captured from a live SSMS session. Capture your own SSMS and Power BI Desktop screenshots after running the project locally.

## Suggested GitHub profile description
"Built an end-to-end Student Academic Performance Analytics project using SQL Server, Excel and Power BI to assess pass rates, department performance, attendance patterns and at-risk students."
