

-- Context: The City Manager is presenting to the board next week and needs a high-level summary of the company's demographics and payroll.

# Your Task:
            ## Write a query that shows a breakdown for each department:

            ## department_name

            ## total_employees (the count of people in that department)

            ## average_age (rounded to 1 decimal place)

            ## total_salary_payout (the sum of all salaries)

            ## A column named budget_status:

            ## If the total_salary_payout is greater than $150,000, label it 'Over Budget'.

            ## If it is between $80,000 and $150,000, label it 'On Track'.

            ## Otherwise, label it 'Under Budget'.



SELECT department_name, COUNT(s.first_name) employee_count, ROUND(avg(age),1) avg_age, SUM(salary) AS total_payout,
CASE
WHEN SUM(salary)>150000 THEN 'Over Budget'
WHEN SUM(salary) BETWEEN 80000 AND 150000 THEN 'On Track'
ELSE 'Under Budget'
END AS budget_status
FROM Parks_and_Recreation.employee_demographics AS d
RIGHT JOIN Parks_and_Recreation.employee_salary AS s 
    ON s.employee_id=d.employee_id
LEFT JOIN Parks_and_Recreation.parks_departments AS pd
    ON s.dept_id=pd.department_id
GROUP BY department_name
ORDER BY total_payout DESC
;

-- Context: The IT department is migrating to a new HR system and suspects there are data mismatches between the demographics table and the salary table.

# Your Task:
## Write a query that creates a single list of "problem" employees who exist in one table but not the other.

## Show first_name, last_name, and employee_id.

## Add a column called issue_type:

##If they exist in employee_salary but are missing from employee_demographics, label it 'Missing Demographics'.

## If they exist in employee_demographics but are missing from employee_salary, label it 'Missing Salary Record'.

SELECT s.employee_id, s.first_name,s.last_name, 'Missing Demographics' AS issue_type
FROM Parks_and_Recreation.employee_demographics AS d
RIGHT JOIN Parks_and_Recreation.employee_salary AS s
ON s.employee_id=d.employee_id
WHERE d.employee_id IS NULL

UNION

SELECT d.employee_id, d.first_name,d.last_name, 'Missing Salary' AS issue_type
FROM Parks_and_Recreation.employee_demographics AS d
LEFT JOIN Parks_and_Recreation.employee_salary AS s
ON s.employee_id=d.employee_id
WHERE s.employee_id IS NULL
;

-- Context: The PR department needs a clean, formatted contact list for an upcoming event. They only want to invite the "VIPs"—employees who work in the 'Parks and Recreation' department OR have the word 'Director' in their title.

# Your Task:
## Write a query that pulls:

## A formatted full name: "LASTNAME, Firstname" (All uppercase last name, comma, space, standard first name).

## Their occupation.

## A masked version of their last name (only the first letter, followed by 3 asterisks, e.g., K***).

SELECT CONCAT(UPPER(last_name),', ', first_name) full_name,
CONCAT(substr(last_name,1,1), '***') masked_last_name, occupation,
CASE
WHEN department_name LIKE 'Parks%' OR occupation LIKE '%Directo%' THEN 'VIP'
END AS VIPs
FROM Parks_and_Recreation.employee_salary AS s 
LEFT JOIN Parks_and_Recreation.parks_departments AS pd
ON s.dept_id=pd.department_id
WHERE CASE
WHEN department_name LIKE 'Parks%' OR occupation LIKE '%Directo%' THEN 'VIP'
END IS NOT NULL
ORDER BY full_name
;





