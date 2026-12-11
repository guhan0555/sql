-- 04_joins.sql : INNER, LEFT, SELF-style anti-join

-- Q1. Student name, company, package (INNER JOIN)
SELECT s.name, c.company_name, p.package_lpa
FROM placements p
JOIN students  s ON s.student_id = p.student_id
JOIN companies c ON c.company_id = p.company_id
ORDER BY p.package_lpa DESC;

-- Q2. ALL students with placement status (LEFT JOIN)
SELECT s.name, COALESCE(c.company_name,'Not Placed') AS company
FROM students s
LEFT JOIN placements p ON p.student_id = s.student_id
LEFT JOIN companies  c ON c.company_id = p.company_id;

-- Q3. Students who are NOT placed (anti-join)
SELECT s.name
FROM students s
LEFT JOIN placements p ON p.student_id = s.student_id
WHERE p.placement_id IS NULL;

-- Q4. Department-wise student list
SELECT d.dept_name, s.name
FROM departments d
JOIN students s ON s.dept_id = d.dept_id
ORDER BY d.dept_name;
