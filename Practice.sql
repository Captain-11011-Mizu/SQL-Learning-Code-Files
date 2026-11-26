

--                              Beginner Level: HR & Payroll Data Cleaning (15 Questions)                                           --

-- 1. Standardized Directory: Create a directory list showing the employee_id and a column called full_name formatted exactly like this: "KNOOPE, Leslie" (All uppercase last name, comma, space, then first name with standard capitalization).

SELECT employee_id, CONCAT(upper(last_name), ', ', first_name) AS full_name
FROM
     Parks_and_Recreation.employee_demographics
;


-- 2. Corporate Emails: Generate a company email for every employee in employee_salary using the format: firstname.lastname@parksandrec.gov. Make sure all letters are lowercase.

SELECT
     employee_id,
     CONCAT(lower(first_name), '.', lower(last_name), '@parksandrec.gov') AS email_id
FROM
     Parks_and_Recreation.employee_salary
;


-- 3. Initials Extraction:      The IT department needs to create user IDs. For every employee in employee_demographics, pull their first_name and last_name and create a column with just their initials (e.g., Leslie Knope = LK). All uppercase.

SELECT
     employee_id,
     first_name,
     last_name,
     CONCAT(SUBSTR(first_name, 1, 1), SUBSTR(last_name, 1, 1), employee_id) AS IDs
FROM
     Parks_and_Recreation.employee_demographics
;


-- 4. Data Quality Check:       HR suspects some people are typing extra spaces in the occupation column. Write a query to view all occupations from employee_salary with all leading and trailing spaces completely removed.

SELECT employee_id, TRIM(occupation)
FROM
     Parks_and_Recreation.employee_salary
;


-- 5. Name Length Anomaly:      The payroll system flagged an error. Find all employees in employee_demographics whose first_name is longer than 5 characters.

SELECT employee_id, first_name, LENGTH(first_name) AS name_length
FROM
     Parks_and_Recreation.employee_demographics
HAVING
     name_length > 5
;


-- 6. Job Title Abbreviation:        The ID badges have limited space. Select first_name and occupation from employee_salary, but replace the word "Director" with "Dir." in the occupation column.

SELECT employee_id, REPLACE(occupation, 'Director', 'Dir') AS new_title
FROM
     Parks_and_Recreation.employee_salary
;


-- 7. Mid-Level Salary Audit:       Find all employees in employee_salary whose salary is between $50,000 and $70,000 (inclusive).

SELECT employee_id, salary
FROM
     Parks_and_Recreation.employee_salary
WHERE
     salary BETWEEN 50000 AND 70000
;


-- 8. Missing Department:           The system requires every employee to be assigned to a department. Find all employees in employee_salary who do not have a dept_id (like Andy Dwyer).

SELECT employee_id, dept_id
FROM
     Parks_and_Recreation.employee_salary
WHERE
     dept_id IS NULL
;


-- 9. Targeted Search:          Find all employees in employee_salary whose occupation contains the exact word "Manager" anywhere in the text. (Hint: Use LOCATE).

SELECT employee_id, occupation, LOCATE('Manager', occupation) AS managers
FROM
     Parks_and_Recreation.employee_salary
WHERE
     LOCATE('Manager', occupation)
;


-- 10. Pagination for the Portal:       The HR portal only shows 3 employees per page, sorted by employee_id ascending. Write a query to pull the second page of results (employees 4, 5, and 6).

SELECT *
FROM
     Parks_and_Recreation.employee_salary
LIMIT 3 OFFSET 3
; # output: April, Jerry, Donna


-- 11. Birth Year Extraction:       The birth_date column in employee_demographics is stored as text (MM/DD/YYYY). Write a query to extract just the 4-digit Year for every employee using string functions.

SELECT first_name,
SUBSTR(
    birth_date, 1,4
) AS birth_year     ##  SQL   default format is yyyy/mm/ddd
FROM Parks_and_Recreation.employee_demographics
;


