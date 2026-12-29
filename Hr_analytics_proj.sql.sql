USE hr_analytics;
SHOW TABLES;

SELECT COUNT(*)
FROM `wa_fn-usec_-hr-employee-attrition`;

RENAME TABLE `wa_fn-usec_-hr-employee-attrition`
TO employees;

DESC employees;

SELECT *
FROM employees
LIMIT 5;


ALTER TABLE employees
CHANGE COLUMN `ï»¿Age` Age INT;

SHOW COLUMNS FROM employees;


-- 8 july practice --

SELECT
    MIN(MonthlyIncome) AS LowestSalary,
    AVG(MonthlyIncome) AS AverageSalary,
    MAX(MonthlyIncome) AS HighestSalary
FROM employees;

-- Find employees earning above ₹15,000.--
SELECT * FROM employees
WHERE MonthlyIncome > 15000;

/* Find the EmployeeNumber, JobRole, and MonthlyIncome of employees
 whose salary is between ₹10,000 and ₹15,000. Sort them from highest salary to lowest.*/
 
 SELECT EmployeeNumber, JobRole, MonthlyIncome
 FROM employees
 WHERE MonthlyIncome BETWEEN 10000 AND 15000
 ORDER BY MonthlyIncome DESC;

-- Find all employees from the Research & Development department who earn more than ₹12,000.--
SELECT EmployeeNumber,Department, JobRole, MonthlyIncome FROM employees
WHERE Department = 'Research & Development' AND MonthlyIncome > 12000
ORDER BY MonthlyIncome DESC;


-- Find all employees whose MonthlyIncome is NOT between ₹5,000 and ₹10,000.--
SELECT EmployeeNumber, 
       MonthlyIncome FROM employees
WHERE MonthlyIncome NOT BETWEEN 5000 AND 10000
ORDER BY MonthlyIncome ASC;

-- Find the 10 highest-paid employees.--
SELECT EmployeeNumber,
       JobRole,
       Department,
       MonthlyIncome
FROM employees
ORDER BY MonthlyIncome DESC
LIMIT 10;


-- Find all employees who earn more than the average monthly income of the company.--
SELECT  EmployeeNumber,
       JobRole,
       Department,
       MonthlyIncome
FROM employees
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees );

-- Find the employees who have the minimum MonthlyIncome in the company.--
SELECT  EmployeeNumber,
        JobRole,
        Department,
        MonthlyIncome
FROM employees
WHERE MonthlyIncome = (SELECT MIN(MonthlyIncome) FROM employees );

-- Find the average monthly salary for each department.--
SELECT Department,
       ROUND(AVG(MonthlyIncome), 2) AS AverageSalary
FROM employees
GROUP BY Department
ORDER BY AverageSalary DESC;


-- Find the departments whose average monthly salary is greater than ₹7,000.--
SELECT Department,
       ROUND(AVG(MonthlyIncome), 2) AS AverageSalary
FROM employees
GROUP BY Department
HAVING AverageSalary > 70000;

/*
Find the Department, Total Employees, Average Monthly Income (rounded to 2 decimals), Highest Monthly Income, and 
Lowest Monthly Income for each department, and sort the results by Average Monthly Income in descending order.
*/
SELECT Department, 
       COUNT(*),  
       ROUND(AVG(MonthlyIncome), 2) AS AverageSalary, 
       MAX(MonthlyIncome), 
       MIN(MonthlyIncome) 
       FROM employees
GROUP BY Department
ORDER BY AverageSalary DESC;


/*
Find the job roles that have more than 50 employees and 
display the JobRole, Total Employees, and Average Monthly Income, sorted by Total Employees in descending order.
*/

SELECT JobRole, COUNT(*) AS Employee_Count, AVG(MonthlyIncome) AS AverageIncome FROM employees
GROUP BY JobRole
HAVING COUNT(*) > 50
ORDER BY Employee_Count DESC;

/*
Find the departments where the maximum monthly income is greater than ₹18,000 and the minimum monthly income is less than ₹2,000. 
Return the Department, Highest Salary, and Lowest Salary, and sort the results by Highest Salary in descending order.
*/

SELECT Department, MAX(MonthlyIncome) AS HighestSalary, MIN(MonthlyIncome) AS LowestSalary FROM employees
GROUP BY Department
HAVING HighestSalary > 18000 AND LowestSalary <2000
ORDER BY HighestSalary DESC;
;

