# Microfinance & Loan Repayment Tracking DBMS (SQLite3 + VS Code)

This project implements a 3NF relational database for tracking microfinance branches, loan officers, borrowers, loan products, loan disbursements, and repayments using **pure `sqlite3`** inside **VS Code on Windows**.

## Project Files

- `schema.sql` — Complete SQLite3 DDL (`CREATE TABLE` statements with Primary Keys, Foreign Keys, `UNIQUE`, and `CHECK` constraints).
- `README.md` — Step-by-step SQLite3 installation on Windows, how to build and use `microfinance.db` directly with `sqlite3`, and all DML + SQL queries ready to copy-paste.

---

## 1. Install `sqlite3` on Windows (for VS Code)

### Option A: Fast Install via `winget` (Recommended)
1. Open **VS Code**.
2. Open the integrated terminal with ``Ctrl + ` `` (or **Terminal → New Terminal**).
3. Run:
   ```powershell
   winget install SQLite.SQLite
   ```
4. **Close and reopen VS Code** so Windows refreshes your `PATH`.
5. Verify it works in the VS Code terminal:
   ```powershell
   sqlite3 --version
   ```

### Option B: Manual Install (if `winget` is unavailable)
1. Go to [sqlite.org/download.html](https://www.sqlite.org/download.html).
2. Under **Precompiled Binaries for Windows**, download **`sqlite-tools-win-x64-*.zip`**.
3. Extract the zip contents (including `sqlite3.exe`) into `C:\sqlite`.
4. Press the **Windows Key**, search **Edit the system environment variables**, and click **Environment Variables**.
5. Under **User variables** (or **System variables**), select **Path → Edit → New**, add `C:\sqlite`, and click **OK** on all windows.
6. Restart VS Code and test:
   ```powershell
   sqlite3 --version
   ```

### Optional VS Code Extension (to visually browse `.db` files)
Press `Ctrl + Shift + X` in VS Code and install **SQLite Viewer** *(by Florian Klampfer)*. Once installed, you can click `microfinance.db` in the left Explorer panel to view tables and rows in a spreadsheet-like grid.

---

## 2. Create `microfinance.db` Directly Using `sqlite3`

Save `schema.sql` in your project folder, open that folder in VS Code, and open the terminal (``Ctrl + ` ``). Use **either** method below:

### Method 1: Using `.read` inside `sqlite3` (Works in PowerShell, CMD, and Git Bash)
1. Launch `sqlite3` and create/open `microfinance.db`:
   ```powershell
   sqlite3 microfinance.db
   ```
2. Inside the `sqlite>` prompt, execute `schema.sql`:
   ```sql
   .read schema.sql
   ```
3. Verify all 6 tables were created:
   ```sql
   .tables
   ```
   You should see:
   ```text
   Borrowers      Branches       Loan_Officers  Loan_Products  Loans          Repayments
   ```

### Method 2: One-Line Command from the Terminal
- **If your VS Code terminal is PowerShell (default on Windows):**
  ```powershell
  Get-Content schema.sql | sqlite3 microfinance.db
  ```
- **If your VS Code terminal is Command Prompt (`cmd`):**
  ```cmd
  sqlite3 microfinance.db < schema.sql
  ```

> **Tip:** `microfinance.db` will immediately appear in your VS Code Explorer sidebar once the tables are created.

---

## 3. How to Use `microfinance.db` with `sqlite3` in VS Code

1. Open the database in your VS Code terminal:
   ```powershell
   sqlite3 microfinance.db
   ```
2. Run these three commands at the start of each session so foreign keys are strictly checked and query results print in neat tables:
   ```sql
   PRAGMA foreign_keys = ON;
   .headers on
   .mode box
   ```
3. Handy `sqlite3` dot-commands:
   - `.tables` — Show all tables.
   - `.schema` — Show all `CREATE TABLE` definitions.
   - `.schema Loans` — Show the definition of a specific table.
   - `.read filename.sql` — Run any `.sql` file directly.
   - `.quit` — Exit the `sqlite>` prompt.

