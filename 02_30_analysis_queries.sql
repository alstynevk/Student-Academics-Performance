USE StudentPerformanceDB;
GO

-- 01 Total student examination records
SELECT COUNT(*) AS Total_Records FROM dbo.StudentResults;
GO

-- 02 Unique students
SELECT COUNT(DISTINCT StudentID) AS Unique_Students FROM dbo.StudentResults;
GO

-- 03 Department-wise student count
SELECT Department, COUNT(DISTINCT StudentID) AS Students FROM dbo.StudentResults GROUP BY Department ORDER BY Students DESC;
GO

-- 04 Overall average marks
SELECT AVG(CAST(Marks AS decimal(5,2))) AS Average_Marks FROM dbo.StudentResults;
GO

-- 05 Pass and fail count
SELECT Result, COUNT(*) AS Record_Count FROM dbo.StudentResults GROUP BY Result;
GO

-- 06 Overall pass percentage
SELECT CAST(100.0*SUM(CASE WHEN Result='Pass' THEN 1 ELSE 0 END)/COUNT(*) AS decimal(5,2)) AS Pass_Percentage FROM dbo.StudentResults;
GO

-- 07 Department-wise pass rate
SELECT Department, COUNT(*) AS Attempts, SUM(CASE WHEN Result='Pass' THEN 1 ELSE 0 END) AS Passed, CAST(100.0*AVG(CASE WHEN Result='Pass' THEN 1.0 ELSE 0.0 END) AS decimal(5,2)) AS Pass_Rate FROM dbo.StudentResults GROUP BY Department ORDER BY Pass_Rate DESC;
GO

-- 08 Semester-wise average marks
SELECT Semester, AVG(CAST(Marks AS decimal(5,2))) AS Avg_Marks FROM dbo.StudentResults GROUP BY Semester ORDER BY Semester;
GO

-- 09 Subject-wise performance
SELECT Subject, COUNT(*) AS Attempts, AVG(CAST(Marks AS decimal(5,2))) AS Avg_Marks FROM dbo.StudentResults GROUP BY Subject ORDER BY Avg_Marks DESC;
GO

-- 10 Students scoring 90 or above
SELECT StudentID, StudentName, Department, Subject, Marks FROM dbo.StudentResults WHERE Marks>=90 ORDER BY Marks DESC;
GO

-- 11 Students below passing marks
SELECT StudentID, StudentName, Department, Subject, Marks FROM dbo.StudentResults WHERE Marks<35 ORDER BY Marks;
GO

-- 12 Attendance below 75 percent
SELECT StudentID, StudentName, Department, AttendancePct FROM dbo.StudentResults WHERE AttendancePct<75 ORDER BY AttendancePct;
GO

-- 13 Grade distribution
SELECT Grade, COUNT(*) AS Students FROM dbo.StudentResults GROUP BY Grade ORDER BY COUNT(*) DESC;
GO

-- 14 Department and grade matrix
SELECT Department, Grade, COUNT(*) AS Student_Count FROM dbo.StudentResults GROUP BY Department,Grade ORDER BY Department,Grade;
GO

-- 15 Highest mark by department
SELECT Department, MAX(Marks) AS Highest_Mark FROM dbo.StudentResults GROUP BY Department;
GO

-- 16 Lowest mark by subject
SELECT Subject, MIN(Marks) AS Lowest_Mark FROM dbo.StudentResults GROUP BY Subject;
GO

-- 17 Top 10 student subject results
SELECT TOP 10 StudentID,StudentName,Department,Subject,Marks FROM dbo.StudentResults ORDER BY Marks DESC;
GO

-- 18 Bottom 10 student subject results
SELECT TOP 10 StudentID,StudentName,Department,Subject,Marks FROM dbo.StudentResults ORDER BY Marks ASC;
GO

-- 19 CTE department averages
WITH DeptAvg AS (SELECT Department,AVG(CAST(Marks AS decimal(5,2))) AS AvgMarks FROM dbo.StudentResults GROUP BY Department) SELECT *,DENSE_RANK() OVER(ORDER BY AvgMarks DESC) AS Dept_Rank FROM DeptAvg;
GO

