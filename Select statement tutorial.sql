
SELECT 1+1;

SELECT *
FROM employee_salary;

SELECT*
FROM employee_demographics;

SELECT*
FROM Parks_and_Recreation.parks_departments;

SELECT department_name
FROM Parks_and_Recreation.parks_departments;

SELECT first_name, last_name, gender, age, 
age + 10
FROM Parks_and_Recreation.employee_demographics;

SELECT DISTINCT occupation
FROM Parks_and_Recreation.employee_salary;


## Order by function to sort the results in orderly way (small to large, young to old, letter case) like in this code 
# I grouped the table by age.
SELECT first_name,
gender,
age
FROM Parks_and_Recreation.employee_demographics ORDER BY age;


# WHERE function to  filter specific data, such as filter with gender, age, salary etc 
SELECT first_name, gender, age
FROM Parks_and_Recreation.employee_demographics 
WHERE age >40 AND gender = 'female';


SELECT first_name,
last_name,
age,
gender 
FROM Parks_and_Recreation.employee_demographics;

SELECT DISTINCT gender 
FROM Parks_and_Recreation.employee_demographics;

## "Male" employee aged between 30 and 50
SELECT first_name, last_name, gender, age 
FROM Parks_and_Recreation.employee_demographics  WHERE (age>=30 AND age<50) AND gender = 'male';


## Employee (male or female) aged over 40
SELECT first_name, last_name, gender, age 
FROM Parks_and_Recreation.employee_demographics WHERE (gender='male' OR gender='female') AND age>=40;


## Particular employee within specified range
SELECT *
FROM Parks_and_Recreation.employee_salary;

## Managers within salary range
SELECT first_name, last_name, occupation, salary 
FROM Parks_and_Recreation.employee_salary WHERE (occupation='office manager' OR occupation='city manager') AND salary BETWEEN 50000 AND 60000;

SELECT *
FROM Parks_and_Recreation.parks_departments;

