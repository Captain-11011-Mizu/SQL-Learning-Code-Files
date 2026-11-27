

--                           Different          Window          Funtions

--             OVER()    PARTITION BY    ROW_NUMBER()      RANK()      DENSE_RANK()        Rolling total                      --


SELECT first_name, last_name, gender, AVG(age) avg_age
FROM Parks_and_Recreation.employee_demographics
GROUP BY gender
;
###         This querry will not work   as names are not unique and cannot be with aggregate funtions


###                              Right   approach            ###



--                              OVER        and         PARTITION BY         funtion                                      --

SELECT first_name, last_name, gender, AVG(age) OVER(partition BY gender)
FROM Parks_and_Recreation.employee_demographics
;

##  This        OVER        function    shows value of average age, gender wise for all rows. 




--                                  Rolling Total       querry                      --

SELECT s.first_name, s.last_name, gender, sum(salary) OVER(partition BY gender order by s.employee_id) as roling_total
FROM Parks_and_Recreation.employee_demographics d
RIGHT JOIN Parks_and_Recreation.employee_salary s
    ON s.employee_id=d.employee_id
;

###     This querry will show the output of     rolling total salary gender wise, rolling total for females     and rolling total for male

SELECT s.first_name, s.last_name, gender, sum(salary) OVER(order by s.employee_id) as roling_total
FROM Parks_and_Recreation.employee_demographics d
RIGHT JOIN Parks_and_Recreation.employee_salary s
    ON s.employee_id=d.employee_id
;

###      This querry will show the output of     rolling total of salary 




--                                       ROW_NUMBER              function                                        --

SELECT s.first_name, s.last_name, gender, 
ROW_NUMBER() OVER()
FROM Parks_and_Recreation.employee_demographics d
RIGHT JOIN Parks_and_Recreation.employee_salary s
    ON s.employee_id=d.employee_id
;


##                      different use of                    ROW_NUMBER                          

SELECT s.first_name, s.last_name, gender, salary,
ROW_NUMBER() OVER(partition BY gender ORDER BY salary DESC)
FROM Parks_and_Recreation.employee_demographics d
RIGHT JOIN Parks_and_Recreation.employee_salary s
    ON s.employee_id=d.employee_id
;



--                   RANK()       and                       DENSE_RANK()              function                                   --

SELECT s.first_name, s.last_name, gender, salary,
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS dense_rank_num
FROM Parks_and_Recreation.employee_demographics d
RIGHT JOIN Parks_and_Recreation.employee_salary s
    ON s.employee_id=d.employee_id
;
##      RANK    shows duplicates  based on same value,  and     maintain count 
##      DENSE_RANK    doesn't show duplicates  for same value,  and     not maintain count


