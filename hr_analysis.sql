hr_analysis.sql

SELECT department, AVG(salary) FROM hr
GROUP BY department 
ORDER BY AVG(salary) DESC;

SELECT employee_name, salary FROM hr ORDER BY salary DESC LIMIT 10;

SELECT 
    CASE 
        WHEN termreason = 'N/A-StillEmployed' THEN 'Current'
        ELSE 'Former'
    END AS employment_status,
    COUNT(*) AS total
FROM hr
GROUP BY employment_status;

SELECT employee_name, salary,
RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM hr;

SELECT recruitmentsource, COUNT(*) AS total_employees
FROM hr
GROUP BY recruitmentsource
ORDER BY total_employees DESC;

SELECT managername, COUNT(*) AS total_employees FROM hr 
GROUP BY managername 
ORDER BY total_employees DESC;

SELECT dateofhire, salary, position, termreason FROM hr
ORDER BY dateofhire ASC;

SELECT position, AVG(salary) AS avg_salary
FROM hr
GROUP BY position
ORDER BY avg_salary DESC;

SELECT department, 
    COUNT(*) AS total_employees,
    SUM(CASE WHEN termreason != 'N/A-StillEmployed' THEN 1 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN termreason != 'N/A-StillEmployed' THEN 1 END) * 100.0 
        / COUNT(*), 2
    ) AS turnover_rate
FROM hr
GROUP BY department
ORDER BY turnover_rate DESC;
