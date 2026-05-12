-- =====================================================
-- Banking Transaction Analytics & Fraud Detection
-- Database Schema File
-- Database: MySQL
-- =====================================================

-- 1. Create and use database
DROP DATABASE IF EXISTS banking_analytics;
CREATE DATABASE banking_analytics;
USE banking_analytics;

-- =====================================================
-- 2. Branches Table
-- Stores branch-level information
-- =====================================================
CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    manager_name VARCHAR(100) NOT NULL,
    opened_date DATE NOT NULL
);

-- =====================================================
-- 3. Customers Table
-- Stores customer demographic and segment details
-- =====================================================
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(10) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL,
    customer_segment VARCHAR(30) NOT NULL,

    CONSTRAINT chk_customer_age CHECK (age >= 18)
);

-- =====================================================
-- 4. Accounts Table
-- Stores account details linked to customers and branches
-- =====================================================
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    account_type VARCHAR(30) NOT NULL,
    balance DECIMAL(15,2) NOT NULL,
    account_status VARCHAR(20) NOT NULL,
    opened_date DATE NOT NULL,

    CONSTRAINT fk_accounts_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),

    CONSTRAINT fk_accounts_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id),

    CONSTRAINT chk_account_balance CHECK (balance >= 0)
);

-- =====================================================
-- 5. Transactions Table
-- Stores transaction-level banking activity
-- =====================================================
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    transaction_date DATE NOT NULL,
    transaction_time TIME NOT NULL,
    payment_mode VARCHAR(30) NOT NULL,
    transaction_channel VARCHAR(30) NOT NULL,
    location VARCHAR(50) NOT NULL,
    merchant_category VARCHAR(50) NOT NULL,

    CONSTRAINT fk_transactions_account
        FOREIGN KEY (account_id) REFERENCES accounts(account_id),

    CONSTRAINT chk_transaction_amount CHECK (amount > 0)
);

-- =====================================================
-- 6. Loans Table
-- Stores customer loan information
-- =====================================================
CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    loan_type VARCHAR(50) NOT NULL,
    loan_amount DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(5,2) NOT NULL,
    loan_status VARCHAR(20) NOT NULL,
    issue_date DATE NOT NULL,
    tenure_months INT NOT NULL,

    CONSTRAINT fk_loans_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),

    CONSTRAINT fk_loans_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id),

    CONSTRAINT chk_loan_amount CHECK (loan_amount > 0),
    CONSTRAINT chk_interest_rate CHECK (interest_rate > 0),
    CONSTRAINT chk_tenure_months CHECK (tenure_months > 0)
);

-- =====================================================
-- 7. Fraud Flags Table
-- Stores suspicious/fraud transaction flags
-- =====================================================
CREATE TABLE fraud_flags (
    flag_id INT PRIMARY KEY,
    transaction_id INT NOT NULL,
    flag_reason VARCHAR(100) NOT NULL,
    risk_level VARCHAR(20) NOT NULL,
    flagged_date DATE NOT NULL,

    CONSTRAINT fk_fraud_transaction
        FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
);

-- =====================================================
-- 8. Helpful Indexes for Faster Analysis
-- =====================================================
CREATE INDEX idx_accounts_customer_id ON accounts(customer_id);
CREATE INDEX idx_accounts_branch_id ON accounts(branch_id);
CREATE INDEX idx_transactions_account_id ON transactions(account_id);
CREATE INDEX idx_transactions_date ON transactions(transaction_date);
CREATE INDEX idx_transactions_payment_mode ON transactions(payment_mode);
CREATE INDEX idx_transactions_channel ON transactions(transaction_channel);
CREATE INDEX idx_loans_customer_id ON loans(customer_id);
CREATE INDEX idx_loans_branch_id ON loans(branch_id);
CREATE INDEX idx_fraud_transaction_id ON fraud_flags(transaction_id);
CREATE INDEX idx_fraud_risk_level ON fraud_flags(risk_level);

-- =====================================================
-- 9. Import Order Reminder
-- Import CSV files in this order to avoid foreign key errors:
-- 1. branches.csv
-- 2. customers.csv
-- 3. accounts.csv
-- 4. transactions.csv
-- 5. loans.csv
-- 6. fraud_flags.csv
-- =====================================================

-- =====================================================
-- End of schema.sql
-- =====================================================