-- 20 Window rank within department
SELECT StudentID,StudentName,Department,Subject,Marks,RANK() OVER(PARTITION BY Department ORDER BY Marks DESC) AS Dept_Rank FROM dbo.StudentResults;
GO

-- 21 Running average by exam year
SELECT ExamYear,StudentID,Marks,AVG(CAST(Marks AS decimal(5,2))) OVER(PARTITION BY ExamYear ORDER BY StudentID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Running_Avg FROM dbo.StudentResults;
GO

-- 22 Compare marks with department average
SELECT StudentID,StudentName,Department,Marks,AVG(CAST(Marks AS decimal(5,2))) OVER(PARTITION BY Department) AS Dept_Avg FROM dbo.StudentResults;
GO

-- 23 Year-wise pass rate
SELECT ExamYear,CAST(100.0*AVG(CASE WHEN Result='Pass' THEN 1.0 ELSE 0.0 END) AS decimal(5,2)) AS Pass_Rate FROM dbo.StudentResults GROUP BY ExamYear ORDER BY ExamYear;
GO

-- 24 Attendance and result relationship
SELECT CASE WHEN AttendancePct<60 THEN '<60%' WHEN AttendancePct<75 THEN '60-74%' WHEN AttendancePct<90 THEN '75-89%' ELSE '90%+' END AS Attendance_Band,COUNT(*) AS Attempts,CAST(AVG(CASE WHEN Result='Pass' THEN 1.0 ELSE 0.0 END)*100 AS decimal(5,2)) AS Pass_Rate FROM dbo.StudentResults GROUP BY CASE WHEN AttendancePct<60 THEN '<60%' WHEN AttendancePct<75 THEN '60-74%' WHEN AttendancePct<90 THEN '75-89%' ELSE '90%+' END;
GO

-- 25 Internal marks average by department
SELECT Department,AVG(CAST(InternalMarks AS decimal(5,2))) AS Avg_Internal FROM dbo.StudentResults GROUP BY Department;
GO

-- 26 Duplicate key check
SELECT StudentID,Subject,Semester,ExamYear,COUNT(*) AS Duplicate_Count FROM dbo.StudentResults GROUP BY StudentID,Subject,Semester,ExamYear HAVING COUNT(*)>1;
GO

-- 27 Null quality check
SELECT SUM(CASE WHEN StudentID IS NULL THEN 1 ELSE 0 END) AS Null_ID,SUM(CASE WHEN Marks IS NULL THEN 1 ELSE 0 END) AS Null_Marks,SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS Null_Department FROM dbo.StudentResults;
GO

-- 28 Students needing academic support
SELECT StudentID,StudentName,Department,AVG(CAST(Marks AS decimal(5,2))) AS Avg_Marks,AVG(AttendancePct) AS Avg_Attendance FROM dbo.StudentResults GROUP BY StudentID,StudentName,Department HAVING AVG(CAST(Marks AS decimal(5,2)))<50 OR AVG(AttendancePct)<75;
GO

-- 29 Stored procedure department report
CREATE OR ALTER PROCEDURE dbo.usp_DepartmentPerformance @Department varchar(20) AS BEGIN SET NOCOUNT ON; SELECT Department,COUNT(*) AS Attempts,AVG(CAST(Marks AS decimal(5,2))) AS Avg_Marks,SUM(CASE WHEN Result='Pass' THEN 1 ELSE 0 END) AS Pass_Count FROM dbo.StudentResults WHERE Department=@Department GROUP BY Department; END;
GO

-- 30 Stored procedure semester report
CREATE OR ALTER PROCEDURE dbo.usp_SemesterResults @Semester int AS BEGIN SET NOCOUNT ON; SELECT Department,Subject,COUNT(*) AS Attempts,AVG(CAST(Marks AS decimal(5,2))) AS Avg_Marks,CAST(AVG(CASE WHEN Result='Pass' THEN 1.0 ELSE 0.0 END)*100 AS decimal(5,2)) AS Pass_Rate FROM dbo.StudentResults WHERE Semester=@Semester GROUP BY Department,Subject ORDER BY Department,Subject; END;
GO