/*
Find the departments where the average monthly income is higher than the overall average monthly income of the company. 
Return the Department and Average Monthly Income, sorted by Average Monthly Income in descending order.
*/

SELECT Department,
       AVG(MonthlyIncome) AS AverageIncome
FROM employees
GROUP BY Department
HAVING AVG(MonthlyIncome) > (
    SELECT AVG(MonthlyIncome)
    FROM employees
)
ORDER BY AverageIncome DESC;

/*
Find the employees whose monthly income is greater than the average monthly income of their own department. 
Return the EmployeeNumber, Department, JobRole, and MonthlyIncome.
*/
SELECT EmployeeNumber,Department,JobRole, MonthlyIncome
FROM employees e1
WHERE MonthlyIncome >
(
    SELECT AVG(MonthlyIncome)
    FROM employees e2
    WHERE e1.Department = e2.Department
);


/*
Find employees who earn the highest salary in their own department. 
Return EmployeeNumber, Department, JobRole, and MonthlyIncome.
*/
SELECT EmployeeNumber, Department, JobRole, MonthlyIncome
FROM employees e1
WHERE MonthlyIncome = (
SELECT MAX(MonthlyIncome) FROM employees e2
WHERE e1.Department = e2.Department);

/*
Find employees whose monthly income is less than the average monthly income of their own JobRole.
Return EmployeeNumber, JobRole, Department, and MonthlyIncome.
*/

SELECT EmployeeNumber, JobRole, Department, MonthlyIncome
FROM employees e1
WHERE MonthlyIncome < (SELECT AVG(MonthlyIncome) FROM employees e2
WHERE e2.JobRole = e1.JobRole);


/*
Find employees who have the highest monthly income in their own JobRole. 
Return EmployeeNumber, JobRole, Department, and MonthlyIncome.
*/
SELECT EmployeeNumber, Department, JobRole, MonthlyIncome
FROM employees e1
WHERE MonthlyIncome = (
SELECT MAX(MonthlyIncome) FROM employees e2
WHERE e1.JobRole = e2.JobRole);

-- 9 July --

/*
Create a CTE named HighIncomeEmployees that stores the following columns for employees earning more than ₹15,000
*/
WITH HighIncomeEmployees AS(
SELECT EmployeeNumber,Department,JobRole, MonthlyIncome
FROM employees
WHERE MonthlyIncome > 15000
)
SELECT * FROM HighIncomeEmployees;


-- 10 July --

-- Create a CTE EmployeeList with EmployeeNumber, Department, and JobRole, then display all records.--
WITH EmployeeList AS(
SELECT EmployeeNumber, Department, JobRole
FROM employees
)
SELECT * FROM EmployeeList;

-- Create a CTE HighIncomeEmployees for employees earning more than ₹15,000, then display all records.--
WITH HighIncomeEmployees AS(
SELECT * FROM employees
WHERE MonthlyIncome > 15000
)
SELECT * FROM HighIncomeEmployees;


-- Create a CTE DepartmentAverage containing Department and the average MonthlyIncome, then display all records.--
WITH DepartmentAverage AS(
SELECT Department, AVG(MonthlyIncome) AS AverageMonthlyIncome FROM employees
GROUP BY Department)
SELECT * FROM DepartmentAverage
ORDER BY AverageMonthlyIncome DESC;


/*
Create a CTE DepartmentAverage with Department and AverageMonthlyIncome, then display employees 
whose MonthlyIncome is greater than their department's average.
*/

WITH DepartmentAverage AS (
    SELECT Department,
           AVG(MonthlyIncome) AS AverageMonthlyIncome
    FROM employees
    GROUP BY Department
)
SELECT e.EmployeeNumber,
       e.Department,
       e.JobRole,
       e.MonthlyIncome,
       d.AverageMonthlyIncome
FROM employees e
JOIN DepartmentAverage d
ON e.Department = d.Department
WHERE e.MonthlyIncome > d.AverageMonthlyIncome;


/*
Create a CTE HighIncomeEmployees for employees earning more than ₹15,000, 
then display only the EmployeeNumber, Department, and MonthlyIncome from the CTE sorted by MonthlyIncome in descending order.
*/

