# Power BI Dashboard Build Guide

1. Open Power BI Desktop → Get Data → Text/CSV → `data/student_results.csv`.
2. Confirm data types: ExamYear/Semester/Marks/MaxMarks/InternalMarks = whole number; AttendancePct/Percentage = decimal; remaining fields = text.
3. Create the measures in `DAX_Measures.txt`.
4. Add KPI cards: Unique Students, Total Attempts, Average Marks, Pass Rate %, Average Attendance %.
5. Add visuals:
   - Clustered column: Department vs Average Marks
   - Stacked column: Department vs Pass Count and Fail Count
   - Donut: Grade distribution
   - Bar: Subject vs Average Marks
   - Line: ExamYear vs Pass Rate %
   - Scatter: AttendancePct vs Marks
6. Add slicers: Department, Semester, ExamYear, Gender.
7. Use a clean academic theme, consistent titles, and tooltips. Save as `Student_Academic_Performance.pbix`.
8. Validate all visuals against SQL aggregates before publishing.
