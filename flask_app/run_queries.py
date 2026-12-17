"""Print the SQL query results in the terminal (Task 2c evidence)."""
import sqlite3

from app import DATABASE, init_db

QUERIES = [
    "SELECT name, type FROM sqlite_master WHERE type IN ('table','view') ORDER BY type, name",
    "SELECT * FROM patients ORDER BY patient_id",
    "SELECT * FROM appointments ORDER BY appointment_date",
    "SELECT * FROM patient_public_view ORDER BY patient_id",
]

init_db()
con = sqlite3.connect(DATABASE)
for sql in QUERIES:
    cur = con.execute(sql)
    cols = [c[0] for c in cur.description]
    rows = cur.fetchall()
    widths = [max(len(str(v)) for v in [c] + [r[i] for r in rows]) for i, c in enumerate(cols)]
    print("\nSQL> " + sql)
    print(" | ".join(c.ljust(w) for c, w in zip(cols, widths)))
    print("-+-".join("-" * w for w in widths))
    for r in rows:
        print(" | ".join(str(v).ljust(w) for v, w in zip(r, widths)))
    print("(%d rows)" % len(rows))
con.close()
