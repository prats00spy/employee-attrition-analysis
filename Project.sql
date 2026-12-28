
CREATE DATABASE hr_analysis;
USE hr_analysis;
SELECT* FROM employee;
SELECT COUNT(*) FROM employee;
SELECT * FROM employee LIMIT 10;

SELECT 
    SUM(CASE WHEN Status='Exited' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_pct
FROM employee;

SELECT Department,
    SUM(CASE WHEN Status='Exited' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_by_dept
FROM employee
GROUP BY Department
ORDER BY attrition_by_dept DESC;      

SELECT Status, Avg(TenureYears) as AVG_TENURE FROM employee
GROUP BY Status;

SELECT ExitReason, COUNT(Status) AS EXIT_R 
FROM employee
WHERE Status = 'Exited'
GROUP BY ExitReason
ORDER BY EXIT_R DESC;

SELECT YEAR(HireDate),COUNT(HireDate) as HIRED_YEAR
FROM employee
GROUP BY YEAR(HireDate)
ORDER BY YEAR(HireDate)  ASC;

SELECT 
    CASE 
        WHEN Salary < 50000 THEN '< $50K'
        WHEN Salary BETWEEN 50000 AND 79999 THEN '$50K-$80K'
        WHEN Salary BETWEEN 80000 AND 109999 THEN '$80K-$110K'
        ELSE '$110K+'
    END AS SALARY_BAND,
    COUNT(*) AS headcount
FROM employee
GROUP BY SALARY_BAND;

select count(*) from employee
where EXITdATE IS null;
 







