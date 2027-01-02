-- data creation
CREATE TABLE Employees (
    EmployeeID INT,
    EmployeeName VARCHAR(50)
);
INSERT INTO Employees (EmployeeID, EmployeeName) VALUES
(101, 'Amit'),
(102, 'Priya'),
(103, 'Rahul'),
(104, 'Neha'),
(105, 'Sanjay'),
(103, 'Rahul'),
(105, 'Sanjay');

/*
Duplicate EmployeeIDs
Cognizant is auditing an Employees table where some employee records have been mistakenly 
entered multiple times, leading to duplicate EmployeeIDs.
	The HR team wants to identify the highest EmployeeID that is unique (i.e., not duplicated).
	Write a SQL query to find the maximum EmployeeID while excluding all IDs that appear more than once.
*/
WITH unique_employees AS (
	SELECT
		EmployeeID
	FROM employees
	GROUP BY EmployeeID
	HAVING COUNT(*) = 1
)
SELECT
	MAX(EmployeeID) AS max_unique_id
FROM unique_employees;

-- OR --- using subquery

SELECT
	MAX(EmployeeID) AS max_unique_id
FROM employees
WHERE EmployeeID IN 
	(
		SELECT EmployeeID
        FROM employees
        GROUP BY EmployeeID
        HAVING COUNT(*) = 1
	);

-- OR --

SELECT
	EmployeeID,
    MAX(EmployeeID) AS max_unique_id
FROM employees
GROUP BY EmployeeID
HAVING COUNT(*) = 1;









