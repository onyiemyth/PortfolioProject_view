/*
CTEs(Common Table Expressions; uses 'WITH')
*/

--WITH CTE_Employee as 
--(SELECT FirstName, LastName, Gender, Salary,
--COUNT(gender) OVER(PARTITION by Gender) as TotalGender, 
--AVG(Salary) OVER (PARTITION BY Gender) as AvgSalary
--FROM EmployeeDemographics emp 
--JOIN EmployeeSalary sal
--ON emp.EmployeeID = sal.EmployeeID
--WHERE Salary > '30000'
--)
--select LastName, AvgSalary
--FROM CTE_Employee

/*
Temporary Tables (Temp Tables)
*/

CREATE TABLE #temp_Employee (
EmployeeID int,
JobTitle varchar (100),
Salary int
)

select *
FROM #temp_Employee

INSERT INTO #temp_Employee VALUES (
'1001', 'Salesman', '40000'
)
INSERT INTO #temp_Employee
SELECT *
FROM EmployeeSalary

DROP TABLE IF EXISTS #Temp_Employee@
CREATE TABLE #Temp_Employee2 (
JobTitle varchar,
EmployeePerJob int,
AvgAge int,
AvgSalary int)

--INSERT INTO #Temp_Employee2
--SELECT JobTitle, COUNT(JobTitle), Avg(Age), AVG(Salary)
--FROM EmployeeDemographics emp
--JOIN EmployeeSalary sal
--	ON emp.EmployeeID = sal.EmployeeID
--group by Jobtitle 

SELECT *
FROM #Temp_Employee2