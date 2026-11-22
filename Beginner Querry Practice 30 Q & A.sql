
-- Parks_and_Recreation — Practice Task List


--      Level 1 — Basic SELECT & WHERE

#   1. Select all columns from employee_demographics. 
#   2. Return only first_name and age from employee_demographics.
#   3. Find all employees older than 40.
#   4. Find all female employees.
#   5. Find employees aged between 30 and 40 (inclusive).
#   6. Find employees whose first name starts with the letter 'A'.
#   7. Find employees whose first name contains the letter 'e' anywhere.

-- Level 2 — Sorting, Limiting, Deduplication
#   8. List all employees from employee_salary sorted by salary highest to lowest.
#   9. Return the top 3 highest-paid employees.
#   10. Show the second page of results with 4 rows per page, sorted by employee_id ascending.
#   11. Return the distinct list of occupations in employee_salary.
#   12. Return the distinct list of genders in employee_demographics.

--      Level 3 — Aggregates & GROUP BY
#   13. Count how many employees are in employee_demographics.
#   14. Find the average salary across all of employee_salary.
#   15. Find the highest and lowest salary in one query.
#   16. Count how many employees there are per gender.
#   17. Find the average age per gender.
#   18. Find the total salary per department (dept_id).
#   19. From the previous result, show only departments where total salary is greater than 100,000.

--          Level 4 — Odd / Even
#   20. Return all employees whose employee_id is even.
#   21. Return all employees whose employee_id is odd.

--          Level 5 — Joins
#   22. Join employee_demographics and employee_salary on employee_id, returning employee_id, first_name, and salary.
#   23. Same join, but return only employees who have both a demographics record and a salary record.
#   24. Return ALL employees from employee_demographics, even those without a salary record (salary shows NULL).
#   25. Using the previous result, return only employees who have NO salary record.
#   26. Join all three tables and return first_name, salary, and department_name.

-- Level 6 — Challenges
#   27. For each department name, show average salary and number of employees, sorted by average salary descending.
#   28. Show each employee's first_name and a column labeling them 'High' if salary is above 70,000 and 'Low' otherwise.
#   29. Find employees whose age is odd AND who earn more than 60,000.
#   30. Return the top 2 departments by total salary, including the department name.


--                                            BEGIN                                             --


--          Level 1 — Basic SELECT & WHERE

#   1
SELECT *
FROM employee_demographics;

#   2
SELECT first_name, age
FROM employee_demographics;

#   3
SELECT first_name, age
FROM employee_demographics
WHERE age > 40;

#   4
SELECT first_name, gender
FROM employee_demographics
WHERE gender <> 'male';

#   5
SELECT first_name, age
FROM employee_demographics
WHERE age BETWEEN 30 AND 40;

#   6
SELECT first_name
FROM employee_demographics
WHERE first_name LIKE 'A%';

#   7
SELECT first_name
FROM employee_demographics
WHERE first_name LIKE '%e%';


--              Level 2 — Sorting, Limiting, Deduplication


#   8
SELECT first_name, salary 
FROM employee_salary
ORDER BY salary DESC
;

#   9
SELECT first_name, salary 
FROM employee_salary
ORDER BY salary DESC
LIMIT 3
;

#   10
SELECT *
FROM employee_demographics
ORDER BY employee_id ASC
LIMIT 4 OFFSET 2;

#   11
SELECT DISTINCT(occupation)
FROM employee_salary;

#   12
SELECT DISTINCT(gender)
FROM employee_demographics;

--          Level 3 — Aggregates & GROUP BY


#   13
SELECT COUNT(first_name)
FROM employee_demographics
;

#   14
SELECT AVG(salary) avg_salary
FROM employee_salary
;

#   15
SELECT MAX(salary), MIN(salary)
FROM employee_salary
;

#   16
SELECT gender, COUNT(gender)
FROM employee_demographics
GROUP BY gender;

#   17
SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender;

#   18
SELECT dept_id, SUM(salary)
FROM employee_salary
GROUP BY dept_id
;

#   19
SELECT dept_id, SUM(salary) AS total_salary
FROM employee_salary
GROUP BY dept_id
HAVING total_salary > 100000
;


--          Level 4 — Odd / Even

#   20
SELECT first_name, employee_id
FROM employee_salary
WHERE employee_id % 2 =0
;

#   21
SELECT first_name, employee_id
FROM employee_salary
WHERE employee_id % 2 !=0
;


--          Level 5 — Joins

#   22
SELECT s.employee_id, d.first_name, salary
FROM employee_demographics AS d
JOIN employee_salary AS s 
    ON s.employee_id=d.employee_id;

#   23
SELECT s.employee_id, d.first_name, salary
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s 
    ON s.employee_id=d.employee_id
WHERE s.employee_id IS NOT NULL AND d.first_name IS NOT NULL AND salary IS NOT NULL;

#   24
SELECT s.employee_id, d.first_name, age
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s 
    ON s.employee_id=d.employee_id;

#   25
SELECT s.employee_id, d.first_name, age 
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s 
    ON s.employee_id=d.employee_id
WHERE age IS NULL
;

#   26
SELECT s.first_name, salary, department_name
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s 
    ON s.employee_id=d.employee_id
JOIN parks_departments AS pd
    ON s.dept_id=pd.department_id
;


--          Level 6 — Challenges


#   27
SELECT department_name, AVG(salary) AS avg_salary, COUNT(s.first_name) AS total_employee
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s 
    ON s.employee_id=d.employee_id
JOIN parks_departments AS pd
    ON s.dept_id=pd.department_id

GROUP BY department_name
ORDER BY avg_salary DESC
;

#   28
SELECT first_name, salary,
    CASE
        WHEN salary > 70000 THEN 'High'
        ELSE 'Low'
    END label
FROM employee_salary
ORDER BY label
;      # I don't know how to label a column         learned WITH        Deepseek

#   29
SELECT d.first_name, age, salary
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s 
    ON s.employee_id=d.employee_id
WHERE age % 2 <>0 AND salary >60000
;

#   30
SELECT department_name, SUM(salary) AS total_salary
FROM employee_demographics AS d
RIGHT JOIN employee_salary AS s 
    ON s.employee_id=d.employee_id
JOIN parks_departments AS pd
    ON s.dept_id=pd.department_id
GROUP BY department_name
ORDER BY total_salary DESC
LIMIT 2
;


