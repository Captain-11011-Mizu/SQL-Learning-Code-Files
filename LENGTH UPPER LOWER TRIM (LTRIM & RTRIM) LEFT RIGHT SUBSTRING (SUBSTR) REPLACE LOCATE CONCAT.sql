

--          String          functions

#           LENGTH          statement

SELECT LENGTH('Ahmed');
### The length of my name   ( how many characters in the word)


#           Example     #

SELECT first_name, LENGTH(first_name) AS name_length
FROM employee_demographics
ORDER BY name_length
;


#           UPPER          statement

SELECT UPPER('mizu');


#           LOWER          statement
SELECT LOWER('MIZU');

#           TRIM          statement

SELECT TRIM('    Mizu   ');         ### Removes unwanted spacing

#           LTRIM          statement

SELECT LTRIM('    Mizu   ');         ### Removes unwanted spacing from the      left    or   front

#           RTRIM          statement

SELECT RTRIM('    Mizu   ');         ### Removes unwanted spacing from the      right    or   back

#           LEFT    /   RIGHT          statement

SELECT first_name,
LEFT(first_name, 3),             ###    how many Characters to view from      left  or  front
RIGHT(first_name, 3)             ###    how many Characters to view from      right  or  back
FROM employee_demographics
ORDER BY first_name 
;


#           SUBSTRING          statement

### This string is extremly useful

SELECT first_name, birth_date,
LENGTH(birth_date),
SUBSTR(birth_date, 6, 2)        

### Separating the month from birth_date       
###     SQL default date format [yyyy-mm-dd]
###     So, mm starts at position 6 and for 2 position

FROM employee_demographics;


                    ###             Example             ###
SELECT first_name, gender,
SUBSTRING(gender, 1,1) AS gender_initial            ###     like        M   or    F
### Select the gender initial
FROM employee_demographics
ORDER BY gender_initial
;

                    ###          Another   Example             ###

SELECT first_name, birth_date,
SUBSTR(birth_date, 1, 4) AS year, SUBSTRING(birth_date, 6,2) AS month, SUBSTRING(birth_date, 9,2) AS day
FROM employee_demographics
;


#           REPLACE          statement

###     REPLACE     characters in rows
SELECT first_name, REPLACE(first_name, 'A', 'B') AS name_replaced        ### Now,    A   in any name will be replaced with   B
FROM employee_demographics
ORDER BY first_name
;


#           LOCATE          statement

###     To  LOCATE  characters position
SELECT birth_date, LOCATE(0, birth_date)
FROM employee_demographics
;


#           CONCAT          statement

### Use for     joining 2 distinct columns  
SELECT first_name, last_name,
CONCAT(first_name, ' ', last_name) AS full_name      ### To put a space in the middle of the name      ' '     I used this
FROM employee_demographics;