---

## 4. DML Commands (Copy-Paste into `sqlite>` Prompt)

Make sure foreign keys are enabled first:
```sql
PRAGMA foreign_keys = ON;
```

### Insert Sample Dataset

```sql
-- Insert Branches
INSERT INTO Branches VALUES
(1, 'Jaipur Rural Branch', 'Jaipur',  'Rajesh Sharma'),
(2, 'Pune Micro Hub',      'Pune',    'Sneha Kulkarni'),
(3, 'Lucknow East Branch', 'Lucknow', 'Amit Verma');

-- Insert Loan Officers
INSERT INTO Loan_Officers VALUES
(101, 1, 'Vikram Singh',   'vikram@microfin.org', '9876543210'),
(102, 2, 'Priya Deshmukh', 'priya@microfin.org',  '9876543211'),
(103, 3, 'Rohan Gupta',    'rohan@microfin.org',  '9876543212');

-- Insert Borrowers
INSERT INTO Borrowers VALUES
(201, 1, 'Sunita Devi',   '9123456701', 'KYC-RJ-1001', 'Tailoring',     18000.00, 740),
(202, 1, 'Ramesh Yadav',  '9123456702', 'KYC-RJ-1002', 'Dairy Farming', 24000.00, 680),
(203, 2, 'Meena Patil',   '9123456703', 'KYC-MH-2001', 'Grocery Shop',  30000.00, 790),
(204, 2, 'Suresh Pawar',  '9123456704', 'KYC-MH-2002', 'Auto Rickshaw', 22000.00, 610),
(205, 3, 'Kavita Mishra', '9123456705', 'KYC-UP-3001', 'Handicrafts',   15000.00, 720);

-- Insert Loan Products
INSERT INTO Loan_Products VALUES
(301, 'Micro Business Loan', 12.00, 50000.00, 12),
(302, 'Agri & Dairy Loan',   10.50, 75000.00, 18),
(303, 'Women Artisan Loan',   9.00, 30000.00, 12);

-- Insert Loans
INSERT INTO Loans VALUES
(401, 201, 303, 101, 20000.00, '2026-01-10', '2027-01-10', 'Active'),
(402, 202, 302, 101, 45000.00, '2025-11-15', '2027-05-15', 'Overdue'),
(403, 203, 301, 102, 50000.00, '2025-06-01', '2026-06-01', 'Closed'),
(404, 204, 301, 102, 30000.00, '2026-02-01', '2027-02-01', 'Overdue'),
(405, 205, 303, 103, 25000.00, '2026-03-05', '2027-03-05', 'Active'),
(406, 201, 301, 101, 15000.00, '2025-01-15', '2026-01-15', 'Closed');

-- Insert Repayments
INSERT INTO Repayments VALUES
(501, 401, '2026-02-10',  2000.00,   0.00, 'UPI'),
(502, 401, '2026-03-10',  2000.00,   0.00, 'UPI'),
(503, 402, '2025-12-20',  3000.00, 150.00, 'Cash'),
(504, 403, '2025-12-01', 28000.00,   0.00, 'Bank Transfer'),
(505, 403, '2026-05-28', 28000.00,   0.00, 'Bank Transfer'),
(506, 404, '2026-03-15',  2500.00, 200.00, 'Cash'),
(507, 405, '2026-04-05',  2500.00,   0.00, 'UPI'),
(508, 406, '2026-01-10', 16800.00,   0.00, 'UPI');
```

### Operational `UPDATE` and `DELETE` Examples
*(Run these **after** testing the SELECT queries below if you want your outputs to match the baseline dataset.)*

```sql
-- Upgrade borrower credit score after timely loan closure
UPDATE Borrowers
SET credit_score = 760
WHERE borrower_id = 201;

-- Mark an overdue loan as Active once arrears are settled
UPDATE Loans
SET loan_status = 'Active'
WHERE loan_id = 402;

-- Remove an erroneously entered duplicate repayment receipt
DELETE FROM Repayments
WHERE repayment_id = 599;
```

---

