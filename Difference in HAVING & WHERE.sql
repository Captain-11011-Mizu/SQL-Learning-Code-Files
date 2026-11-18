
-- WHERE            staatement a bit more

SELECT *
FROM employee_demographics
WHERE (gender != 'male' AND age >= 30)
;

# OR NOT            statement
SELECT *
FROM employee_demographics
WHERE (gender != 'male' AND age >= 30) or (NOT birth_date LIKE '199_%')
ORDER BY gender
;

# NOT birth_date LIKE '199_%'           will skip dates starting with 199,      but will count all the others.
SELECT*
FROM Parks_and_Recreation.employee_demographics
WHERE NOT birth_date LIKE '199_%'
ORDER BY gender 
;


# Attempt to use        GROUP BY        with calculation
SELECT gender, AVG(age)
FROM Parks_and_Recreation.employee_demographics
WHERE AVG(age) > 40
GROUP BY gender
;
## But this will not work             Output:     MySQL Error (1111): Invalid use of group function


########         Here comes             HAVING          statement           ########


-- HAVING               statement

SELECT gender, AVG(age)
FROM Parks_and_Recreation.employee_demographics
GROUP BY gender
HAVING AVG(age) > 40
;

### Another example

SELECT occupation, AVG(salary)
FROM Parks_and_Recreation.employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 70000
;
















