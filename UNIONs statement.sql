
--              UNIONs           statement


SELECT d.first_name, age, salary, 'High' as label
FROM employee_demographics as d
JOIN employee_salary as s
    ON d.employee_id=s.employee_id
WHERE salary > 70000
UNION
SELECT d.first_name, age, salary, 'low' as label
FROM employee_demographics as d
JOIN employee_salary as s
    ON d.employee_id=s.employee_id
WHERE salary < 70000
;


##                  Practice                ##

SELECT d.first_name, d.last_name, 'Highly Paid' as label
FROM employee_demographics as d
JOIN employee_salary as s
    ON d.employee_id=s.employee_id
WHERE salary > 70000

UNION

SELECT d.first_name, d.last_name,
CASE
    WHEN gender = 'male' THEN 'Old man'
    ELSE 'Old lady'
    END
FROM employee_demographics as d
JOIN employee_salary as s
    ON d.employee_id=s.employee_id
WHERE age > 40
ORDER BY first_name
;