WITH HighIncomeEmployees AS (
SELECT EmployeeNumber,Department, MonthlyIncome
FROM employees
WHERE MonthlyIncome > 15000
)
SELECT * FROM HighIncomeEmployees
ORDER BY MonthlyIncome DESC;


-- Create a CTE DepartmentCount containing Department and TotalEmployees, then display only departments with more than 100 employees. --
WITH DepartmentCount AS (
SELECT Department, COUNT(*) AS EmployeeCount FROM employees
GROUP BY Department
)
SELECT * FROM DepartmentCount
WHERE EmployeeCount > 100;


/*
Create a CTE DepartmentAverage containing Department and AverageSalary, 
then display only departments whose average salary is greater than the company-wide average salary.
*/

WITH DepartmentAverage AS (
    SELECT Department,
           AVG(MonthlyIncome) AS AverageSalary
    FROM employees
    GROUP BY Department
)
SELECT *
FROM DepartmentAverage
WHERE AverageSalary > (
    SELECT AVG(MonthlyIncome)
    FROM employees
);


-- CASE --

-- Classify employees based on salary.--
SELECT EmployeeNumber,
       MonthlyIncome,
       CASE
           WHEN MonthlyIncome >= 15000 THEN 'High'
           WHEN MonthlyIncome >= 8000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM employees;



WITH EligibleEmployees AS (
    SELECT EmployeeNumber,
           MonthlyIncome
    FROM employees
    WHERE MonthlyIncome > 5000
)

SELECT EmployeeNumber,
       MonthlyIncome,
       CASE
           WHEN MonthlyIncome >= 15000 THEN 'High'
           WHEN MonthlyIncome >= 8000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM EligibleEmployees;

-- Department Monthly Average--
SELECT Department,
       AVG(MonthlyIncome) AS avg_income
FROM employees
GROUP BY Department
ORDER BY avg_income DESC;

-- Top 3 Employees From Each deparmtment --
WITH top_3_employees_from_each_department AS (
SELECT EmployeeNumber,MonthlyIncome,Department,
row_number() OVER(
PARTITION BY Department
Order By MonthlyIncome DESC )
AS row_num

FROM employees
)

SELECT * FROM top_3_employees_from_each_department
WHERE row_num <= 3;


-- Employees who earn more than department average --
SELECT EmployeeNumber,MonthlyIncome,Department
FROM employees e1
WHERE MonthlyIncome >
(
    SELECT AVG(MonthlyIncome)
    FROM employees e2
    WHERE e1.Department = e2.Department
);


-- Total Number of Employees --
SELECT COUNT(*)
FROM employees;

-- Total Number of Employees in each department --
SELECT Department, COUNT(*) AS employee_count 
FROM employees
GROUP BY Department;

-- How many employees are there by Gender? --
SELECT Gender,COUNT(*) AS employee_count
FROM employees
GROUP BY Gender
ORDER BY employee_count DESC;

-- How many employees are there in each EducationField? --
SELECT EducationField, COUNT(*) AS field_count
FROM employees
GROUP BY EducationField
ORDER BY field_count DESC;


-- What is the avg age of employees in each department --
SELECT Department, AVG(Age) AS avg_age
FROM employees 
GROUP BY Department
ORDER BY avg_age DESC;

-- What is the average MonthlyIncome for each JobRole? --
SELECT JobRole, AVG(MonthlyIncome) AS avg_monthly_income
FROM employees
GROUP BY JobRole
ORDER BY avg_monthly_income DESC;


-- Which employee has the highest MonthlyIncome in the company? --
SELECT EmployeeNumber, Department, JobRole, MonthlyIncome
FROM employees
ORDER BY MonthlyIncome DESC
LIMIT 1;


-- Find the Top 5 highest-paid employees in the company. --
SELECT EmployeeNumber, Department, JobRole, MonthlyIncome
FROM employees
ORDER BY MonthlyIncome DESC
LIMIT 5;


-- Rank departments by average MonthlyIncome --
SELECT Department,
       AVG(MonthlyIncome) AS avg_income
FROM employees
GROUP BY Department
ORDER BY avg_income DESC;


-- Which department spends the most on salaries overall? --
SELECT Department, SUM(MonthlyIncome)
FROM employees
GROUP BY Department
ORDER BY SUM(MonthlyIncome) DESC;


