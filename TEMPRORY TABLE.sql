

--      Temopary Tables         --

##      Such table is only visible during exact session / connection ( or querry )
####          Restore intermediate results:
#######                                    1.  Can be used like CTE
#######                                    2.  Manipulate date before entering to the main table 


--              2   ways to create          TEMP        table

#           1.      Less Popular way

CREATE TEMPORARY TABLE temp_tabel                       ## this is the name
(
    first_name VARCHAR(50), last_name VARCHAR(50), fav_movie VARCHAR(100)
);       ##       VARCHAR     is variable character
##  The output will not show anything,          to see the temp_table   use     SELECT      querry

SELECT*
FROM Parks_and_Recreation.temp_table;

INSERT INTO temp_table
VALUES ('Mizu', 'Ahmed', 'The Shawshank Redemption');

SELECT*
FROM temp_table;

####                    This    is      not     good     way    to      CREATE      temporary     TABLE                     



#           2.      Most    used   way


SELECT*
FROM employee_salary;


CREATE TEMPORARY TABLE salary_over_50k
SELECT*
FROM employee_salary
WHERE salary >= 50000
;

SELECT*
FROM salary_over_50k;

##      The output will create a temporary table only for this connection





















