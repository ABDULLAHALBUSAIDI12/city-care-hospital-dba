"""City Care Hospital - Flask + SQLite application (Task 2c).

Run:   pip install flask
       python app.py
Open:  http://127.0.0.1:5000
"""
import os
import sqlite3

from flask import Flask, g, render_template

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
DATABASE = os.path.join(BASE_DIR, "hospital.db")

app = Flask(__name__)


def get_db():
    """Open one SQLite connection for each request."""
    if "db" not in g:
        g.db = sqlite3.connect(DATABASE)
        g.db.row_factory = sqlite3.Row          # rows behave like dictionaries
        g.db.execute("PRAGMA foreign_keys = ON")
    return g.db


@app.teardown_appcontext
def close_db(error=None):
    """Close the connection when the request ends."""
    db = g.pop("db", None)
    if db is not None:
        db.close()


def init_db():
    """Create the tables, insert the records and create the view."""
    con = sqlite3.connect(DATABASE)
    with open(os.path.join(BASE_DIR, "schema.sql"), encoding="utf-8") as f:
        con.executescript(f.read())
    con.commit()
    con.close()


def run_query(sql):
    """Run a SELECT statement and return the column names and the rows."""
    cur = get_db().execute(sql)
    columns = [c[0] for c in cur.description]
    return columns, cur.fetchall()


@app.route("/")
def home():
    return render_template("home.html")


@app.route("/patients")
def patients():
    sql = "SELECT * FROM patients ORDER BY patient_id"
    columns, rows = run_query(sql)
    return render_template("table.html", title="Patients table (full data, staff only)",
                           sql=sql, columns=columns, rows=rows)


@app.route("/appointments")
def appointments():
    sql = "SELECT * FROM appointments ORDER BY appointment_date"
    columns, rows = run_query(sql)
    return render_template("table.html", title="Appointments table",
                           sql=sql, columns=columns, rows=rows)


@app.route("/public")
def public_view():
    sql = "SELECT * FROM patient_public_view ORDER BY patient_id"
    columns, rows = run_query(sql)
    return render_template("table.html", title="patient_public_view (sensitive columns hidden)",
                           sql=sql, columns=columns, rows=rows)


if __name__ == "__main__":
    init_db()
    app.run(debug=True)
