

--                    Must      Do      Practices       Before      Moving      forward             --


-- Context:              The City Council is auditing city spending. They need a multi-layered report to identify budget-heavy departments, find data mismatches, and select the top earners for a special review.

USE Parks_and_Recreation;

CREATE TEMPORARY TABLE temp_council_audit AS
SELECT department_name, 
COUNT(employee_id) AS total_employee,
SUM(salary) AS total_payroll,
ROUND(AVG(salary),2) AS avg_payroll
FROM Parks_and_Recreation.employee_salary AS s 
JOIN Parks_and_Recreation.parks_departments as pd
    ON s.dept_id=pd.department_id
GROUP BY department_name
;

SELECT d.employee_id, d.first_name, 'Missing Demographics' AS data_status
FROM Parks_and_Recreation.employee_demographics AS d
LEFT JOIN Parks_and_Recreation.employee_salary AS s
    ON d.employee_id=s.employee_id
WHERE s.employee_id IS NULL

UNION   ALL

SELECT s.employee_id, s.first_name, 'Missing Salary' AS data_status
FROM Parks_and_Recreation.employee_salary AS s
LEFT JOIN Parks_and_Recreation.employee_demographics AS d
    ON d.employee_id=s.employee_id
WHERE d.employee_id IS NULL
;


WITH high_funded_dept AS 
(
    SELECT pd.department_name,salary,
    CONCAT(upper(s.last_name), ', ', first_name) full_name,
    CONCAT(substr(s.last_name,1,1),'***') masked_name,
    tca.total_payroll, tca.avg_payroll,
    CASE
        WHEN salary=tca.avg_payroll THEN 'Median'
        ELSE 'Above/below Median'
    END AS pay_status,
    ROW_NUMBER() OVER(partition BY pd.department_name ORDER BY salary DESC) AS emp_rank
    FROM Parks_and_Recreation.employee_salary AS s 
    JOIN Parks_and_Recreation.parks_departments AS pd
        ON s.dept_id=pd.department_id
    JOIN temp_council_audit AS tca
        ON tca.department_name=pd.department_name
)

SELECT emp_rank,department_name, full_name, masked_name, salary, avg_payroll, pay_status
FROM high_funded_dept
WHERE total_payroll > 100000 AND emp_rank <= 2
ORDER BY department_name
;


-- Context:             You are the lead Data Analyst for the City Council. The Mayor has requested a comprehensive, three-part audit to optimize the city's workforce budget, identify data anomalies, and evaluate top talent.

USE Parks_and_Recreation;

CREATE TEMPORARY TABLE temp_dept_audit AS
SELECT department_name, COUNT(employee_id) AS employee_count, 
ROUND(avg(salary)) AS avg_salary, MAX(salary) max_salary
FROM Parks_and_Recreation.parks_departments AS pd
LEFT JOIN Parks_and_Recreation.employee_salary AS s 
    ON s.dept_id=pd.department_id
GROUP BY department_name
;

SELECT s.employee_id, s.first_name, 'Missing Demographic' as data_status
FROM Parks_and_Recreation.employee_salary AS s 
LEFT JOIN Parks_and_Recreation.employee_demographics AS d
    ON s.employee_id=d.employee_id
WHERE d.employee_id IS NULL AND ( 
    s.dept_id IS NULL or s.dept_id
    IN (
    SELECT department_id
    FROM  Parks_and_Recreation.parks_departments
    WHERE department_name in(
        SELECT department_name
        FROM Parks_and_Recreation.temp_dept_audit
        WHERE avg_salary <65000
)))


UNION 

SELECT d.employee_id, d.first_name, 'Missing Salary' AS data_status
FROM Parks_and_Recreation.employee_demographics AS d
LEFT JOIN Parks_and_Recreation.employee_salary AS s 
    ON s.employee_id = d.employee_id
WHERE s.employee_id IS NULL
;

WITH retention_table AS(
    SELECT pd.department_name, employee_id, salary, avg_salary,
    CONCAT(first_name,' ', upper(last_name)) full_name,
    CONCAT(substr(last_name,1,1), '***') masked_last_name,
    DENSE_RANK() OVER(partition BY department_name ORDER BY salary desc) as dept_rank,
    SUM(salary) OVER(partition BY department_name ORDER BY salary DESC) as rolling_dept_salary,
    CASE
        WHEN salary = max_salary THEN 'Top Earner'
        WHEN salary < avg_salary THEN 'Underpaid'
        ELSE 'Standard'
        END AS retention_status
    FROM Parks_and_Recreation.employee_salary AS s 
    JOIN Parks_and_Recreation.parks_departments AS pd
        ON s.dept_id=pd.department_id
    JOIN Parks_and_Recreation.temp_dept_audit AS tda
        ON tda.department_name=pd.department_name
)

SELECT department_name, full_name, masked_last_name, salary, dept_rank, rolling_dept_salary, retention_status
FROM retention_table
WHERE dept_rank <= 3 AND avg_salary > 55000
ORDER BY department_name ASC, salary DESC;




