

-- Context: The HR Director is worried about losing top talent. They want to identify employees who are the highest earners in their department but are still being paid relatively close to the department's average salary.

SELECT
     department_name,
     CONCAT(last_name, ', ', first_name) full_name,
     salary,
     dept_avg_salary,
     row_num,
     CASE
          WHEN (salary - AVG(salary) OVER (PARTITION BY department_name)) < 5000 THEN 'At Risk'
          ELSE 'Stable'
     END retention_status
FROM
     (
        SELECT
               department_name,
               s.first_name,
               s.last_name,
               salary,
               AVG(salary) OVER (PARTITION BY department_name) AS dept_avg_salary,
               RANK () OVER (PARTITION BY department_name ORDER BY
                    salary DESC) AS row_num
          FROM
               Parks_and_Recreation.parks_departments AS pd
               LEFT JOIN Parks_and_Recreation.employee_salary AS s
                    ON s.dept_id = pd.department_id
     ) AS ranked_list
     
WHERE
     row_num <= 2
ORDER BY
     department_name
;
## Output includes the NULLs as well



-- The City Council has imposed a strict $250,000 budget cap on the Parks and Recreation department (dept_id = 1). The Finance team needs to know exactly who they can afford to keep if they pay the highest earners first.

SELECT
     employee_id,
     first_name,
     last_name,
     department_name,
     salary,
     SUM(salary) OVER (PARTITION BY department_name ORDER BY
          salary DESC) AS running_payroll,
     CASE
          WHEN
               SUM(salary) OVER (PARTITION BY department_name ORDER BY
                    salary DESC) <= 250000
          THEN
               'Retain'
          ELSE 'Terminate'
     END layoff_status
FROM
     Parks_and_Recreation.parks_departments AS pd
     LEFT JOIN Parks_and_Recreation.employee_salary AS s
          ON s.dept_id = pd.department_id
WHERE
     department_name = 'Parks and Recreation'
ORDER BY
     salary DESC
;


-- The IT department is migrating to a new database and discovered severe data corruption. Some employees exist in the employee_salary table but have no record in employee_demographics, and vice versa.

SELECT s.employee_id, s.first_name,
 'Missing Demographics' AS data_status
FROM Parks_and_Recreation.employee_salary s
LEFT JOIN Parks_and_Recreation.employee_demographics d
    ON s.employee_id=d.employee_id
WHERE d.employee_id IS NULL


# All employee has salary records

UNION 

SELECT s.employee_id, s.first_name,
'Missing Salary' AS data_status
FROM Parks_and_Recreation.employee_demographics d
RIGHT JOIN Parks_and_Recreation.employee_salary s 
    ON s.employee_id=d.employee_id
WHERE s.employee_id IS NULL
;

# Only Ron Swanson has no demographic data but has salary data

