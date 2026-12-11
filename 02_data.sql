-- 02_data.sql : sample data
INSERT INTO departments VALUES (1,'AI & Data Science'),(2,'CSE'),(3,'ECE'),(4,'Mechanical');

INSERT INTO students VALUES
(1,'Arun',1,8.2,0),(2,'Bala',1,7.4,1),(3,'Charan',2,9.0,0),(4,'Divya',2,7.8,0),
(5,'Eswar',3,6.9,2),(6,'Farhan',1,8.8,0),(7,'Gokul',4,7.1,1),(8,'Harini',2,8.5,0),
(9,'Ishwar',3,7.6,0),(10,'Jeeva',1,6.5,3);

INSERT INTO companies VALUES
(1,'TCS','Service'),(2,'Infosys','Service'),(3,'Wipro','Service'),
(4,'Amazon','Product'),(5,'Zoho','Product');

INSERT INTO placements VALUES
(1,1,1,3.6,'Software Engineer'),(2,3,4,28.0,'SDE-1'),(3,4,2,3.6,'Systems Engineer'),
(4,6,5,9.0,'Data Analyst'),(5,8,4,26.0,'SDE-1'),(6,9,3,3.5,'Project Engineer'),
(7,2,1,3.4,'Digital Associate'),(8,7,3,3.5,'Project Engineer');
-- Eswar (5) and Jeeva (10) are NOT placed -> useful for LEFT JOIN practice
