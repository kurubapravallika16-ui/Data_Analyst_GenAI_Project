SELECT * FROM EmpDataMyntra
--SELECT will tell you which column/columns that you want to see

--Example1
SELECT EmployeeName from Jumbo
--Example2 Looking at multiple columns
SELECT EmployeeID, EmployeeName, City FROM Jumbo

-- SELECT - What columns that you want?
-- * Means all columns
-- FROM - Tells the SQL that the data should come from where?
-- 1)SELECT + FROM

-- Column Aliases  - AS - Give you temp name for your readability

SELECT EmployeeID AS EmpID, EmployeeName AS EName FROM Jumbo

-- Without AS

SELECT EmployeeID EID, EmployeeName EName FROM Jumbo

--Aliases can be given to both columns and tables

SELECT * FROM Jumbo

-- WHERE is used to return only rows that is given requirement (Filtring the data)

SELECT * FROM Jumbo WHERE City = 'Bangalore'

SELECT * FROM EmpDataMyntra

SELECT * FROM EmpDataMyntra WHERE Salary > 50000

-- Comparison Operators

/*
=	Equal to
<>	Not Equal to
>	Greater Than
<	Less Than
>=	Greater than or Equal to
<=	Less than or Equal to
*/

SELECT * FROM Jumbo WHERE City = 'Pune'
SELECT * FROM Jumbo WHERE CIty <>'Bangalore'
SELECT * FROM EmpDataMyntra WHERE Salary >80000
SELECT * FROM EmpDataMyntra WHERE Salary <40000

-- AND - It means all conditions must be true
--OR - It means any one condition must be true

SELECT * FROM EmpDataMyntra WHERE Salary>=65000AND Job = 'Developer'


SELECT * FROM EmpDataMyntra WHERE Salary>=65000 OR Job = 'Developer'

-- NOT will reverse the condition

SELECT * FROM Jumbo WHERE  Department <>'IT'


--Without IN

SELECT * FROM Jumbo WHERE City = 'Bangalore' OR CIty = 'Pune' OR City = 'Mumbai'

-- With IN
SELECT * FROM Jumbo Where City IN ('Bangalore','Chennai','Pune')

--NOT IN

SELECT * FROM Jumbo Where City NOT IN ('Bangalore','Chennai','Pune')

-- BETWEEN

SELECT * FROM EmpDataMyntra WHERE Salary BETWEEN 50000 AND 70000

-- LIKE is used for pattern matching

SELECT * FROM Jumbo WHERE EmployeeName LIKE 'A%'
SELECT * FROM Jumbo WHERE EmployeeName LIKE '%A'
SELECT * FROM Jumbo WHERE EmployeeName LIKE '%A%'

-- IS NULL
-- IS NOT NULL

SELECT * FROM Jumbo WHERE CIty IS NOT NULL
----Show the names and salaries of IT Employees in Bangalore earning more than 60000

-- DISTINCT is used to return the unique values and remove duplicates in result
-- DISTINCT with multiple columns - Return unique combinations of the selected columns as below query

SELECT DISTINCT Department, City FROM Jumbo

SELECT COUNT(DISTINCT Department) AS noofDepartments FROM Jumbo

--- ORDER BY is used to sort the query results

-- ASC - Ascending (Smaller to Larger / A - Z / Earlier - Latest Date)
--- DESC - Descending Vice - versa

SELECT * FROM Jumbo

SELECT EmployeeName, Salary FROM Jumbo ORDER BY Salary DESC

--- Depatment ASC with in that dept salary sorted desc

SELECT EmployeeName, Salary FROM Jumbo ORDER BY  Salary DESC


-- TOP is particularly important if you are using SQL Server, If it is mySQL - LIMIT

-- TOP will limit the number of records

SELECT TOP 1 EmployeeName, Salary FROM Jumbo ORDER BY Salary DESC

SELECT * FROM Jumbo

SELECT TOP 1 EmployeeName, Salary FROM Jumbo 

SELECT TOP 3 EmployeeName, Salary FROM Jumbo ORDER BY Salary ASC

-- Aggregations are Calculation  (With the help of Calc we will get summary)

--Total Salary of the all employees     [SUM]
-- Avg Salary of these employees		[AVG]
-- Total number of Employees			[COUNT]
-- What is the maximum salary we are paying [MAX]
-- What is the mimimum salary we are paying	[MIN]

SELECT * FROM Jumbo

-- COUNT 

SELECT COUNT(EmployeeName) FROM Jumbo
SELECT COUNT(Department) DeptCount FROM Jumbo
SELECT COUNT(DISTINCT DEPartment) FROM Jumbo

--COUNT(*) will count all rows
--COUNT(Col) Will give count of non-Null values of the column


--SUM (Additions) Which ever it measurable
SELECT
SUM(Salary) Total,
AVG(Salary) Avg_Salary,
MAX(Salary) Highest_Salary,
MIN(Salary) Min_Salary,
COUNT(*) TotalEmployees
FROM Jumbo


----Aggregation + WHERE

-- What is the total salary for IT Employees

