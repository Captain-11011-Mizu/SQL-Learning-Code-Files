


--                  INSERT INTO             statement                       --

## To add       new info row         into a table


SELECT *
FROM Parks_and_Recreation.employee_salary;

####    Ron Swanson        has no demographic data. Like gender, age, birth_date

                            ###             Let's add       Ron Swanson     to demographics TABLE


INSERT INTO Parks_and_Recreation.employee_demographics
VALUES (2, 'Ron', 'Swanson', 34, 'male', ' 1989-12-25 ')
;                           # EXECUTE this querry to add this data row

SELECT*
FROM Parks_and_Recreation.employee_demographics;

#                                           Check                                           #



#               DELETE      the added row to maintain authenticity                          #
DELETE FROM Parks_and_Recreation.employee_demographics
WHERE employee_id=2
;

SELECT*
FROM Parks_and_Recreation.employee_demographics;
#                                           Check                                           #




--                  UPDATE      and         SET             statement                       --

# For instance, Leslie Knope    age     should be 45

UPDATE Parks_and_Recreation.employee_demographics
    SET age = 45
WHERE first_name = 'Leslie'
;

#                                           Check                                           #
SELECT*
FROM Parks_and_Recreation.employee_demographics;            # Leslie age updated to 45 



#                                           Change Back                                           #
# Make Leslie age 44 again

UPDATE Parks_and_Recreation.employee_demographics
    SET age = 44
WHERE first_name = 'Leslie'
;
#                                           Check                                           #
SELECT*
FROM Parks_and_Recreation.employee_demographics;            # Leslie age updated back to 44








