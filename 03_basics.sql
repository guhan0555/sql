-- 03_basics.sql : SELECT, WHERE, ORDER BY, LIMIT, DISTINCT

-- Q1. All students with CGPA >= 8
SELECT name, cgpa FROM students WHERE cgpa >= 8 ORDER BY cgpa DESC;

-- Q2. Students with no arrears and CGPA between 7 and 9
SELECT name, cgpa FROM students
WHERE arrears = 0 AND cgpa BETWEEN 7 AND 9;

-- Q3. Top 3 highest packages
SELECT student_id, package_lpa FROM placements
ORDER BY package_lpa DESC LIMIT 3;

-- Q4. Distinct roles offered
SELECT DISTINCT role FROM placements;

-- Q5. Names starting with 'A' or 'H'
SELECT name FROM students WHERE name LIKE 'A%' OR name LIKE 'H%';
