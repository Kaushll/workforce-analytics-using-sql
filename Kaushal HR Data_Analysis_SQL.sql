-- Q1) What is the total number of employees currentyl registered in the organizations?
-- Answer : 
SELECT COUNT(*) AS total_employees
FROM employees;


-- Q2) How many employees currently have an "Active" employement status?
-- Answer:
SELECT COUNT(*) as active_emp
FROM employees
WHERE employment_status = "Active"; 


-- Q3) What percentage of employees have left the company (resigned or terminated)?
-- Answer:
SELECT SUM(CASE WHEN employment_status IN ('Resigned', 'Terminated')
THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS attrition_rate_percent
FROM employees;


-- Q4) What is the average salary across all the employees?
-- Answer :
SELECT ROUND(AVG(salary),2) as avg_salary
FROM employees;


-- Q5) What is the average salary in each department, and which department pays the most?
-- Answer:
SELECT d.department_name, ROUND(AVG(e.salary),2) AS avg_salary
FROM employees e
JOIN departments d ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY avg_salary DESC;


-- Q6) What is the average salary across different job designation/roles?
-- Answer: 
SELECT designation, ROUND(AVG(salary),2) AS avg_salary_as_per_designation
FROM employees
GROUP BY designation
ORDER BY avg_salary_as_per_designation DESC;


-- Q7) What is the avergae performance rating across all employees?
-- Answer: 
SELECT ROUND(AVG(performance_rating),2) as avg_performance_rating
FROM performance;


-- Q8) Who are the employees with the highest performance ratings (top performers)?
-- Answer:
SELECT e.employee_id, e.employee_name, p.performance_rating
FROM employees e
JOIN performance p ON e.employee_id = p.employee_id
ORDER BY p.performance_rating DESC;


-- Q9) How is the bonus amount distributed across employees?
-- Answer: 
SELECT
    CASE
        WHEN bonus < 10000 THEN '0-10000'
        WHEN bonus < 20000 THEN '10000-20000'
        WHEN bonus < 30000 THEN '20000-30000'
        WHEN bonus < 40000 THEN '30000-40000'
        ELSE '40000-50000'
    END AS bonus_range,
    COUNT(*) AS employee_count
FROM performance
GROUP BY bonus_range
ORDER BY bonus_range;


-- Q10) How many employees work in each department?
-- Answer: 
SELECT 
    d.department_name,
    COUNT(e.employee_id) AS headcount
FROM departments d
LEFT JOIN employees e 
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY headcount DESC;


-- Q11) What is the ratio of male to female employees in the company?
-- Answer: 
SELECT gender, COUNT(*) AS total,
  ROUND(COUNT(*) *100 / (SELECT COUNT(*) from employees),2) as pct
FROM employees
GROUP BY gender;
  
  
  -- Q12) Which age group has the highest concentration of employees?
  -- Answer:
  SELECT
       CASE 
		   WHEN age BETWEEN 20 AND 29 THEN '20-29'
           WHEN age BETWEEN 30 AND 39 THEN '30-39'
		   WHEN age BETWEEN 40 AND 49 THEN '40-49'
           WHEN age BETWEEN 50 AND 59 THEN '50-59'
		   ELSE '59- Above'
    END AS age_range,
    COUNT(*) AS employee_count
    FROM employees
    GROUP BY age_range
    ORDER BY age_range;
  
  
-- Q13) On average, how long have employees been working at the company (based on hire date)?
-- Answer:
SELECT ROUND(AVG(DATEDIFF(CURDATE(), hire_date)) / 365, 2) AS avg_tenure_years
FROM employees;


-- Q14) How many new employees were hired each month 9hiring trend)?
-- Answer: 
SELECT DATE_FORMAT(hire_date, '%y-%m') AS hire_month, COUNT(*) AS new_hires
FROM employees
GROUP BY hire_month
ORDER BY hire_month;
 
 
 -- Q15) What is the overall attendance rate of employees (Present days/ Total Days)?
 -- Answer :
 SELECT 
    ROUND(SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS attendance_rate_pct
FROM attendance;

-- Q16) How many leaves are utilised by employees?
-- Answer: 
SELECT COUNT(*) AS leave_days
FROM attendance 
WHERE STATUS = 'Leave';


-- Q17) How are performance ratings are distributed across the company (how many employees fall in each rating range)?
-- Answer: 
SELECT
    CASE
        WHEN performance_rating < 1.5 THEN '1.0-1.5'
        WHEN performance_rating < 2.5 THEN '1.5-2.5'
        WHEN performance_rating < 3.5 THEN '2.5-3.5'
        WHEN performance_rating < 4.5 THEN '3.5-4.5'
        ELSE '4.5-5.0'
    END AS Performance_rating_range,
    COUNT(*) AS employees_count
FROM performance
GROUP BY Performance_rating_range
ORDER BY Performance_rating_range;


-- Q18) How has the employee headcount grwon over time (Year Wise)
-- Answer: 
SELECT 
    EXTRACT(YEAR FROM hire_date) AS hire_year,
    COUNT(employee_id) AS new_hires,
    SUM(COUNT(employee_id)) OVER (ORDER BY EXTRACT(YEAR FROM hire_date)) AS cumulative_employees
FROM employees
GROUP BY EXTRACT(YEAR FROM hire_date)
ORDER BY hire_year;


-- Q19) Which department has the highest attrition rate?
-- Answer:
SELECT d.department_name,
       ROUND(SUM( CASE WHEN e.employment_status IN('Resigned', 'Terminated') THEN 1 ELSE 0 END) *100 / COUNT(*), 2) AS attrition_rate_percentage
       FROM employees e
       JOIN departments d ON e.department_id = d. department_id
       GROUP BY d.department_name
       ORDER BY attrition_rate_percentage DESC;
       

-- Q20) What does the overall workforce summary look like (total headcount, active employees, attrition rate, average salary, average rating - all in one dashboard view)?
-- Answer: 
SELECT 
    (SELECT COUNT(*) FROM employees) AS total_employees,
    
    (SELECT COUNT(*) FROM employees WHERE employment_status = 'Active') AS active_employees,
    
    (SELECT ROUND(
        SUM(CASE WHEN employment_status IN ('Resigned', 'Terminated') THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) FROM employees) AS attrition_rate_pct,
    
    (SELECT ROUND(AVG(salary), 2) FROM employees) AS avg_salary,
    
    (SELECT ROUND(AVG(performance_rating), 2) FROM performance) AS avg_performance_rating;

 
       

 