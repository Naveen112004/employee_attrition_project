-- queries.sql
-- Useful queries for Employee Attrition Analysis

-- 1) Total employees and attrition counts
SELECT COUNT(*) AS total_employees,
       COUNT(CASE WHEN attrition='Yes' THEN 1 END) AS total_left,
       ROUND(100.0 * COUNT(CASE WHEN attrition='Yes' THEN 1 END) / COUNT(*),2) AS attrition_percent
FROM employee;

-- 2) Attrition rate by department
SELECT d.department_name,
       COUNT(*) AS total_employees,
       COUNT(CASE WHEN e.attrition='Yes' THEN 1 END) AS left_count,
       ROUND(100.0 * COUNT(CASE WHEN e.attrition='Yes' THEN 1 END) / COUNT(*),2) AS attrition_rate
FROM employee e
JOIN department d ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY attrition_rate DESC;

-- 3) Average salary by attrition
SELECT attrition, ROUND(AVG(salary),0) AS avg_salary, ROUND(AVG(satisfaction_level),2) AS avg_satisfaction
FROM employee
GROUP BY attrition;

-- 4) Tenure distribution vs attrition
SELECT years_at_company,
       COUNT(*) AS total,
       COUNT(CASE WHEN attrition='Yes' THEN 1 END) AS left,
       ROUND(100.0 * COUNT(CASE WHEN attrition='Yes' THEN 1 END) / COUNT(*),2) AS attrition_pct
FROM employee
GROUP BY years_at_company
ORDER BY years_at_company;

-- 5) Job roles with highest attrition (top 10)
SELECT job_role,
       COUNT(*) AS total,
       COUNT(CASE WHEN attrition='Yes' THEN 1 END) AS left,
       ROUND(100.0 * COUNT(CASE WHEN attrition='Yes' THEN 1 END) / COUNT(*),2) AS attrition_rate
FROM employee
GROUP BY job_role
HAVING COUNT(*) >= 3
ORDER BY attrition_rate DESC
LIMIT 10;

-- 6) Salary percentile within each department (window function)
SELECT employee_id, first_name, last_name, department_id, salary,
       PERCENT_RANK() OVER (PARTITION BY department_id ORDER BY salary) AS salary_percentile
FROM employee
ORDER BY department_id, salary DESC;

-- 7) Identify at-risk employees (example logic)
SELECT employee_id, first_name, last_name, job_role, salary, years_at_company, satisfaction_level
FROM employee
WHERE attrition = 'No'
  AND (satisfaction_level < 0.45 OR years_at_company <= 1 OR salary < (
        SELECT AVG(salary) FROM employee e2 WHERE e2.department_id = employee.department_id
      ))
ORDER BY satisfaction_level ASC;

-- 8) Correlation-like check (average monthly hours by attrition)
SELECT attrition, ROUND(AVG(monthly_hours),1) AS avg_monthly_hours
FROM employee
GROUP BY attrition;