-- Which JobRole contributes the most to the company's total salary expense?-- 
SELECT JobRole, SUM(MonthlyIncome)
FROM employees
GROUP BY JobRole
ORDER BY SUM(MonthlyIncome) DESC;


-- Find the second-highest paid employee in each department.--
WITH second_highest_emp AS (
SELECT EmployeeNumber, Department, MonthlyIncome,
row_number() OVER (
Partition by Department
ORDER BY MonthlyIncome DESC )
AS row_num
FROM employees
) 
SELECT * FROM second_highest_emp
WHERE row_num = 2;

-- Rank employees within each department by salary.--
WITH top_3_each_department AS (
SELECT EmployeeNumber, Department, MonthlyIncome,
row_number() OVER (
Partition by Department
ORDER BY MonthlyIncome DESC )
AS row_num
FROM employees
) 
SELECT * FROM top_3_each_department
WHERE row_num <= 3;



-- How many employees have left the company?--
SELECT COUNT(*) FROM employees
WHERE Attrition = 'Yes';


-- Which department has the highest attrition?--
SELECT Department, COUNT(*) FROM employees
WHERE Attrition = 'Yes'
GROUP BY Department 
ORDER BY COUNT(*) DESC;


-- Which JobRole has the highest attrition?--
SELECT JobRole,
       COUNT(*) AS employees_left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY employees_left DESC;


-- Does Overtime seem to be a reason --
SELECT OverTime,  COUNT(*) AS employees_left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY OverTime 
ORDER BY employees_left DESC;


-- Which EducationField has the highest attrition?--
SELECT EducationField, COUNT(*) AS employees_left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY EducationField
ORDER BY employees_left DESC;


-- which MaritalStatus has the highest attrition? --
SELECT MaritalStatus, COUNT(*) AS employees_left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY MaritalStatus
ORDER BY employees_left DESC;

-- Which age groups experience the highest attrition? --
SELECT
    CASE
        WHEN Age <= 25 THEN '18-25'
        WHEN Age <= 35 THEN '26-35'
        WHEN Age <= 45 THEN '36-45'
        ELSE '46+'
    END AS Age_Group,
    COUNT(*) AS employees_left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY Age_Group
ORDER BY employees_left DESC;


-- Which WorkLifeBalance category experiences the highest attrition?--
SELECT WorkLifeBalance , COUNT(*) AS employee_left
FROM employees 
WHERE Attrition = 'Yes'
GROUP BY WorkLifeBalance
ORDER BY employee_left DESC;

-- Which BusinessTravel category has the highest attrition? --
SELECT BusinessTravel , COUNT(*) AS employee_left
FROM employees 
WHERE Attrition = 'Yes'
GROUP BY BusinessTravel
ORDER BY employee_left DESC;

-- Which department has the highest attrition rate?--
WITH total_employees AS (
    SELECT Department,
           COUNT(*) AS total_count
    FROM employees
    GROUP BY Department
),

employees_left AS (
    SELECT Department,
           COUNT(*) AS left_count
    FROM employees
    WHERE Attrition = 'Yes'
    GROUP BY Department
)

SELECT t.Department,
       t.total_count,
       e.left_count,
       ROUND((e.left_count * 100.0) / t.total_count, 2) AS attrition_rate
FROM total_employees t
JOIN employees_left e
ON t.Department = e.Department
ORDER BY attrition_rate DESC;


-- Average PerformanceRating in each department --
SELECT Department, AVG(PerformanceRating) AS AVG_Performance_Rating
FROM employees
GROUP BY Department
ORDER BY AVG_Performance_Rating DESC; 


-- Which JobRole has the highest average PerformanceRating?--
SELECT JobRole, AVG(PerformanceRating) AS AVG_Performance_Rating
FROM employees
GROUP BY JobRole
ORDER BY AVG_Performance_Rating DESC;


-- Find the top 3 highest-performing employees in the company.--
WITH TOP_3_Highest_Performing_Employees AS (
SELECT EmployeeNumber,Department, PerformanceRating, 
ROW_NUMBER() OVER(ORDER BY PerformanceRating DESC)
AS row_num
FROM employees
)

SELECT * FROM TOP_3_Highest_Performing_Employees
WHERE row_num <= 3;




SELECT Department, PerformanceRating, COUNT(*) AS number_of_employees
FROM employees
WHERE PerformanceRating = 4
GROUP BY Department;


