

-- Basic SQL practice

SELECT*
FROM employee_demographics;

SELECT*
FROM employee_salary
;

# 
SELECT *
FROM employee_demographics
ORDER BY birth_date DESC
;

SELECT gender, AVG(age) AS avg_age, MAX(age) AS max_age, MIN(age) min_age, COUNT(gender) total_person
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40
;

SELECT first_name, gender, age
FROM employee_demographics
WHERE gender!= 'female' and age>30
;

SELECT first_name AS naam, gender, age
FROM employee_demographics
WHERE gender!= 'female' and age>50 or NOT gender <> 'female' AND age<40 
ORDER BY gender DESC
;

SELECT first_name AS name, gender, age, birth_date
FROM employee_demographics
WHERE age<40 AND birth_date LIKE '198_%'
;

SELECT first_name AS name, gender, age, birth_date
FROM employee_demographics
WHERE gender<> 'female' AND age>35 AND age<40 AND birth_date LIKE '198_%' AND '199_%'
ORDER BY age
LIMIT 4
;












