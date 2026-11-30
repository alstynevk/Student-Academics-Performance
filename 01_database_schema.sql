
/* STUDENT ACADEMIC PERFORMANCE | MS SQL SERVER
   Import data/student_results.csv using SQL Server Import Flat File Wizard.
   Create database first, then run this script.
*/
IF DB_ID('StudentPerformanceDB') IS NULL CREATE DATABASE StudentPerformanceDB;
GO
USE StudentPerformanceDB;
GO
IF OBJECT_ID('dbo.StudentResults','U') IS NOT NULL DROP TABLE dbo.StudentResults;
CREATE TABLE dbo.StudentResults(
 StudentID varchar(10) NOT NULL, StudentName varchar(100) NOT NULL,
 Gender varchar(10), Department varchar(20), Semester int,
 Subject varchar(100), ExamYear int, AttendancePct decimal(5,2),
 InternalMarks int, Marks int, MaxMarks int, Result varchar(10),
 Grade varchar(5), Percentage decimal(5,2),
 CONSTRAINT PK_StudentResults PRIMARY KEY(StudentID, Subject, Semester, ExamYear)
);
GO
