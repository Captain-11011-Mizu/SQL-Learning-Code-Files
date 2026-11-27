

--                  Sub_Querry                  --

# Process using     SELECT      statement within       SELECT       statement


SELECT *
FROM
     parks_and_recreation.employee_demographics
WHERE
     employee_id IN (
          SELECT employee_id
          FROM
               parks_and_recreation.employee_salary
          WHERE
               occupation LIKE '%Director%'
     )
;


--  The City Manager suspects that some employees are being paid significantly more than their peers. They have asked the Finance department to run an audit to find all employees who are earning more than the average salary.


SELECT
     s.first_name,
     pd.department_name,
     s.salary,
     (
          SELECT AVG(salary)
          FROM
               parks_and_recreation.employee_salary
     ) avg_salary
FROM
     parks_and_recreation.employee_salary AS s
     LEFT JOIN parks_and_recreation.parks_departments AS pd
          ON s.dept_id = pd.department_id
WHERE
     salary > (
          SELECT AVG(salary)
          FROM
               parks_and_recreation.employee_salary
     )
ORDER BY
     department_name,
     salary DESC
;


--              More    Example

SELECT AVG(`MAX(age)`)
FROM 
(select gender, AVG(age), MAX(age), MIN(age)
FROM Parks_and_Recreation.employee_demographics
GROUP BY gender) agg_table                                  ## This 2nd SELECT statement is acting as a table
;

