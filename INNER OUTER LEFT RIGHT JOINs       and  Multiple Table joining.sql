

--      1.          INNER JOIN  /   JOIN            statement

# Shows only the row information that matches 

SELECT *
FROM employee_demographics AS d
INNER JOIN employee_salary AS s         ##  INNER JOIN      and         JOIN        works in the same way
    ON d.employee_id=s.employee_id
;
### The output has skipped       employee_id     2      because that doesn't match

#   Specific columns

SELECT d.employee_id, d.first_name, s.last_name, d.age, d.gender, s.salary
FROM employee_demographics AS d
JOIN employee_salary AS s 
    ON d.employee_id=s.employee_id
;


--      2.          OUTER JOINs   ( LEFT JOIN/LEFT OUTER JOIN     and     RIGHT JOIN/RIGHT OUTER JOIN )              statement


        --      2.1.         LEFT JOIN  / LEFT OUTER JOIN              statement

SELECT *
FROM employee_demographics AS d                     -- This act as   LEFT    table
LEFT OUTER JOIN employee_salary AS s                -- This act as   RIGHT   table
    ON d.employee_id=s.employee_id
;
### The output includes the row that matches with     LEFT    table   
### The output has skipped       employee_id     2      because that doesn't match


        --      2.2.         RIGHT JOIN  /  RIGHT OUTER JOIN              statement

SELECT *
FROM employee_demographics AS d                     -- This acts as   LEFT    table
RIGHT JOIN employee_salary AS s                     -- This acts as   RIGHT   table
    ON d.employee_id=s.employee_id
;
### The output includes the row that matches with     RIGHT    table   
### The output also includes the row that doesn't match       with the  LEFT  table         such as:    employee_id     2





--      3.          JOIN MULTIPLE TABLE            statement

SELECT d.employee_id as id, s.first_name, age, gender, salary, department_name
FROM employee_demographics as d
JOIN employee_salary AS s 
    ON d.employee_id=s.employee_id
JOIN parks_departments AS pd
    ON s.dept_id=pd.department_id
;



SELECT parks_departments.department_name, AVG(salary) AS avg_salary, MAX(salary) max_salary, MIN(salary) AS min_salary, AVG(age) AS avg_age
FROM employee_demographics
INNER JOIN employee_salary
    ON employee_demographics.employee_id = employee_salary.employee_id 
JOIN parks_departments
    ON employee_salary.dept_id = parks_departments.department_id
GROUP BY department_name
HAVING department_name LIKE 'Parks%'
;

SELECT *
FROM employee_salary
;

--  2.      Find the employee with less     (null) information from all the tables
SELECT s.employee_id, s.first_name, s.last_name, d.age, d.gender, s.salary, pd.department_name
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s 
    ON d.employee_id = s.employee_id
JOIN parks_departments AS pd
    ON s.dept_id=pd.department_id
ORDER BY first_name DESC
;



