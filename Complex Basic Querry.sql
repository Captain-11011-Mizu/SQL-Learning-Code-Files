
--      1.  What is the salary of each employee         and       their department name?

SELECT employee_demographics.employee_id, employee_salary.first_name, gender, age, salary, department_name
FROM employee_demographics
INNER JOIN employee_salary
ON employee_demographics.employee_id = employee_salary.employee_id 
JOIN parks_departments
ON employee_salary.dept_id = parks_departments.department_id
WHERE department_name = 'Parks and Recreation' AND age BETWEEN 25 AND 40 AND salary > 50000
ORDER BY age 
;



--      2.  Average salary of       Parks and Recreation        department only

SELECT parks_departments.department_name, AVG(salary) AS avg_salary, MAX(salary) max_salary, MIN(salary) AS min_salary, AVG(age) AS avg_age
FROM employee_demographics
INNER JOIN employee_salary
ON employee_demographics.employee_id = employee_salary.employee_id 
JOIN parks_departments
ON employee_salary.dept_id = parks_departments.department_id
GROUP BY department_name
HAVING department_name LIKE 'Parks%'
;