-- 12. Department Tag:      Select first_name and salary from employee_salary. Add a new column called dept_tag that takes the first 3 letters of their occupation, makes them uppercase, and adds the dept_id to the end (e.g., "OFF-1").

SELECT
     first_name,
     CONCAT(SUBSTRING(upper(occupation), 1, 3), '-', dept_id) AS dept_tag,
     salary
FROM
     Parks_and_Recreation.employee_salary
;


-- 13. Age Range Filter:    Find all employees in employee_demographics who are between the ages of 35 and 45.

SELECT *
FROM
     Parks_and_Recreation.employee_demographics
WHERE
     age BETWEEN 35 AND 45
;


-- 14. Masking PII:         For a public-facing report, you need to mask the last names in employee_demographics so only the first letter is visible, followed by 3 asterisks (e.g., "Knope" becomes "K***").

SELECT
     first_name,
     REPLACE(first_name, SUBSTR(first_name, 2, 5), '***') AS replaced_name
FROM
     Parks_and_Recreation.employee_demographics
;


-- 15. Domain Extraction:       The IT department wants to know which email domains are used, but there is no email column yet. Using the first_name column, pretend you are generating an email and extract just the @parksandrec.gov part using the RIGHT function.

SELECT
     first_name, RIGHT(CONCAT(first_name, '@parksandrec.gov'), 16) AS email_domain
FROM
     Parks_and_Recreation.employee_demographics
;


                    #####                  if the table contains a thousand data                ####

SELECT first_name, 
RIGHT(
    CONCAT(first_name,'@parksandrec.gov'),  ## This is the column with whole email
LENGTH(
    concat(first_name,'@parksandrec.gov'))  ## This calculates total character length of an email
    - 
    LOCATE('@', concat(first_name,'@parksandrec.gov')) ## This locates the position of  @      and subtracts. ( 20 email char - 5 @ position) = domain is 15 character      and     @       is +1
    + 1
) 
  AS email_domain
FROM Parks_and_Recreation.employee_demographics
;


--                                              Extra Practice                                          --

SELECT
     RIGHT('mizu@gmail.com', LENGTH('mizu@gmail.com') - LOCATE('@', 'mizu@gmail.com') + 1)
;




--                          Intermediate Level: Corporate Reporting & Analysis (20 Questions)                        --


-- 16. The "Ghost" Employee:        Ron Swanson (Employee 2) exists in employee_salary but is missing from employee_demographics. Write a LEFT JOIN query to find all employees who have a salary record but no demographic record.

SELECT s.first_name, s.last_name, age, birth_date, salary
FROM
     Parks_and_Recreation.employee_salary AS s
     LEFT OUTER JOIN Parks_and_Recreation.employee_demographics AS d
          ON d.employee_id = s.employee_id
WHERE
     d.employee_id IS NULL
;       ### Output: Ron

-- 17. Department Roster:       Generate a report showing department_name, first_name, last_name, and salary. Sort the results by department_name alphabetically, and then by salary highest to lowest.

SELECT department_name, first_name, last_name, salary
FROM
     Parks_and_Recreation.employee_salary AS s
     LEFT JOIN Parks_and_Recreation.parks_departments AS pd
          ON s.dept_id = pd.department_id
ORDER BY
     department_name,
     salary DESC
;

-- 18. Anonymous Survey:        You need to send out a survey. Generate a list of all employees showing their first_name, age, and a masked last name (First letter + 3 asterisks). Only include employees who are older than 40.

SELECT first_name, age, REPLACE(last_name, SUBSTR(last_name, '2%'), '***')
FROM
     Parks_and_Recreation.employee_demographics
WHERE
     age >= 40
; # Output: leslie, jerry donna, chris, mark

-- 19. Managerial Format:       Find all employees whose occupation contains the word "Director". Display their name as: "Director: LASTNAME, Firstname".

