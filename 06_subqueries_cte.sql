-- 06_subqueries_cte.sql : subqueries, CTEs

-- Q1. Students with CGPA above overall average
SELECT name, cgpa FROM students
WHERE cgpa > (SELECT AVG(cgpa) FROM students);

-- Q2. Students placed in a Product company (IN subquery)
SELECT name FROM students
WHERE student_id IN (
    SELECT p.student_id FROM placements p
    JOIN companies c ON c.company_id = p.company_id
    WHERE c.type = 'Product');

-- Q3. CTE: department average package, then show departments above overall average
WITH dept_pkg AS (
    SELECT d.dept_name, AVG(p.package_lpa) AS avg_pkg
    FROM placements p
    JOIN students s    ON s.student_id = p.student_id
    JOIN departments d ON d.dept_id = s.dept_id
    GROUP BY d.dept_name
)
SELECT * FROM dept_pkg
WHERE avg_pkg > (SELECT AVG(package_lpa) FROM placements);

-- Q4. Second highest package (classic interview question)
SELECT MAX(package_lpa) AS second_highest
FROM placements
WHERE package_lpa < (SELECT MAX(package_lpa) FROM placements);