SELECT SUM(Salary) ITSalaries FROM Jumbo WHERE Department = 'IT'

SELECT COUNT(*) EmployeesBLR FROM Jumbo WHERE City = 'Bangalore'

SELECT
SUM(Salary) Total,
AVG(Salary) Avg_Salary,
MAX(Salary) Highest_Salary,
MIN(Salary) Min_Salary,
COUNT(*) TotalEmployees
FROM Jumbo WHERE Department = 'HR'


SELECT Salary FROM Jumbo
SELECT SUM(Salary) FROM Jumbo


-- Combine SELECT, WHERE, ORDER BY, TOP

--Q: Show the top 3 IT Employees by Salary

SELECT * FROM Jumbo

-- GROUPING AND FILTERING THE GROUPED DATA

-- Move from row level analysis to group level analysis

SELECT * FROM Jumbo 

SELECT SUM(Salary) AS total_sal FROM JUMBO

SELECT Department, SUM(Salary) AS Dept_total_sal FROM JUMBO GROUP BY Department

-- GROUP BY divides row into groups based on one or more columns and it will allow us to perform calcs for each group


SELECT City, SUM(Salary) AS CityWisesalary FROM JUMBO GROUP BY City ORDER BY CityWisesalary

-- GROUP BY Single Column

SELECT Department, COUNT(*) AS DeptEmpCount FROM Jumbo GROUP BY Department

SELECT City, AVG(Salary) AS CityAvgSal FROM Jumbo GROUP BY City

SELECT Department, AVG(Salary) AS AvgSal FROM Jumbo GROUP By Department

SELECT
Department,
COUNT(*) AS EmpCount,
SUM(Salary) AS TotalSal,
AVG(Salary) AS AvgSal,
MAX(Salary) AS MaxSal,
MIN(Salary) AS MinSal
FROM Jumbo
GROUP BY Department;


-- GROUP BY Multiple Columns

SELECT Department, City, SUM (Salary) AS TotalSal FROM JUMBO
GROUP BY Department, City

-- Dept+City - Will be a Combination.

-- GROUP BY with WHERE

-- Calculate the avg salary for each department, but only for those emp earning more than 50000.


SELECT * FROM Jumbo WHERE Salary > 50000
SELECT Department, AVG(Salary) AS AvgSal FROM Jumbo WHERE Salary > 50000 GROUP By Department

-- They need Departments and total salarirs whose department total sal will be more than 50000

SELECT Department, SUM(Salary) AS total_Sal FROM JUMBO
GROUP BY Department HAVING SUM(Salary) > 100000

--- We cannot keep aggregations in WHERE Clause, Becauase WHERE will do a row level filtering
--- For filtering the aggregated results we use HAVING
-- For filtering the row by row data we use WHERE

--- Where will filter rows and Having will filter Groups

-- Find departments whose total salary is > 100000, considering only those employees earning morethan 50000

-- WHERE + HAVING 

SELECT
Department, SUM(Salary) AS totalsal FROM Jumbo
WHERE Salary>50000 GROUP BY Department HAVING SUM(Salary) > 100000

/* WHERE - Filter individual records/rows (Employees)
GROUP BY will do department groups
SUM - Calcuation of total salary of that filtered rows which were filtered by WHERE
HAVING - Filter department groups based on the condition
*/

--HAVING with aggregations

-- Which department have atleast two employees

SELECT Department, COUNT(*) AS empcount FROM Jumbo
GROUP By Department HAVING Count(*) >=2

-- Which department have an average salary greater than 50000?
SELECT Department, AVG(Salary) AS Avgsalmorethn50000 FROM Jumbo
GROUP By Department HAVING AVG(Salary) > 50000


-- Which department have a maximum salary greater than 70000

SELECT Department, MAX(Salary) AS MAxsalmorethn70000 FROM Jumbo
GROUP By Department HAVING MAX(Salary) > 70000

-- GROUP BY + HAVING + ORDER BY

-- Show departments whose total salary is > 90000, starting with department having the highest salary

SELECT Department, SUM(Salary) AS totalSal FROM Jumbo
GROUP BY Department HAVING SUM(Salary) > 90000 
ORDER BY totalSal DESC

--- Logical Order of a Query

SELECT
Department,
SUM (Salary) AS TotalSal
FROM Jumbo
WHERE Salary > 50000
GROUP BY Department
HAVING SUM(Salary) > 100000
ORDER BY TotalSal DESC;


-- FROM (Get the data) - WHERE (Filter individual rows)  - GROUP BY (Create Groups) - HAVING (Filter Groups) 
-- SELECT (Return the requested columns/Calculations) - ORDER BY (Sort the final result)


/* Common mistakes done by beginners
1) Forgetting GROUP BY
2) Using WHERE with an aggregation
3) Confusing with WHERE and HAVING
4) Grouping the data at wrong level
Eg. SELECT Department, City, SUM(Salary) FROM Jumbo GROUP BY Department
5) Wrong selection of columns while grouping
Eg. SELECT Department, SUM(Salary) FROM JUMBO GROUP By City  */