SELECT
     employee_id,
     CONCAT(
          (CASE
               WHEN occupation LIKE '%director%' THEN 'Director:'
               ELSE occupation
          END), ' ', UPPER(last_name), ' ', first_name
     ) AS directors_names
FROM
     Parks_and_Recreation.employee_salary
WHERE
     occupation LIKE '%Director%'
;

-- 20. Departmental Cost:       Calculate the total salary paid per department_name. Ensure departments with no employees (like Animal Control) are included with a total of 0 or NULL.

SELECT department_name, SUM(salary) AS total_salary
FROM
     Parks_and_Recreation.employee_salary AS s
     JOIN Parks_and_Recreation.parks_departments AS pd
          ON s.dept_id = pd.department_id
GROUP BY
     department_name
;

-- 21. Deep Pagination:     Sort all employees by salary from highest to lowest. The accounting team wants to see the 3rd page of results, assuming 3 employees per page. Write the query using LIMIT and OFFSET.

SELECT *
FROM
     Parks_and_Recreation.employee_salary
ORDER BY
     salary DESC
LIMIT 3 OFFSET 6
;

-- 22. Occupation Cleanup: Group the employee_salary table by occupation to see how many people have each title. However, use LTRIM and RTRIM on the occupation to ensure "Office Manager" and "Office Manager " are grouped together.

SELECT TRIM(occupation), COUNT(occupation)
FROM
     Parks_and_Recreation.employee_salary
GROUP BY
     TRIM(occupation)
;

-- 23. Name Formatting & Sorting: Create a contact list of all employees (from both tables if necessary). Format their name as Lastname, F. (Last name, comma, first initial). Sort them by the length of their last name (longest first).

SELECT CONCAT(last_name, ', ', LEFT(first_name, 1), '.') AS formated_name
FROM
     Parks_and_Recreation.employee_salary
ORDER BY
     LENGTH(formated_name) DESC
; # Output: like Knope, L:

-- 24. Salary Audit: Find employees who earn more than $60,000. Extract their first name and the first word of their occupation. (Hint: use LOCATE and SUBSTRING to grab everything before the first space).

SELECT
     first_name,
     TRIM(SUBSTR(occupation, 1, LOCATE(' ', occupation))) AS first_occupation_word,
     salary
FROM
     Parks_and_Recreation.employee_salary
WHERE
     salary > 60000
;

-- 25. Abbreviated Titles: Create a report for the parks_departments and employee_salary. Show the department_name and the employee's full name. Replace "Assistant to the Director" with "Asst. to Dir." to save space on the report.

SELECT
     department_name,
     CONCAT(first_name, ' ', last_name) AS full_name,
     REPLACE(occupation, "Assistant to the Director", "Asst. to Dir.") AS formatted_occupation
FROM
     Parks_and_Recreation.employee_salary AS s
     RIGHT JOIN Parks_and_Recreation.parks_departments AS pd
          ON s.dept_id = pd.department_id
;

-- 26. The Unstaffed: Find all department_names that currently have zero employees assigned to them. (Hint: Use a LEFT JOIN from parks_departments to employee_salary and filter for NULL salary).

SELECT department_name, salary
FROM
     Parks_and_Recreation.parks_departments AS pd
     LEFT JOIN Parks_and_Recreation.employee_salary AS s
          ON s.dept_id = pd.department_id
WHERE
     salary IS NULL 
;   # output: animal control, Library

-- 27. Age vs. Experience: HR wants to know if older employees are in higher-paying roles. Display first_name, age, salary, and a new column that calculates their salary divided by their age. (Round to 2 decimal places if you know how, otherwise just return the raw math).

SELECT s.first_name, age, salary, ROUND((salary / age), 2) AS calculation
FROM
     Parks_and_Recreation.employee_salary AS s
     LEFT JOIN Parks_and_Recreation.employee_demographics AS d
          ON s.employee_id = d.employee_id
