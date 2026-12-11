# SQL Hands-On: Placement Analytics

Practice SQL project built around a college placement database
(students, departments, companies, placements).

## Schema
`departments` 1—N `students` 1—N `placements` N—1 `companies`

## Structure
| File | Topics |
|------|--------|
| `01_schema.sql` | CREATE TABLE, PK, FK, constraints |
| `02_data.sql` | INSERT sample data |
| `03_basics.sql` | SELECT, WHERE, ORDER BY, LIMIT, LIKE |
| `04_joins.sql` | INNER / LEFT JOIN, anti-join |
| `05_aggregation.sql` | GROUP BY, HAVING, COUNT/AVG |
| `06_subqueries_cte.sql` | Subqueries, CTEs, Nth highest |
| `07_window_functions.sql` | RANK, ROW_NUMBER, LAG, running total |

## How to run
```bash
sqlite3 --version      # install if missing
./run_all.sh
```
Also works in MySQL 8 (run files in order).

## Skills demonstrated
Joins, aggregation, subqueries, CTEs, window functions, NULL handling.
