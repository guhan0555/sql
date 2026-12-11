-- 07_window_functions.sql : RANK, ROW_NUMBER, running totals, LAG

-- Q1. Rank students by CGPA within each department
SELECT s.name, d.dept_name, s.cgpa,
       RANK() OVER (PARTITION BY d.dept_name ORDER BY s.cgpa DESC) AS dept_rank
FROM students s JOIN departments d ON d.dept_id = s.dept_id;

-- Q2. Top scorer of every department
SELECT * FROM (
    SELECT s.name, d.dept_name, s.cgpa,
           ROW_NUMBER() OVER (PARTITION BY d.dept_name ORDER BY s.cgpa DESC) AS rn
    FROM students s JOIN departments d ON d.dept_id = s.dept_id
) t WHERE rn = 1;

-- Q3. Running total of packages
SELECT placement_id, package_lpa,
       SUM(package_lpa) OVER (ORDER BY placement_id) AS running_total
FROM placements;

-- Q4. Difference from previous placement's package (LAG)
SELECT placement_id, package_lpa,
       package_lpa - LAG(package_lpa) OVER (ORDER BY placement_id) AS diff_from_prev
FROM placements;
