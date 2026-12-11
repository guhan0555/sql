#!/bin/bash
# Usage: ./run_all.sh   (needs sqlite3 installed)
rm -f placement.db
sqlite3 placement.db < sql/01_schema.sql
sqlite3 placement.db < sql/02_data.sql
for f in sql/0[3-7]_*.sql; do
  echo "=== $f ==="
  sqlite3 -header -column placement.db < "$f"
done
