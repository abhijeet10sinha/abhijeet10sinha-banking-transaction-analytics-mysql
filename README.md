# Banking Transaction Analytics & Fraud Detection using MySQL


## Project Overview

This project is a MySQL-based banking analytics project designed to analyze customer transactions, account activity, branch performance, loan risk, and suspicious financial patterns.

The project uses a synthetic dataset with 10,000 transaction records to simulate real-world banking operations.


## Objective

The objective of this project is to use SQL to analyze banking data and generate business insights related to customer behavior, transaction trends, fraud risk, loan risk, and branch performance.


## Dataset

The dataset is synthetic and created for SQL analytics practice.


### Dataset Size

- Customers: 1,000
- Branches: 25
- Accounts: 1,200
- Transactions: 10,000
- Loans: 400
- Fraud Flags: 250


## Tools Used

- MySQL
- MySQL Workbench
- Python
- CSV
- GitHub


## Database Tables

- customers
- branches
- accounts
- transactions
- loans
- fraud_flags


## SQL Concepts Used

- Joins
- Aggregations
- GROUP BY
- HAVING
- CASE WHEN
- Date Functions
- Window Functions
- Views
- Fraud Pattern Analysis


## Key Analysis Performed

- Total transaction amount
- Monthly transaction trends
- Top customers by transaction value
- Top branches by transaction value
- Payment mode analysis
- Transaction channel performance
- High-value transaction detection
- Late-night suspicious transactions
- Fraud risk analysis
- Loan risk analysis
- Customer segmentation analysis


## Business Value

This project helps banking teams:
- Understand customer transaction behavior
- Identify high-value customers
- Monitor suspicious transactions
- Evaluate loan risk
- Analyze branch performance
- Improve fraud detection strategy


## Project Files

- `generate_data.py` - Python script used to generate the synthetic banking dataset
- `schema.sql` - SQL file used to create the MySQL database, tables, primary keys, foreign keys, and indexes
- `analysis_queries.sql` - SQL file containing analytical queries for customer behavior, transactions, fraud risk, loan risk, and branch performance
- `insights.md` - Business insights and recommendations generated from the SQL analysis
- `data/` - Folder containing all CSV datasets
- `screenshots/` - Folder containing query result screenshots for documentation


## Database Import Order

To avoid foreign key errors, import the CSV files in this order:

1. `branches.csv`
2. `customers.csv`
3. `accounts.csv`
4. `transactions.csv`
5. `loans.csv`
6. `fraud_flags.csv`


## Database Schema

The database schema is created using `schema.sql`. It includes:

- Primary keys for all main tables
- Foreign key relationships between customers, accounts, branches, loans, transactions, and fraud flags
- Indexes for faster query performance
- Data validation using constraints