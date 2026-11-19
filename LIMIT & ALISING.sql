

--                              LIMIT                                    statement

SELECT*
FROM Parks_and_Recreation.employee_demographics
LIMIT 4
;

# LIMIT             statement can be used with other commands       such as:        ORDER BY    or GROUP BY

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3
;

# We can use        LIMIT       to ask for specific row

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 1
; ### This will skip the first two rows and output the next 1 row.          ### Acoording to the        ORDER BY    command  (Leslie) comes on the 3rd row so it's      2 rows after    1 row

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 1, 2 ### Here, I skipped the 1st row,     and asked for 2 more rows
; 




--                              ALIASING    (AS)                                         statement          

SELECT gender, AVG(age), MAX(age), MIN(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age)
;

# Now,      use Aliasing        (AS)        command to change the name of the colums from       AVG(age) or MAX(age)        to what name we want

SELECT gender, AVG(age) AS avg_age, MAX(age) AS max_age, MIN(age) AS min_age  ## Will change the column name from   AVG(age)    to      avg_age   and  so on 
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) >40          ## or HAVING avg_age >40
;







