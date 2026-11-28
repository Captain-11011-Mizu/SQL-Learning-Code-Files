

--          CTEs        Common TABLE Expressions            --


######          CTE         and         Subquerry (SELECT in SELECT)        is similar but advanced             ##########


--          ##      Example of      SUBQUERRY           ##              --

SELECT AVG(avg_sal)
FROM
(SELECT gender, AVG(salary) AS avg_sal, MAX(salary) max_sal, MIN(salary) AS min_sal, COUNT(salary) sal_count
FROM Parks_and_Recreation.employee_salary AS s 
JOIN Parks_and_Recreation.employee_demographics AS d
    ON s.employee_id=d.employee_id
GROUP BY gender) 
AS Example_subquerry
;



--                       ######               Example of              CTE                       ######                        --

WITH CTE_Example AS
(SELECT gender, AVG(salary) AS avg_sal, MAX(salary) max_sal, MIN(salary) AS min_sal, COUNT(salary) sal_count
FROM Parks_and_Recreation.employee_salary AS s 
JOIN Parks_and_Recreation.employee_demographics AS d
    ON s.employee_id=d.employee_id
GROUP BY gender
)
SELECT AVG(avg_sal)
FROM CTE_Example
;
                     --              Same output as      the         SUBQUERRY               --

--      Individulal     column  naming  can be done differently    for  CTEs     --

WITH CTE_Example (gender, avg_salary, max_salary, min_salary, count_salary) AS
(SELECT gender, AVG(salary), MAX(salary), MIN(salary), COUNT(salary)
FROM Parks_and_Recreation.employee_salary AS s 
JOIN Parks_and_Recreation.employee_demographics AS d
    ON s.employee_id=d.employee_id
GROUP BY gender
)
SELECT *
FROM CTE_Example
;

##                          MULTIPLE        CTEs                    ##

-- The City Council is conducting a compensation audit. They want to find the Top 2 highest-paid employees in each department, but they only want to look at departments where those top earners are making significantly more than the department's average.

WITH a AS
--      CTE 1       --
(
SELECT department_name, AVG(salary) AS avg_salary
FROM Parks_and_Recreation.employee_salary AS s 
JOIN Parks_and_Recreation.parks_departments AS pd
    ON s.dept_id=pd.department_id
GROUP BY department_name
),
--      CTE 2       --
b AS
(
SELECT department_name, CONCAT(upper(last_name),', ', first_name) full_name, salary,
    ROW_NUMBER() OVER(partition by department_name ORDER BY salary DESC) AS rank_num
FROM Parks_and_Recreation.employee_salary AS s 
JOIN Parks_and_Recreation.parks_departments AS pd
    ON s.dept_id=pd.department_id
)

--      Final Table :       Joining     2 CTEs  together       --
SELECT a.department_name, full_name, salary, ROUND(avg_salary), ROUND((salary-avg_salary)) as salary_difference, rank_num,
CASE 
    WHEN (salary-avg_salary) > 10000 THEN 'Flag for review'
    ELSE 'Acceptable'
    END AS audit_flag
FROM b
JOIN a
    ON a.department_name=b.department_name
WHERE rank_num <=2
ORDER BY department_name, salary DESC
;




##                          RECURSIVE        CTEs                           ##


WITH RECURSIVE a AS
(
    SELECT 1 AS num

    UNION ALL

    SELECT num + 1
    FROM a
    WHERE num<5
)

SELECT*
FROM a 
;



-- Here is exactly how MySQL processes          RECURSIVE        CTE            :

                ##      The Anchor (Base Case): It runs SELECT 1 AS num. The result is 1.

                ##      First Loop: It looks at 1, checks the WHERE num < 5 (True), adds 1, and outputs 2.

                ##      Second Loop: It looks at 2, checks the WHERE (True), adds 1, and outputs 3.

                ##      Third Loop: It outputs 4.

                ##      Fourth Loop: It outputs 5.

                ##      Fifth Loop: It looks at 5. It checks the WHERE num < 5. This is False. The loop stops and terminates.
















