"""
D5 - Lightweight front end for the helpdesk database.

A command-line menu program with four features:
  1. List page      - every row of the ticket table, read live from MySQL
  2. Search/filter  - tickets whose title matches a keyword (WHERE title LIKE ?)
                      optionally filtered by a status the user picks
  3. Report         - D4 Q7: running total of hours per technician
                      (JOIN + window function SUM() OVER)
  4. Insert form    - add a ticket (FKs to requester, issue_category, room);
                      database errors are shown instead of crashing

All SQL goes through parameterized queries (%s placeholders); user input is
never concatenated into SQL text.
"""

import getpass
import os
import sys
from datetime import datetime

import mysql.connector
from mysql.connector import Error


# --------------------------------------------------------------------------
# Connection
# --------------------------------------------------------------------------

def get_connection():
    """Open a connection using environment variables (see README.md)."""
    password = os.environ.get("DB_PASSWORD")
    if password is None:
        password = getpass.getpass("MySQL password: ")
    return mysql.connector.connect(
        host=os.environ.get("DB_HOST", "localhost"),
        port=int(os.environ.get("DB_PORT", "3306")),
        user=os.environ.get("DB_USER", "root"),
        password=password,
        database=os.environ.get("DB_NAME", "helpdesk"),
    )


# --------------------------------------------------------------------------
# Small helpers (our own thin wrapper, no ORM)
# --------------------------------------------------------------------------

def run_query(conn, sql, params=()):
    """Run a parameterized SELECT and return (column_names, rows)."""
    cur = conn.cursor()
    try:
        cur.execute(sql, params)
        rows = cur.fetchall()
        cols = [d[0] for d in cur.description]
        return cols, rows
    finally:
        cur.close()


def print_table(cols, rows, max_width=40):
    """Print rows as a plain text table."""
    if not rows:
        print("(no rows)")
        return

    def fmt(v):
        s = "NULL" if v is None else str(v)
        return s if len(s) <= max_width else s[: max_width - 3] + "..."

    data = [[fmt(v) for v in row] for row in rows]
    widths = [max(len(c), *(len(r[i]) for r in data)) for i, c in enumerate(cols)]
    line = "+-" + "-+-".join("-" * w for w in widths) + "-+"
    print(line)
    print("| " + " | ".join(c.ljust(w) for c, w in zip(cols, widths)) + " |")
    print(line)
    for r in data:
        print("| " + " | ".join(v.ljust(w) for v, w in zip(r, widths)) + " |")
    print(line)
    print(f"{len(rows)} row(s)")


def prompt(label, default=None):
    """Read one line of input; return default if the user just presses Enter."""
    suffix = f" [{default}]" if default is not None else ""
    value = input(f"{label}{suffix}: ").strip()
    return value if value else default


# --------------------------------------------------------------------------
# Feature 1: List page
# --------------------------------------------------------------------------

LIST_SQL = """
SELECT   ticket_id, title, priority, status, created_at,
         requester_id, category_id, room_id
FROM     ticket
ORDER BY ticket_id
"""


def list_tickets(conn):
    print("\n=== All tickets ===")
    cols, rows = run_query(conn, LIST_SQL)
    print_table(cols, rows)


# --------------------------------------------------------------------------
# Feature 2: Search / filter
# --------------------------------------------------------------------------

STATUSES = ["Open", "In Progress", "Resolved", "Closed"]

SEARCH_SQL = """
SELECT   ticket_id, title, priority, status, created_at, room_id
FROM     ticket
WHERE    title LIKE %s
  AND    (%s IS NULL OR status = %s)
ORDER BY created_at
"""


def search_tickets(conn):
    print("\n=== Search tickets ===")
    keyword = prompt("Title contains (blank = any)", "")

    print("Filter by status:")
    print("  0) Any")
    for i, s in enumerate(STATUSES, start=1):
        print(f"  {i}) {s}")
    choice = prompt("Choose", "0")
    status = None
    if choice.isdigit() and 1 <= int(choice) <= len(STATUSES):
        status = STATUSES[int(choice) - 1]

    pattern = f"%{keyword}%"          # wildcard goes in the parameter, not the SQL
    cols, rows = run_query(conn, SEARCH_SQL, (pattern, status, status))
    print_table(cols, rows)


# --------------------------------------------------------------------------
# Feature 3: Report (D4 Q7 - JOIN + window function)
# --------------------------------------------------------------------------

REPORT_SQL = """
SELECT   asg.technician_id, te.name, asg.ticket_id,
         asg.date_assigned, asg.hours_spent,
         SUM(asg.hours_spent) OVER (PARTITION BY asg.technician_id
                                    ORDER BY asg.date_assigned) AS running_total
FROM     assignment asg
JOIN     technician te ON te.technician_id = asg.technician_id
ORDER BY asg.technician_id, asg.date_assigned
"""


def report(conn):
    print("\n=== Report: running total of hours per technician (Q7) ===")
    cols, rows = run_query(conn, REPORT_SQL)
    print_table(cols, rows)


# --------------------------------------------------------------------------
# Feature 4: Insert form (ticket has FKs to requester, issue_category, room)
# --------------------------------------------------------------------------

INSERT_SQL = """
INSERT INTO ticket (ticket_id, title, description, created_at, priority,
                    status, requester_id, category_id, room_id)
VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
"""


def insert_ticket(conn):
    print("\n=== Add a ticket ===")
    print("(Try a requester/category/room ID that does not exist to see the FK error.)")
    values = (
        prompt("Ticket ID (e.g. TK99)"),
        prompt("Title"),
        prompt("Description"),
        datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        prompt("Priority (Low/Medium/High/Critical)", "Medium"),
        prompt("Status (Open/In Progress/Resolved/Closed)", "Open"),
        prompt("Requester ID (e.g. RQ01)"),
        prompt("Category ID (e.g. CAT01)"),
        prompt("Room ID (e.g. RM01)"),
    )

    cur = conn.cursor()
    try:
        cur.execute(INSERT_SQL, values)
        conn.commit()
        print(f"Inserted ticket {values[0]} ({cur.rowcount} row).")
    except Error as e:
        conn.rollback()
        print("\nThe database rejected the insert:")
        print(f"  MySQL error {e.errno} ({e.sqlstate}): {e.msg}")
    finally:
        cur.close()


# --------------------------------------------------------------------------
# Menu
# --------------------------------------------------------------------------

MENU = [
    ("List all tickets", list_tickets),
    ("Search tickets by title / status", search_tickets),
    ("Report: technician hours running total (Q7)", report),
    ("Add a new ticket", insert_ticket),
]


def main():
    try:
        conn = get_connection()
    except Error as e:
        print(f"Could not connect to MySQL: {e}")
        sys.exit(1)

    try:
        while True:
            print("\n===== Helpdesk =====")
            for i, (label, _) in enumerate(MENU, start=1):
                print(f"  {i}) {label}")
            print("  0) Quit")
            choice = input("Select an option: ").strip()

            if choice == "0":
                break
            if choice.isdigit() and 1 <= int(choice) <= len(MENU):
                try:
                    MENU[int(choice) - 1][1](conn)
                except Error as e:
                    print(f"Database error {e.errno}: {e.msg}")
            else:
                print("Invalid option.")
    except (KeyboardInterrupt, EOFError):
        print()
    finally:
        conn.close()
        print("Goodbye.")


if __name__ == "__main__":
    main()
