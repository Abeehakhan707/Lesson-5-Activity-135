CREATE TABLE  IF NOT EXISTS DEPARTMENT(
            EMPLOYEE_ID TEXT,
            NAME TEXT,
            DEPARTMENT_ID TEXT,
            MANAGER_ID TEXT,
            SALARY REAL
);


INSERT INTO DEPARTMENT(EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY) VALUES
('E001', 'Alice', 'D001', 'M001', 50000),
('E002', 'Bob', 'D002', 'M002', 60000),
('E003', 'Charlie', 'D001', 'M001', 55000),
('E004', 'David', 'D003', 'M003', 70000),
('E005', 'Eve', 'D002', 'M002', 65000);

SELECT department_id, COUNT(*) AS   "Department Code",
        count(*) AS "Number of Employees"
FROM DEPARTMENT
GROUP BY department_id;

SELECT department_id AS "Department Code", 
        COUNT(*) AS "Number of Employees",
        SUM(salary) AS "Total Salary"
FROM DEPARTMENT
GROUP BY department_id;        

SELECT department_id AS "Department Code", 
        SUM(salary) AS "Total Salary"
FROM DEPARTMENT
WHERE MANAGER_ID = 'M002'
GROUP BY department_id;

SELECT department_id, COUNT(*) AS "Number of Employees"
FROM DEPARTMENT
GROUP BY department_id
HAVING COUNT(*) > 1;

SELECT * FROM  DEPARTMENT
ORDER BY Salary;


   