-- What is the average YearsAtCompany in each department?--
SELECT Department, AVG(YearsAtCompany) AS avg_years_at_company
FROM employees
GROUP BY Department
ORDER BY avg_years_at_company DESC;

-- Which JobRole has the highest average MonthlyIncome? --
SELECT JobRole, AVG(MonthlyIncome) AS avg_monthly_income
FROM employees
GROUP BY JobRole
ORDER BY avg_monthly_income DESC;

-- Which JobRole has the highest average YearsAtCompany?--
SELECT JobRole, AVG(YearsAtCompany) AS avg_years_at_company
FROM employees
GROUP BY JobRole
ORDER BY avg_years_at_company DESC;


-- Among top performers (PerformanceRating = 4), which JobRole has the highest average MonthlyIncome?--
SELECT JobRole, PerformanceRating, COUNT(*) AS number_of_employees, AVG(MonthlyIncome)
FROM employees
WHERE PerformanceRating = 4
GROUP BY JobRole
ORDER BY AVG(MonthlyIncome) DESC;


-- Do employees with higher JobLevel earn higher salaries?--
SELECT DISTINCT JobLevel FROM employees;

SELECT JobLevel,AVG(MonthlyIncome) AS avg_monthly_income
FROM employees
GROUP BY JobLevel
ORDER BY avg_monthly_income DESC;


-- What is the average YearsAtCompany for each JobLevel?--
SELECT JobLevel, AVG(YearsAtCompany) AS avg_years_at_company
FROM employees
GROUP BY JobLevel
ORDER BY avg_years_at_company DESC;

-- Which JobLevel has the highest average PerformanceRating?--
SELECT JobLevel, AVG(PerformanceRating) AS avg_performance_rating
FROM employees
GROUP BY JobLevel
ORDER BY avg_performance_rating DESC;


-- Which employees earn more than the average salary of their JobRole?--
SELECT EmployeeNumber,(MonthlyIncome), JobRole
FROM employees e1 
WHERE MonthlyIncome > ( SELECT AVG(MonthlyIncome)FROM employees e2
WHERE e2.JobRole = e1.JobRole); 


-- Find the top 3 highest-paid employees in each JobRole.--
WITH top_3_highest_paid_employees AS (
SELECT EmployeeNumber, JobRole, MonthlyIncome,
row_number() OVER(Partition By JobRole
ORDER  BY MonthlyIncome DESC )
AS row_nr
FROM employees
)

SELECT * FROM top_3_highest_paid_employees
WHERE row_nr <= 3;

-- Find the highest-paid employee in each department.--
WITH highest_paid_employee AS (
SELECT EmployeeNumber, Department, MonthlyIncome,
RANK() OVER(Partition By Department
ORDER  BY MonthlyIncome DESC )
AS Rank_Number
FROM employees
)
SELECT * FROM highest_paid_employee
WHERE Rank_Number = 1;


-- Find the second-highest-paid employee in each JobRole.--
WITH second_highest_paid_employees AS (
SELECT EmployeeNumber, JobRole, MonthlyIncome,
dense_rank() OVER(Partition By JobRole
ORDER  BY MonthlyIncome DESC )
AS rank_nr
FROM employees
)

SELECT * FROM second_highest_paid_employees
WHERE rank_nr = 2;


-- Find the third-highest salary level in each JobRole--
WITH third_highest_paid_employees AS (
SELECT EmployeeNumber, JobRole, MonthlyIncome,
dense_rank() OVER(Partition By JobRole
ORDER  BY MonthlyIncome DESC )
AS rank_nr
FROM employees
)

SELECT * FROM third_highest_paid_employees
WHERE rank_nr = 3;


-- Find employees whose salary is above the average salary of their department AND above the average salary of their JobRole.--
SELECT EmployeeNumber, Department, JobRole,  MonthlyIncome
FROM employees e1
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e2
WHERE e2.Department = e1.Department)
AND 
MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e3
WHERE e3.JobRole = e1.JobRole);


-- Find employees whose salary is above the average salary of their department OR above the average salary of their JobRole.--
SELECT EmployeeNumber, Department, JobRole,  MonthlyIncome
FROM employees e1
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e2
WHERE e2.Department = e1.Department)
OR
MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e3
WHERE e3.JobRole = e1.JobRole);

