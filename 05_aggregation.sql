-- 05_aggregation.sql : GROUP BY, HAVING, aggregates

-- Q1. Average CGPA per department
SELECT d.dept_name, ROUND(AVG(s.cgpa),2) AS avg_cgpa
FROM students s JOIN departments d ON d.dept_id = s.dept_id
GROUP BY d.dept_name;

-- Q2. Number of placements per company
SELECT c.company_name, COUNT(*) AS offers
FROM placements p JOIN companies c ON c.company_id = p.company_id
GROUP BY c.company_name
ORDER BY offers DESC;

-- Q3. Companies with average package above 10 LPA (HAVING)
SELECT c.company_name, AVG(p.package_lpa) AS avg_pkg
FROM placements p JOIN companies c ON c.company_id = p.company_id
GROUP BY c.company_name
HAVING AVG(p.package_lpa) > 10;

-- Q4. Placement % per department
SELECT d.dept_name,
       COUNT(DISTINCT s.student_id) AS total,
       COUNT(DISTINCT p.student_id) AS placed,
       ROUND(100.0 * COUNT(DISTINCT p.student_id) / COUNT(DISTINCT s.student_id),1) AS placed_pct
FROM departments d
JOIN students s ON s.dept_id = d.dept_id
LEFT JOIN placements p ON p.student_id = s.student_id
GROUP BY d.dept_name;
