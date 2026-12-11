-- 01_schema.sql : table design (works in SQLite & MySQL 8)
DROP TABLE IF EXISTS placements;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id   INTEGER PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    dept_id    INTEGER NOT NULL,
    cgpa       DECIMAL(3,1),
    arrears    INTEGER DEFAULT 0,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE companies (
    company_id   INTEGER PRIMARY KEY,
    company_name VARCHAR(50) NOT NULL,
    type         VARCHAR(20)   -- 'Service' or 'Product'
);

CREATE TABLE placements (
    placement_id INTEGER PRIMARY KEY,
    student_id   INTEGER NOT NULL,
    company_id   INTEGER NOT NULL,
    package_lpa  DECIMAL(4,1),
    role         VARCHAR(40),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);