-- CASE Function

-- CASE is one of the most useful SQL function for Data Analysis
-- It will allow us to create a conditional logic (IF condition goes true, THEN result, ELSE other result)

/* 
Salary >= 70000 - High
Salary >= 50000 - Medium
Otherwise - Low  */


SELECT * FROM Jumbo

SELECT Employeename, Salary,
CASE
WHEN Salary >= 70000 THEN 'High'
WHEN Salary >= 50000 THEN 'Medium'
ELSE 'Low'
END AS Salary_Category
FROM Jumbo


-- Give category if salary is > 50000 Good pay orelse badpay

SELECT *,
CASE
WHEN Salary > 50000 THEN 'Good Pay'
ELSE 'Bad Pay'
END AS SalaryCat
FROM Jumbo

/*
CASE
WHEN condition1 THEN result1
WHEN condition2 THEN result2
ELSE result3
END

For Rahul - Salary = 60000
Conditional logic 
Is salary >=70000?
Yes/No   - No

Is Salary >= 50000?
Yes/No   - Yes

Then it will Print medium   */




--- CASE with Column Grouping
SELECT
Employeename, Department,
CASE
WHEN Department = 'IT' THEN 'Technology'
WHEN Department = 'HR' THEN 'Human Resources'
WHEN Department = 'Finance' THEN 'Finance Team'
ELSE 'Other'
END AS DepartmentGroup
FROM Jumbo


-- CASE with AND

SELECT EmployeeName, Department, Salary, 
CASE 
WHEN Department = 'IT' AND Salary >= 70000 THEN 'Senior IT Salary'
WHEN Department = 'IT' THEN 'Other IT'
ELSE 'Non-IT'
END AS EmpCat
FROM Jumbo

-- CASE with aggregare functions (If CASE + aggregations - it is very powerful)

-- How many employees are earning 60000 or more?

SELECT
	COUNT(
		CASE
			WHEN Salary >= 60000 THEN 1
			END)
			AS HighSal
			FROM Jumbo

SELECT
	SUM(
		CASE 
			WHEN Salary >=60000 THEN 1
			ELSE 0
			END) AS HighSal
			FROM
			Jumbo


--- Conditional Sales analysis
SELECT
OrderID,
Amount,
CASE
	WHEN Amount>=20000 THEN 'High Value'
	WHEN Amount>= 10000 THEN 'Medium'
	ELSE 'Low Value'
	END AS OrderCategory
	FROM Jumbo

--- JOINS
/* Joins are among the most important SQL Concepts. Why?
In realtime scenarios data will never be stored in one single table
Instaed, data is distributed across related tables */

SELECT * FROM DeptData
SELECT * FROM EmpData
SELECT * FROM MgrData

/* Different Types of Joins
1) Inner Join  - Matched records from both tables
2) Left Join / Left Outer Join  - Matched records from both tables + unmatched records from left table
3) Right Join / Right Outer Join - Matched records from both tables + unmatched records from right table
4) Fuller Join / Full Outer Join - Matched records from both tables + unmatched records from both left & right table
5) Cross Join / Cartesian Join - It will give all probabilities
6) Self Join 
*/


--InnerJoin
SELECT E.EName, E.Job, E.MGR, D.Deptno, D.Dname, D.Loc
FROM EmpData E INNER JOIN DeptData D ON E.DEPTNO = D.DEPTNO

--LeftJoin
SELECT E.EName, E.Job, E.MGR, E.Deptno, D.Dname, D.Loc
FROM EmpData E LEFT JOIN DeptData D ON E.DEPTNO = D.DEPTNO

--RightJoin
SELECT E.EName, E.Job, E.MGR, D.Deptno, D.Dname, D.Loc
FROM EmpData E RIGHT JOIN DeptData D ON E.DEPTNO = D.DEPTNO

--FULLJoin
SELECT E.EName, E.Job, E.MGR, E.Deptno, D.Deptno, D.Dname, D.Loc
FROM EmpData E FULL JOIN DeptData D ON E.DEPTNO = D.DEPTNO

-- CrossJoin
SELECT E.EName, E.Job, E.MGR, E.Deptno, D.Deptno, D.Dname, D.Loc
FROM EmpData E CROSS JOIN DeptData D

/* When there are more than 2 tables
Empdata
DeptData
MgrData */

SELECT * FROM MgrData

SELECT E.Ename, E.Job, E.DeptNo, D.Dname, D.Loc, E.Mgr, M.MgrName
FROM EmpData E LEFT JOIN DeptData D ON E.DEPTNO = D.DEPTNO
LEFT JOIN MgrData M ON e.mgr = M.MGR

-- WHERE + GROUP BY + ORDER BY + HAVING + AGGREGATIONS + JOINS + SUBQUERY / CTE

-- UNION ALL
SELECT date, orderID, Sale, Loc FROM Jul_Append
UNION ALL
SELECT date, orderID, Sale, NULL AS Loc FROM Aug_Append
UNION ALL
SELECT date, orderID, Sale, NULL AS Loc FROM Sep_Append








































































