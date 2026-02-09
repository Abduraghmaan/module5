CREATE DATABASE HR_DB;


CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    Bonus DECIMAL(10,2) NULL,
    HireDate DATE
);

INSERT INTO Employees VALUES
(1, 'John', 'Smith', 'john.smith@company.com', 'IT', 35000.00, 5000.00, '2021-03-15'),
(2, 'Aisha', 'Khan', 'aisha.khan@company.com', 'HR', 28000.00, NULL, '2020-07-01'),
(3, 'Michael', 'Brown', 'michael.brown@company.com', 'Finance', 42000.00, 7000.00, '2019-11-20'),
(4, 'Sara', 'Jones', 'sara.jones@company.com', 'Marketing', 30000.00, NULL, '2022-01-10'),
(5, 'David', 'Williams', 'david.williams@company.com', 'IT', 39000.00, 3000.00, '2018-05-05');

SELECT MAX(Salary) AS HighestSalary FROM Employees;

SELECT MIN(Salary) AS LowestSalary FROM Employees;

SELECT AVG(Salary) AS AverageSalary FROM Employees;

SELECT CURDATE() AS CurrentDate;

SELECT EmployeeID, CAST(Salary AS CHAR) AS Salary_Text
FROM Employees;

SELECT EmployeeID,
       DATE_FORMAT(HireDate, '%d %M %Y') AS FormattedHireDate
FROM Employees;

SELECT EmployeeID,
       CONCAT('Salary: ', Salary) AS Salary_Display
FROM Employees;

SELECT EmployeeID, FirstName, Salary,
       IF(Salary >= 35000, 'High', 'Low') AS SalaryLevel
FROM Employees;

SELECT EmployeeID, FirstName,
       IF(Bonus IS NULL, 'No Bonus', 'Has Bonus') AS BonusStatus
FROM Employees;

SELECT EmployeeID, FirstName, Department,
       CASE
           WHEN Department = 'IT' THEN 'Technical'
           WHEN Department = 'HR' THEN 'Human Resources'
           WHEN Department = 'Finance' THEN 'Finance Team'
           ELSE 'Other Department'
       END AS DepartmentCategory
FROM Employees;

SELECT EmployeeID, FirstName, Bonus
FROM Employees
WHERE Bonus IS NULL;

SELECT EmployeeID, FirstName,
       IFNULL(Bonus, 0) AS BonusAmount
FROM Employees;

SELECT EmployeeID, FirstName,
       CASE
           WHEN Bonus IS NULL THEN 'NULL'
           ELSE 'NOT NULL'
       END AS BonusStatus
FROM Employees;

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

USE HR_DB;

START TRANSACTION;

UPDATE Employees
SET Salary = Salary + 2000
WHERE EmployeeID = 1;

SELECT EmployeeID, Salary
FROM Employees
WHERE EmployeeID = 1;

COMMIT;

SELECT EmployeeID, Salary
FROM Employees
WHERE EmployeeID = 1;

START TRANSACTION;

UPDATE Employees
SET Department = 'Finance'
WHERE EmployeeID = 2;

SELECT EmployeeID, Department
FROM Employees
WHERE EmployeeID = 2;

ROLLBACK;

SELECT EmployeeID, Department
FROM Employees
WHERE EmployeeID = 2;

DELIMITER $$

CREATE PROCEDURE TransactionWithError()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction failed. Rolled back.' AS Message;
    END;

    START TRANSACTION;

    UPDATE Employees
    SET Salary = Salary + 1000
    WHERE EmployeeID = 3;

    INSERT INTO Employees (EmployeeID)
    VALUES (1);

    COMMIT;
END$$

DELIMITER ;

CALL TransactionWithError();

DELIMITER $$

CREATE PROCEDURE SuccessfulTransaction()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred. Transaction rolled back.' AS Message;
    END;

    START TRANSACTION;

    UPDATE Employees
    SET Salary = Salary + 1500
    WHERE EmployeeID = 4;

    UPDATE Employees
    SET Department = 'IT'
    WHERE EmployeeID = 5;

    COMMIT;

    SELECT 'Transaction committed successfully.' AS Message;
END$$

DELIMITER ;

CALL SuccessfulTransaction();

-- MySQL automatically rolls back only when using handlers
-- Without handlers, partial changes may persist

-- 1. Transactions ensure HR data remains accurate and consistent.
-- 2. Without transactions, partial updates may corrupt employee records.
-- 3. ROLLBACK is used when an error occurs or data integrity is at risk.
