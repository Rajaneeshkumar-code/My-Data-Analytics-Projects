--- 1. 
Create or Replace  table `hr_guided.training-courses`(
    course_id INT64 NOT NULL ,     --- NOT NULL means you can not keep  Empty or blank.it is Required Whole Number. (Comment)
    course_title string NOT NULL,  --- Required Text
    dept_id INT64,                 --- Optional  whole number
    duration_hours INT64,          --- Optional whole number
    start_date DATE,               --- it is calender date no time part 
    PRIMARY KEY (course_id) NOT ENFORCED --- Only for  Documentation , not enforced means duplicates are not prevented
);


--- 2. 
-- 1. Build the revised table (WHERE = delete, CASE = update)
CREATE OR REPLACE TABLE hr_guided.employees_fy26 AS
SELECT
  emp_id,
  dept_id,
  salary AS old_salary,
  CASE WHEN dept_id = 1 THEN ROUND(salary * 1.08)
       ELSE ROUND(salary * 1.05) END AS new_salary
FROM hr_guided.employees
WHERE status = 'Active';


--Summarise the cost by department
SELECT
  dept_id,
  COUNT(*) AS Headcount,
  SUM(new_salary - old_salary)  AS extra_annual_cost
FROM hr_guided.employees_fy26
GROUP BY dept_id
ORDER BY dept_id;
--3.

SELECT
    emp_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    dept_id,
    hire_date,
    salary
FROM hr_guided.employees
WHERE status = 'Active'
    AND dept_id IN (1, 2)
    AND hire_date >= DATE '2019-01-01'
    AND (
        first_name LIKE 'A%'
        OR first_name LIKE 'K%'
        OR first_name LIKE 'R%'
    )
ORDER BY hire_date, emp_id;

--4.

select city, count(*) AS active_employees, COUNT(DISTINCT job_id) AS distinct_roles  from `hr_guided.employees` 
where status='Active' group by city order by active_employees DESC , city  LIMIT 5;


--5.

SELECT
    dept_id,
    COUNT(*) AS Headcount,
    ROUND(AVG(salary)) AS avg_salary,
    MIN(salary) AS min_salary,
    MAX(salary) AS max_salary
FROM hr_guided.employees
WHERE status = 'Active'
GROUP BY dept_id
HAVING COUNT(*) >= 10
   AND AVG(salary) > 900000
ORDER BY avg_salary DESC;

--- 6.
SELECT
  emp_id,
  CONCAT(first_name, ' ', UPPER(last_name))          AS directory_name,
  DATE_DIFF(DATE '2025-12-31', hire_date, YEAR)      AS tenure_years,
  FORMAT_DATE('%B', hire_date)                       AS hire_month,
  SPLIT(email, '@')[OFFSET(1)]                       AS email_domain
FROM hr_guided.employees
WHERE status = 'Active'
ORDER BY hire_date, emp_id
LIMIT 10;

--- 7.
WITH pay AS (
  SELECT
    emp_id,
    salary + salary * IFNULL(bonus_pct, 0) / 100 AS total_cash,
    CASE WHEN salary < 800000  THEN 'Entry'
         WHEN salary < 1500000 THEN 'Mid'
         ELSE 'Senior' 
         END AS pay_band
  FROM hr_guided.employees
  WHERE status = 'Active'
)
SELECT
  pay_band,
  COUNT(*)              AS headcount,
  ROUND(AVG(total_cash)) AS avg_total_cash
FROM pay
GROUP BY pay_band
ORDER BY avg_total_cash;

--- 8.
SELECT
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    d.dept_name,
    j.job_title,
    e.salary,
    j.min_salary,
    j.max_salary,
    CASE
        WHEN e.salary < j.min_salary THEN 'Below band'
        ELSE 'Above band'
    END AS band_flag
FROM hr_guided.employees AS e
JOIN hr_guided.jobs AS j
    ON j.job_id = e.job_id
JOIN hr_guided.departments AS d
    ON d.dept_id = e.dept_id
WHERE e.salary < j.min_salary
   OR e.salary > j.max_salary
ORDER BY band_flag, e.emp_id;


--- 9

SELECT
  e.emp_id,
  CONCAT(e.first_name, ' ', e.last_name) AS full_name,
  e.manager_id
FROM hr_guided.employees AS e
LEFT JOIN hr_guided.performance_reviews AS r
  ON r.emp_id = e.emp_id
 AND r.review_year = 2024
WHERE e.status = 'Active'
  AND r.review_id IS NULL
ORDER BY e.emp_id;

--10.

SELECT
    m.emp_id AS manager_emp_id,
    CONCAT(m.first_name, ' ', m.last_name) AS manager_name,
    COUNT(e.emp_id) AS direct_reports
FROM hr_guided.employees AS e
JOIN hr_guided.employees AS m
    ON e.manager_id = m.emp_id
GROUP BY m.emp_id, manager_name
HAVING COUNT(e.emp_id) >= 3
ORDER BY direct_reports DESC, manager_emp_id;

---11.
WITH dept_avg AS (
  SELECT dept_id, AVG(salary) AS avg_salary
  FROM hr_guided.employees
  WHERE status = 'Active'
  GROUP BY dept_id
)
SELECT
  e.emp_id,
  e.dept_id,
  e.salary,
  ROUND(a.avg_salary)                                 AS dept_avg_salary,
  ROUND((e.salary / a.avg_salary - 1) * 100, 1)       AS pct_above_avg
FROM hr_guided.employees AS e
JOIN dept_avg AS a ON a.dept_id = e.dept_id
WHERE e.status = 'Active'
  AND e.salary > a.avg_salary
ORDER BY pct_above_avg DESC, e.emp_id
LIMIT 10;


 ---12

SELECT
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.hire_date
FROM hr_guided.employees AS e
WHERE e.status = 'Active'
  AND NOT EXISTS (
      SELECT 1
      FROM hr_guided.leave_requests AS l
      WHERE l.emp_id = e.emp_id
        AND l.status = 'Approved'
        AND l.start_date BETWEEN DATE '2025-01-01'
                            AND DATE '2025-12-31'
  )
ORDER BY e.emp_id;

--13.
    -- 1. Create the view
      CREATE OR REPLACE VIEW hr_guided.v_dept_summary AS
      SELECT
        d.dept_name,
        COUNTIF(e.status = 'Active')  AS active_headcount,                       --- countif() will count when condition is true.
        ROUND(AVG(IF(e.status = 'Active', e.salary, NULL))) AS avg_active_salary,
        COUNTIF(e.status = 'Resigned')                    AS resigned
      FROM hr_guided.departments AS d
      LEFT JOIN hr_guided.employees AS e ON e.dept_id = d.dept_id
      GROUP BY d.dept_name;
      
      -- 2. Use it like a table
      SELECT * FROM hr_guided.v_dept_summary
      ORDER BY active_headcount DESC, dept_name;