## 5. SQL Analytical Queries (Copy-Paste into `sqlite>` Prompt)

### Query 1: `WHERE` and `ORDER BY` — High-Credit-Score Borrowers
```sql
SELECT full_name, occupation, monthly_income, credit_score
FROM Borrowers
WHERE credit_score >= 700
ORDER BY monthly_income DESC;
```

### Query 2: Multi-Table `INNER JOIN` — Overdue Loan Report
```sql
SELECT l.loan_id,
       b.full_name AS borrower_name,
       p.product_name,
       l.principal_amount,
       o.officer_name
FROM Loans l
INNER JOIN Borrowers b     ON l.borrower_id = b.borrower_id
INNER JOIN Loan_Products p ON l.product_id  = p.product_id
INNER JOIN Loan_Officers o ON l.officer_id  = o.officer_id
WHERE l.loan_status = 'Overdue'
ORDER BY l.principal_amount DESC;
```

### Query 3: `GROUP BY` & Aggregates — Branch Disbursement Summary
```sql
SELECT br.branch_name,
       COUNT(l.loan_id)        AS total_loans,
       SUM(l.principal_amount) AS total_disbursed
FROM Branches br
INNER JOIN Borrowers b ON br.branch_id = b.branch_id
INNER JOIN Loans l     ON b.borrower_id = l.borrower_id
GROUP BY br.branch_id, br.branch_name
ORDER BY total_disbursed DESC, br.branch_name ASC;
```

### Query 4: `GROUP BY` and `HAVING` — High-Demand Loan Products
```sql
SELECT p.product_name,
       COUNT(l.loan_id)                  AS loans_issued,
       SUM(l.principal_amount)           AS total_principal,
       ROUND(AVG(l.principal_amount), 2) AS avg_loan_amount
FROM Loan_Products p
INNER JOIN Loans l ON p.product_id = l.product_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(l.loan_id) >= 2
ORDER BY total_principal DESC;
```

### Query 5: `LEFT JOIN` and `COALESCE` — Active & Overdue Repayment Tracker
```sql
SELECT l.loan_id,
       b.full_name                        AS borrower_name,
       l.principal_amount,
       COALESCE(SUM(r.amount_paid), 0.00) AS total_repaid,
       COALESCE(SUM(r.late_fee), 0.00)    AS total_late_fees,
       l.loan_status
FROM Loans l
INNER JOIN Borrowers b ON l.borrower_id = b.borrower_id
LEFT JOIN Repayments r ON l.loan_id     = r.loan_id
WHERE l.loan_status IN ('Active', 'Overdue')
GROUP BY l.loan_id, b.full_name, l.principal_amount, l.loan_status
ORDER BY l.loan_id ASC;
```

### Query 6: Scalar Subquery in `WHERE` — Above-Average Loan Disbursements
```sql
SELECT l.loan_id,
       b.full_name,
       l.principal_amount
FROM Loans l
INNER JOIN Borrowers b ON l.borrower_id = b.borrower_id
WHERE l.principal_amount > (
    SELECT AVG(principal_amount)
    FROM Loans
)
ORDER BY l.principal_amount DESC;
```

### Query 7: Subquery with `IN` — Borrowers Who Paid Late Fees
```sql
SELECT borrower_id, full_name, phone, credit_score
FROM Borrowers
WHERE borrower_id IN (
    SELECT DISTINCT l.borrower_id
    FROM Loans l
    INNER JOIN Repayments r ON l.loan_id = r.loan_id
    WHERE r.late_fee > 0
);
```

### Query 8: Database `VIEW` — Executive Payment Mode Summary
```sql
CREATE VIEW IF NOT EXISTS Payment_Mode_Summary AS
SELECT payment_mode,
       COUNT(repayment_id) AS transaction_count,
       SUM(amount_paid)    AS total_collected,
       SUM(late_fee)       AS total_penalties
FROM Repayments
GROUP BY payment_mode;

-- Query the View
SELECT * FROM Payment_Mode_Summary
ORDER BY total_collected DESC;
```
