-- Microfinance & Loan Repayment Tracking DBMS (SQLite3 DDL)
-- Enable Foreign Key enforcement
PRAGMA foreign_keys = ON;

-- Drop existing objects in reverse dependency order for clean re-runs
DROP VIEW IF EXISTS Payment_Mode_Summary;
DROP TABLE IF EXISTS Repayments;
DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Loan_Products;
DROP TABLE IF EXISTS Borrowers;
DROP TABLE IF EXISTS Loan_Officers;
DROP TABLE IF EXISTS Branches;

-- 1. Branches Table
CREATE TABLE Branches (
    branch_id    INT PRIMARY KEY,
    branch_name  VARCHAR(100) NOT NULL,
    city         VARCHAR(60)  NOT NULL,
    manager_name VARCHAR(100) NOT NULL
);

-- 2. Loan Officers Table
CREATE TABLE Loan_Officers (
    officer_id   INT PRIMARY KEY,
    branch_id    INT          NOT NULL,
    officer_name VARCHAR(100) NOT NULL,
    email        VARCHAR(120) NOT NULL UNIQUE,
    phone        VARCHAR(15)  NOT NULL,
    CONSTRAINT fk_officer_branch
        FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

-- 3. Borrowers Table
CREATE TABLE Borrowers (
    borrower_id    INT PRIMARY KEY,
    branch_id      INT           NOT NULL,
    full_name      VARCHAR(100)  NOT NULL,
    phone          VARCHAR(15)   NOT NULL,
    kyc_number     VARCHAR(30)   NOT NULL UNIQUE,
    occupation     VARCHAR(80)   NOT NULL,
    monthly_income DECIMAL(10,2) NOT NULL CHECK (monthly_income >= 0),
    credit_score   INT           NOT NULL CHECK (credit_score BETWEEN 300 AND 900),
    CONSTRAINT fk_borrower_branch
        FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

-- 4. Loan Products Table
CREATE TABLE Loan_Products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(100)  NOT NULL UNIQUE,
    interest_rate DECIMAL(5,2)  NOT NULL CHECK (interest_rate > 0),
    max_amount    DECIMAL(12,2) NOT NULL CHECK (max_amount > 0),
    tenure_months INT           NOT NULL CHECK (tenure_months > 0)
);

-- 5. Loans Table
CREATE TABLE Loans (
    loan_id           INT PRIMARY KEY,
    borrower_id       INT           NOT NULL,
    product_id        INT           NOT NULL,
    officer_id        INT           NOT NULL,
    principal_amount  DECIMAL(12,2) NOT NULL CHECK (principal_amount > 0),
    disbursement_date DATE          NOT NULL,
    maturity_date     DATE          NOT NULL,
    loan_status       VARCHAR(20)   NOT NULL DEFAULT 'Active'
                      CHECK (loan_status IN ('Active', 'Overdue', 'Closed')),
    CONSTRAINT fk_loan_borrower FOREIGN KEY (borrower_id) REFERENCES Borrowers(borrower_id),
    CONSTRAINT fk_loan_product  FOREIGN KEY (product_id)  REFERENCES Loan_Products(product_id),
    CONSTRAINT fk_loan_officer  FOREIGN KEY (officer_id)  REFERENCES Loan_Officers(officer_id),
    CONSTRAINT chk_loan_dates   CHECK (maturity_date > disbursement_date)
);

-- 6. Repayments Table
CREATE TABLE Repayments (
    repayment_id INT PRIMARY KEY,
    loan_id      INT           NOT NULL,
    payment_date DATE          NOT NULL,
    amount_paid  DECIMAL(10,2) NOT NULL CHECK (amount_paid > 0),
    late_fee     DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (late_fee >= 0),
    payment_mode VARCHAR(30)   NOT NULL
                 CHECK (payment_mode IN ('Cash', 'UPI', 'Bank Transfer')),
    CONSTRAINT fk_repayment_loan
        FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);