-- Find the employee(s) with the highest salary in the entire company.--
WITH Highest_Salary AS (
SELECT EmployeeNumber, Department, JobRole, MonthlyIncome, 
RANK() OVER( ORDER BY MonthlyIncome DESC)
AS rank_number
FROM employees
)
SELECT * FROM Highest_Salary 
WHERE rank_number = 1;


-- Find the employee(s) who have the highest MonthlyIncome within each JobRole.--
WITH Highest_Salary_Across_JobRole AS (
SELECT EmployeeNumber, Department, JobRole, MonthlyIncome, 
dense_rank() OVER( 
PARTITION BY  JobRole
ORDER BY MonthlyIncome DESC)
AS rank_number
FROM employees
)
SELECT * FROM Highest_Salary_Across_JobRole
WHERE rank_number = 1;

-- Find employees whose YearsAtCompany is greater than the average YearsAtCompany of their JobRole.--
SELECT EmployeeNumber, YearsAtCompany, Department, JobRole
FROM employees e1
WHERE YearsAtCompany > (SELECT AVG(YearsAtCompany) FROM employees e2
WHERE e2.JobRole = e1.JobRole);


-- Find the employee(s) who have the longest tenure (YearsAtCompany) within each Department.--
WITH maximum_tenure_each_department AS(
SELECT EmployeeNumber, YearsAtCompany, Department,
DENSE_RANK() OVER(
PARTITION BY Department
ORDER BY YearsAtCompany DESC)
AS row_num
FROM employees
)
SELECT * FROM maximum_tenure_each_department 
WHERE row_num = 1;


-- Find the employee(s) with the highest PerformanceRating within each Department.--
WITH maximum_performance_rating_each_department AS(
SELECT EmployeeNumber, Department, PerformanceRating,
DENSE_RANK() OVER(
PARTITION BY Department
ORDER BY PerformanceRating DESC)
AS row_num
FROM employees
)
SELECT * FROM  maximum_performance_rating_each_department 
WHERE row_num = 1;


/* Find employees whose YearsAtCompany is greater than the average YearsAtCompany of their Department 
   AND whose MonthlyIncome is greater than the average MonthlyIncome of their Department */
 
 SELECT EmployeeNumber, Department, YearsAtCompany, MonthlyIncome
 FROM employees e1
 WHERE YearsAtCompany > (SELECT AVG(YearsAtCompany) FROM employees e2
 WHERE e2.Department = e1.Department)
 AND 
 MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e3
 WHERE e3.Department = e1.Department);
 
 
 /* 
 Find employees who are simultaneously:
 Above their Department's average salary
 Above their JobRole's average salary
 Above their Department's average YearsAtCompany 
*/

SELECT EmployeeNumber, YearsAtCompany, Department, JobRole, MonthlyIncome
FROM employees e1
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e2
WHERE e2.Department = e1.Department)
AND 
MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e3
WHERE e3.JobRole = e1.JobRole)
AND 
YearsAtCompany > (SELECT AVG(YearsAtCompany) FROM employees e4
WHERE e4.Department = e1.Department);

-- For each Department, find the employee(s) with the highest MonthlyIncome and the longest YearsAtCompany--
SELECT EmployeeNumber, Department, MonthlyIncome, YearsAtCompany 
FROM employees e1
WHERE MonthlyIncome = (SELECT MAX(MonthlyIncome) FROM employees e2
WHERE e2.Department = e1.Department)
AND 
YearsAtCompany = (SELECT MAX(YearsAtCompany) FROM employees e3
WHERE e3.Department = e1.Department);
 -- returns no row--
 


-- Attrition rate by Department --
SELECT Department,
       COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
       / COUNT(*) AS attrition_rate
FROM employees
GROUP BY Department
ORDER BY attrition_rate DESC;

-- Find the JobRole with the highest attrition rate.--
SELECT JobRole,
       COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
       / COUNT(*) AS attrition_rate
FROM employees
GROUP BY JobRole
ORDER BY attrition_rate DESC;

-- Find the top 3 JobRoles with the highest average MonthlyIncome.--
SELECT JobRole, AVG(MonthlyIncome)

FROM Employees
GROUP BY JobRole 
ORDER BY AVG(MonthlyIncome) DESC
LIMIT 3;


