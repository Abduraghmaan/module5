USE HR_DB;

SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department;

SELECT Department, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department;

SELECT Department, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Department;

SELECT YEAR(HireDate) AS HireYear, COUNT(*) AS TotalHired
FROM Employees
GROUP BY YEAR(HireDate);

SELECT MAX(Salary) AS HighestSalary FROM Employees;
SELECT MIN(Salary) AS LowestSalary FROM Employees;
SELECT AVG(Salary) AS AverageSalary FROM Employees;

SELECT COUNT(DISTINCT Department) AS DistinctDepartments
FROM Employees;

SELECT COUNT(DISTINCT Department) AS DistinctJobTitles
FROM Employees;

SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 3;

SELECT Department, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 60000;

SELECT *
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

SELECT *
FROM Employees
WHERE HireDate > (SELECT MIN(HireDate) FROM Employees);

SELECT *
FROM Employees
WHERE Salary >
    (SELECT AVG(Salary) FROM Employees WHERE Department = 'IT');

SELECT *
FROM Employees
WHERE Department IN (
    SELECT Department
    FROM Employees
    GROUP BY Department
    HAVING AVG(Salary) > 60000
);

SELECT *
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Employees x
    WHERE x.Department = e.Department
    AND x.Salary > e.Salary
);

CREATE VIEW vw_EmployeeSummary AS
SELECT CONCAT(FirstName, ' ', LastName) AS FullName,
       Department,
       Salary
FROM Employees;

SELECT Department, AvgSalary
FROM (
    SELECT Department, AVG(Salary) AS AvgSalary
    FROM Employees
    GROUP BY Department
) AS DeptAvg;

WITH DeptSalaries AS (
    SELECT Department, SUM(Salary) AS TotalSalary
    FROM Employees
    GROUP BY Department
)
SELECT *
FROM DeptSalaries
WHERE TotalSalary > 200000;

SELECT EmployeeID FROM Employees WHERE Department = 'IT'
UNION
SELECT EmployeeID FROM Employees WHERE Department = 'HR';

SELECT EmployeeID FROM Employees WHERE Department = 'IT'
UNION ALL
SELECT EmployeeID FROM Employees WHERE Department = 'HR';

SELECT *
FROM Employees
WHERE Department = 'IT'
AND EmployeeID NOT IN (
    SELECT EmployeeID FROM Employees WHERE Department = 'HR'
);

SELECT DISTINCT e1.*
FROM Employees e1
JOIN Employees e2
ON e1.EmployeeID = e2.EmployeeID
WHERE e1.Department = 'IT'
AND e2.Salary > 60000;

SELECT *,
RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS SalaryRank
FROM Employees;

SELECT *,
ROW_NUMBER() OVER (ORDER BY HireDate) AS HireOrder
FROM Employees;

SELECT *,
SUM(Salary) OVER (ORDER BY HireDate) AS RunningTotal
FROM Employees;

SELECT *,
SUM(Salary) OVER (PARTITION BY Department) AS DepartmentTotal
FROM Employees;

SELECT
SUM(CASE WHEN Department = 'IT' THEN Salary ELSE 0 END) AS IT_Salary,
SUM(CASE WHEN Department = 'HR' THEN Salary ELSE 0 END) AS HR_Salary,
SUM(CASE WHEN Department = 'Sales' THEN Salary ELSE 0 END) AS Sales_Salary
FROM Employees;

SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department WITH ROLLUP;

DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN DeptName VARCHAR(50))
BEGIN
    SELECT *
    FROM Employees
    WHERE Department = DeptName;
END $$

DELIMITER ;

CALL GetEmployeesByDepartment('IT');
CALL GetEmployeesByDepartment('HR');

DELIMITER $$

CREATE PROCEDURE SalaryCheck()
BEGIN
    DECLARE avgSalary DECIMAL(10,2);

    SELECT AVG(Salary) INTO avgSalary FROM Employees;

    IF avgSalary > 60000 THEN
        SELECT 'High Average Salary' AS Message;
    ELSE
        SELECT 'Low Average Salary' AS Message;
    END IF;
END $$

DELIMITER ;

SET @sql = 'SELECT * FROM Employees WHERE Salary > ?';
PREPARE stmt FROM @sql;
SET @minSalary = 60000;
EXECUTE stmt USING @minSalary;
DEALLOCATE PREPARE stmt;

DELIMITER $$

CREATE PROCEDURE SafeInsert()
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'An error occurred during execution' AS ErrorMessage;
    END;

    INSERT INTO Employees (EmployeeID)
    VALUES (1);
END $$

DELIMITER ;
