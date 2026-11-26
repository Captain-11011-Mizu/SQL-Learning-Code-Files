

--                  CASE                statement                   --

## This statement allows to add logic in    SELECT  statement           a bit like      if      statement of python and excel

###         can add multiple        logic   (WHEN)   inside one     CASE     statemnt


--                                                       EXAMPLE                                                                     --
SELECT
     first_name,
     last_name,
     CASE
          WHEN age <= 30 THEN 'Youngest'
          WHEN age > 30 AND age < 40 THEN 'Middle aged'
          WHEN age BETWEEN 40 AND 55 THEN 'Elder'
          WHEN age > 55 THEN 'Time to retire'
     END AS I_said
FROM
     Parks_and_Recreation.employee_demographics
;



-- Context: The Finance department is calculating year-end bonuses, but the rules are highly specific based on department and salary.

# The Rules:

            ## If the employee works in the 'Parks and Recreation' department AND earns a salary greater than $60,000, their bonus is 10% of their salary.

            ## If the employee works in the 'Parks and Recreation' department AND earns a salary of $60,000 or less, their bonus is 5% of their salary.

            ## If the employee works in the 'Healthcare' or 'Library' departments, their bonus is a flat $2,000 (regardless of salary).

            ## If the employee works in any other department (or has no department assigned), their bonus is a flat $500.


SELECT
     s.employee_id,
     department_name,
     s.first_name,
     s.last_name,
     salary,
     CASE
          WHEN department_name = 'Parks and Recreation' AND salary >= 60000 THEN ((salary * .1) )
          WHEN department_name = 'Parks and Recreation' AND salary < 60000 THEN ((salary * .05) )
          WHEN department_name IN ('Healthcare', 'Library') AND age > 45 THEN ((salary * .05) )
          ELSE 500
     END AS bonus_amount
FROM
     Parks_and_Recreation.employee_salary AS s
     LEFT JOIN Parks_and_Recreation.employee_demographics AS d
          ON s.employee_id = d.employee_id
     LEFT JOIN Parks_and_Recreation.parks_departments AS pd
          ON pd.department_id = s.dept_id
ORDER BY
     salary DESC
;




-- Context: HR is preparing an internal survey and wants to segment the employees into different groups to analyze data later. They need a report that categorizes employees by both age and job title.

# The Rules:

            ## Create a column called age_group:

            ## If the employee is 50 or older, label them 'Senior'.

            ## If the employee is between 35 and 49 (inclusive), label them 'Mid-Level'.

            ## If the employee is under 35, label them 'Junior'.

            ## Create a second column called job_bracket based on their occupation:

            ## If their occupation contains the word 'Director', label them 'Executive'.

            ## If their occupation contains the word 'Manager', label them 'Management'.

            ## If their occupation is anything else, label them 'Staff'.


SELECT
     s.first_name,
     s.last_name,
     CASE
          WHEN age >= 50 THEN 'Senior'
          WHEN age BETWEEN 35 AND 49 THEN 'Mid-Level'
          WHEN age < 35 THEN 'Junior'
     END AS age_groups,
     CASE
          WHEN occupation LIKE '%Director%' THEN 'Executives'
          WHEN occupation LIKE '%Manager%' THEN 'Management'
          ELSE 'Staff'
     END job_bracket
FROM
     Parks_and_Recreation.employee_salary AS s
     LEFT JOIN Parks_and_Recreation.employee_demographics AS d
          ON s.employee_id = d.employee_id
     JOIN Parks_and_Recreation.parks_departments AS pd
          ON pd.department_id = s.dept_id
ORDER BY job_bracket
;




