# D5 – Helpdesk command-line front end

A Python command-line menu program for the `helpdesk` MySQL database from D3/D4.

| # | Feature | What it does |
|---|---------|--------------|
| 1 | List page | Shows every row of `ticket`, read live from MySQL |
| 2 | Search / filter | Type a title keyword and pick a status; runs `WHERE title LIKE %s AND (status filter)` |
| 3 | Report | Runs D4 **Q7**: `assignment JOIN technician` with `SUM(...) OVER (PARTITION BY ...)` running total |
| 4 | Insert form | Adds a row to `ticket` (FKs to `requester`, `issue_category`, `room`); shows the MySQL error on a violation |

All SQL is parameterized (`%s` placeholders via `mysql-connector-python`). No ORM is used.

## Requirements

- Python 3.9+
- MySQL Server 8.x running locally (or reachable over the network)

## 1. Install

From the repository root:

```bash
cd D5
python -m venv venv
# Windows (PowerShell):
venv\Scripts\Activate.ps1
# macOS / Linux:
source venv/bin/activate

pip install -r requirements.txt
```

## 2. Create and load the database

From the repository root (the schema script drops and recreates `helpdesk`):

```bash
mysql -u root -p < D3/schema.sql
mysql -u root -p < D3/data.sql
```

(Or open and run `D3/schema.sql` then `D3/data.sql` in MySQL Workbench.)

### No MySQL server set up yet? (Windows, passwordless root)

If MySQL Server 8.4 is installed but was never configured (no service, nothing on port 3306),
create a local data folder and start the server yourself. Root gets **no password**.

```powershell
$bin  = "C:\Program Files\MySQL\MySQL Server 8.4\bin"
$data = "$env:USERPROFILE\mysql-data"

# one-time: create the data directory
& "$bin\mysqld.exe" --initialize-insecure --datadir="$data" --console

# every time: start the server (keep this window open)
& "$bin\mysqld.exe" --datadir="$data" --console
```

In a second PowerShell window, from the repository root:

```powershell
$bin = "C:\Program Files\MySQL\MySQL Server 8.4\bin"
cmd /c "`"$bin\mysql.exe`" -u root < D3\schema.sql"
cmd /c "`"$bin\mysql.exe`" -u root < D3\data.sql"
```

To stop the server later: `& "$bin\mysqladmin.exe" -u root shutdown`.

## 3. Configure the connection

The app reads these environment variables. Only the password usually needs setting;
if `DB_PASSWORD` is not set, the app prompts for it. **If root has no password, just
press Enter at the prompt** (or set `DB_PASSWORD` to an empty string as shown below).

| Variable | Default |
|----------|---------|
| `DB_HOST` | `localhost` |
| `DB_PORT` | `3306` |
| `DB_USER` | `root` |
| `DB_PASSWORD` | *(prompted)* |
| `DB_NAME` | `helpdesk` |

Windows (PowerShell):

```powershell
$env:DB_USER = "root"
$env:DB_PASSWORD = "your_password"   # skip this line if root has no password; press Enter at the prompt
```

macOS / Linux:

```bash
export DB_USER=root
export DB_PASSWORD=your_password
```

## 4. Run

```bash
python app.py
```

Then pick an option from the menu:

```
===== Helpdesk =====
  1) List all tickets
  2) Search tickets by title / status
  3) Report: technician hours running total (Q7)
  4) Add a new ticket
  0) Quit
```

## Quick test of the insert error handling

Choose **4** and enter:

- a valid insert: ID `TK99`, requester `RQ01`, category `CAT01`, room `RM01` → `Inserted ticket TK99`
- an FK violation: same but requester `RQ999` → `MySQL error 1452 ... foreign key constraint fails`
- a duplicate: ID `TK99` again → `MySQL error 1062 ... Duplicate entry`
- a CHECK violation: priority `Urgent` → `MySQL error 3819 ... Check constraint 'ck_ticket_priority' is violated`