ORDER BY
     calculation DESC
;

-- 28. String Match: Find employees whose first_name and last_name start with the exact same letter (e.g., "Leslie Knope" starts with L and K — doesn't match. But let's pretend someone is "Donna Dunn"). Use LEFT to test the first character of both names.

SELECT LEFT('Donna', 1) AS first_name, LEFT('Dunn', 1) AS last_name;


-- 29. Roster Reconstruction: Create a single list of every single person's name that exists in either table. Do not show duplicates. (Hint: UNION or a FULL JOIN — if you haven't learned UNION, use a LEFT JOIN and RIGHT JOIN conceptually, or just focus on getting everyone from the demographics table and appending the missing salary employees).

SELECT first_name, last_name
FROM
     Parks_and_Recreation.employee_demographics
UNION
SELECT first_name, last_name
FROM
     Parks_and_Recreation.employee_salary;

-- 30. Email Format Anomalies: Generate the firstname.lastname@parksandrec.gov email for everyone. Then, find all generated emails where the first_name part is longer than 5 characters.

SELECT
     CONCAT(lower(s.first_name), '.', lower(s.last_name), '@parksandrec.gov') AS emails
FROM
     Parks_and_Recreation.employee_salary AS s
     LEFT JOIN Parks_and_Recreation.employee_demographics AS d
          ON s.employee_id = d.employee_id
WHERE
     LENGTH(s.first_name) > 5
; # output: leslie.knope@parksandrec.gov

-- 31. Budget Allocation: Show the department_name, the highest salary in that department, and the lowest salary in that department.

SELECT department_name, MAX(salary), MIN(salary)
FROM
     Parks_and_Recreation.employee_salary AS s
     LEFT JOIN Parks_and_Recreation.parks_departments AS pd
          ON s.dept_id = pd.department_id
GROUP BY
     department_name
;

-- 32. Character Search: The city is doing an audit on titles. Find all employees in employee_salary where the letter 'e' appears at least 3 times in their occupation.

SELECT first_name, occupation, LOCATE('e', occupation) >= 3 AS filter_occupation
FROM
     Parks_and_Recreation.employee_salary
WHERE
     LOCATE('e', occupation) >= 3 = 'false'
; # output= leslie, tom
###########################         This is incorrect           ########################

######          Correct             #######

SELECT
     first_name,
     occupation,
     (LENGTH(occupation) - LENGTH(REPLACE(lower(occupation), 'e', ''))) AS e_count
FROM
     Parks_and_Recreation.employee_salary
WHERE
     (LENGTH(occupation) - LENGTH(REPLACE(lower(occupation), 'e', ''))) >= 3
;

-- 33. The "Y" Factor: Find all employees in employee_demographics whose first_name or last_name ends with the letter 'y'.

SELECT *
FROM
     Parks_and_Recreation.employee_demographics
WHERE
     RIGHT(first_name, 1) = 'y'
     OR RIGHT(last_name, 1) = 'y'
;

-- 34. Partial Masking: Create a query that shows first_name and last_name. For the last name, show only the first 2 letters, and replace the rest with dashes (e.g., "Knope" becomes "Kn---").

SELECT first_name, CONCAT(SUBSTR(last_name, 1, 2), '---')
FROM
     Parks_and_Recreation.employee_demographics
;

-- 35. Departmental Averages: Show the department_name, the average salary (rounded), and the average age of the employees in that department.

SELECT
     department_name,
     ROUND(AVG(salary)) AS average_salary,
     ROUND(avg(age)) AS rounded_avg_age
FROM
     Parks_and_Recreation.employee_demographics AS d
     JOIN Parks_and_Recreation.employee_salary AS s
          ON s.employee_id = d.employee_id
     JOIN Parks_and_Recreation.parks_departments AS pd
          ON pd.department_id = s.dept_id
GROUP BY
     department_name
;