-- Find employees whose salary is in the top 5 of their Department.--
WITH top_employees AS(
SELECT EmployeeNumber, Department, MonthlyIncome,
Row_Number() OVER(
PARTITION BY Department
ORDER BY MonthlyIncome DESC
)
AS row_num
FROM employees
)

SELECT * FROM top_employees
WHERE row_num <= 5;

-- Create age groups and calculate the attrition rate for each age group.--
SELECT
    CASE
        WHEN Age <= 25 THEN '18-25'
        WHEN Age <= 35 THEN '26-35'
        WHEN Age <= 45 THEN '36-45'
        ELSE '46+'
    END AS Age_Group,

    SUM(CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*) AS attrition_rate

FROM employees
GROUP BY Age_Group
ORDER BY attrition_rate DESC;


-- Find employees whose salary is above their department average salary AND whose PerformanceRating is 4. --
SELECT EmployeeNumber, Department, MonthlyIncome, PerformanceRating
FROM employees e1
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e2
WHERE e2.Department = e1.Department) 
AND 
PerformanceRating = 4;

-- Find departments whose average PerformanceRating is higher than the overall company average PerformanceRating.--
SELECT Department,
       AVG(PerformanceRating) AS Avg_Performance
FROM employees
GROUP BY Department
HAVING AVG(PerformanceRating) >
       (SELECT AVG(PerformanceRating)
        FROM employees);
        
        
/* Find departments where:
Attrition rate is above company attrition rate
Average salary is below company average salary */

SELECT Department,
       AVG(MonthlyIncome) AS avg_salary,
       COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
       / COUNT(*) AS attrition_rate
FROM employees
GROUP BY Department
HAVING
    COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
    / COUNT(*) >
    (
        SELECT COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
               / COUNT(*)
        FROM employees
    )
AND
    AVG(MonthlyIncome) <
    (
        SELECT AVG(MonthlyIncome)
        FROM employees
    );


/*
Find employees who satisfy all three conditions:
Their MonthlyIncome is above their department's average salary.
Their YearsAtCompany is above their department's average tenure.
Their PerformanceRating is 4.
*/

SELECT EmployeeNumber, Department, MonthlyIncome,  YearsAtCompany, PerformanceRating
FROM employees e1
WHERE MonthlyIncome > (SELECT AVG(MonthlyIncome) FROM employees e2
WHERE e2.Department = e1.Department) 
AND 
YearsAtCompany > (SELECT AVG(YearsAtCompany) FROM employees e3
WHERE e3.Department = e1.Department)
AND 
PerformanceRating = 4;


/*
For each department, show:
Department
Total Employees
Average MonthlyIncome
Attrition Rate (%)
*/

SELECT Department,
       COUNT(*) AS Total_Employees,
       AVG(MonthlyIncome) AS Avg_Salary,
       COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
       / COUNT(*) AS attrition_rate
FROM employees
GROUP BY Department
ORDER BY attrition_rate DESC;

/*
Find the department with the highest attrition rate and show:
Department
Total Employees
Attrition Rate
*/
SELECT Department, COUNT(*) AS Total_Employees,
 COUNT( CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
       / COUNT(*) AS attrition_rate
FROM employees
GROUP BY Department
ORDER BY attrition_rate DESC
LIMIT 1;


/*
Find the employee(s) with the highest salary in each department.
Return:
EmployeeNumber
Department
MonthlyIncome
*/

WITH top_employee_across_each_department AS(
SELECT EmployeeNumber, Department, MonthlyIncome,
dense_rank() OVER( 
partition by Department
ORDER BY MonthlyIncome DESC
) AS salary_rank
FROM employees
)
SELECT * FROM top_employee_across_each_department
WHERE salary_rank = 1;


/*
Find the department(s) that satisfy both:
Above-company-average attrition rate
Below-company-average salary
*/
SELECT Department,
       COUNT(*) AS total_employees,
       AVG(MonthlyIncome) AS avg_income,
       COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
       / COUNT(*) AS attrition_rate
FROM employees
GROUP BY Department
HAVING
    COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
    / COUNT(*) >
    (
        SELECT COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
               / COUNT(*)
        FROM employees
    )
AND
    AVG(MonthlyIncome) <
    (
        SELECT AVG(MonthlyIncome)
        FROM employees
    );
