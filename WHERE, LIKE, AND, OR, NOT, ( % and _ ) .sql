
## WHERE CLAUSE


SELECT *
FROM Parks_and_Recreation.employee_salary;
WHERE first_name = 'ron'
;

SELECT *
FROM Parks_and_Recreation.employee_salary
WHERE salary >= 50000
;

SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE gender <> 'female'
;


SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE birth_date> '1985-01-01'
;


-- AND OR NOT -- LOGICAL OPERATORS

SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE birth_date> '1985-01-01' AND gender != 'male' OR NOT age<40
;

## Breaking the AND OR NOT operators
## THis code works like this [ WHERE (birth_date> '1985-01-01' AND gender != 'male') OR (NOT age<40) ] ## In PEMDAS calculation method
## Let's break this apart
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE birth_date> '1985-01-01' AND gender != 'male';  
## This will return the female (which is not = male) who born after 1985 ## Output = April & Ann


## Now, If I add OR NOT, this will return the others but born after 1985-01-01 [and age is less than 35 (NOT>35)]
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE birth_date> '1985-01-01' AND gender != 'male' OR NOT age>35;
## The only output is a male (Andy) {Because he is less than 34 and born after 1985}



-- LIKE statement
-- Special symbols ( % ) and ( _ ) 

SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE first_name LIKE 'Ann'
;

# The use of the (%) symbol ensures anything before and after of the symbol
## Let's try anything after
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE first_name LIKE 'an%' ### Two output (Ann and Andy)
;

## Let's try before
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE first_name LIKE '%nn' ### Only one name with nn (Ann)
;

## Let's try both before and after
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE first_name LIKE '%n%' ### 4 outputs with 'n'in their name (Donna, Ann, Ben, Andy)
;

## First name starts with 'A'
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE first_name LIKE 'A%' ### (April, Ann, Andy)
;


# The use of the (_) symbol is to match exact values 
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE first_name LIKE 'A__' ### Two underscores (_) means there has to be 2 value after "A" [output is ANN]
;

## Lets try both (%) (_) symbols
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE first_name LIKE 'A__%' ### Without the "A" the name has to contain more than 2 letters long [April, Ann, Andy]
;

## Let's try with other column
SELECT *
FROM Parks_and_Recreation.employee_demographics
WHERE birth_date LIKE '198_%' ### The output has to contain 198 and one number after, and the rest
;