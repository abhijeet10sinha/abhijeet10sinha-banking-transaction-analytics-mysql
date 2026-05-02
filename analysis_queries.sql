-- 1. Total transaction amount
SELECT 
    SUM(amount) AS total_transaction_amount
FROM transactions;


-- 2. Total debit and credit amount
SELECT 
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY transaction_type;


-- 3. Monthly transaction trend
SELECT 
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;


-- 4. Top 10 customers by transaction value
SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    SUM(t.amount) AS total_transaction_value
FROM customers c
JOIN accounts a 
    ON c.customer_id = a.customer_id
JOIN transactions t 
    ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_transaction_value DESC
LIMIT 10;


-- 5. Top 10 branches by transaction value
SELECT 
    b.branch_id,
    b.branch_name,
    b.city,
    SUM(t.amount) AS total_transaction_value
FROM branches b
JOIN accounts a 
    ON b.branch_id = a.branch_id
JOIN transactions t 
    ON a.account_id = t.account_id
GROUP BY b.branch_id, b.branch_name, b.city
ORDER BY total_transaction_value DESC
LIMIT 10;


-- 6. Most used payment mode
SELECT 
    payment_mode,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY payment_mode
ORDER BY total_transactions DESC;


-- 7. Transaction channel performance
SELECT 
    transaction_channel,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY transaction_channel
ORDER BY total_amount DESC;


-- 8. High-value transactions
SELECT 
    transaction_id,
    account_id,
    transaction_type,
    amount,
    transaction_date,
    transaction_time,
    payment_mode,
    transaction_channel,
    location
FROM transactions
WHERE amount > 100000
ORDER BY amount DESC;


-- 9. Late-night transactions
SELECT 
    transaction_id,
    account_id,
    amount,
    transaction_date,
    transaction_time,
    payment_mode,
    transaction_channel,
    location
FROM transactions
WHERE transaction_time >= '22:00:00'
   OR transaction_time <= '04:00:00'
ORDER BY transaction_time;


-- 10. Fraud transactions with customer details
SELECT 
    f.flag_id,
    c.customer_name,
    c.city,
    t.transaction_id,
    t.amount,
    t.transaction_date,
    t.transaction_time,
    t.payment_mode,
    t.transaction_channel,
    f.flag_reason,
    f.risk_level
FROM fraud_flags f
JOIN transactions t 
    ON f.transaction_id = t.transaction_id
JOIN accounts a 
    ON t.account_id = a.account_id
JOIN customers c 
    ON a.customer_id = c.customer_id
ORDER BY t.amount DESC;


-- 11. Fraud count by risk level
SELECT 
    risk_level,
    COUNT(*) AS total_flags
FROM fraud_flags
GROUP BY risk_level
ORDER BY total_flags DESC;


-- 12. Loan amount by loan type
SELECT 
    loan_type,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    AVG(interest_rate) AS avg_interest_rate
FROM loans
GROUP BY loan_type
ORDER BY total_loan_amount DESC;


-- 13. Loan risk category
SELECT 
    c.customer_name,
    l.loan_type,
    l.loan_amount,
    l.interest_rate,
    l.loan_status,
    CASE
        WHEN l.loan_amount >= 3000000 THEN 'High Risk'
        WHEN l.loan_amount >= 1000000 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS loan_risk_category
FROM loans l
JOIN customers c 
    ON l.customer_id = c.customer_id
ORDER BY l.loan_amount DESC;


-- 14. Customers with multiple accounts
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(a.account_id) AS total_accounts
FROM customers c
JOIN accounts a 
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(a.account_id) > 1
ORDER BY total_accounts DESC;


-- 15. Rank customers by debit amount
SELECT 
    c.customer_id,
    c.customer_name,
    SUM(t.amount) AS total_debit_amount,
    RANK() OVER (ORDER BY SUM(t.amount) DESC) AS customer_rank
FROM customers c
JOIN accounts a 
    ON c.customer_id = a.customer_id
JOIN transactions t 
    ON a.account_id = t.account_id
WHERE t.transaction_type = 'Debit'
GROUP BY c.customer_id, c.customer_name
LIMIT 10;


-- 16. Average transaction amount by customer segment
SELECT 
    c.customer_segment,
    COUNT(t.transaction_id) AS total_transactions,
    AVG(t.amount) AS avg_transaction_amount
FROM customers c
JOIN accounts a 
    ON c.customer_id = a.customer_id
JOIN transactions t 
    ON a.account_id = t.account_id
GROUP BY c.customer_segment
ORDER BY avg_transaction_amount DESC;


-- 17. City-wise transaction amount
SELECT 
    c.city,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_amount
FROM customers c
JOIN accounts a 
    ON c.customer_id = a.customer_id
JOIN transactions t 
    ON a.account_id = t.account_id
GROUP BY c.city
ORDER BY total_amount DESC;


-- 18. Account status summary
SELECT 
    account_status,
    COUNT(*) AS total_accounts,
    SUM(balance) AS total_balance
FROM accounts
GROUP BY account_status;


-- 19. Customers with defaulted loans
SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    l.loan_type,
    l.loan_amount,
    l.loan_status
FROM customers c
JOIN loans l 
    ON c.customer_id = l.customer_id
WHERE l.loan_status = 'Defaulted';


-- 20. Create a view for customer transaction summary
CREATE OR REPLACE VIEW customer_transaction_summary AS
SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    c.customer_segment,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_transaction_value,
    AVG(t.amount) AS avg_transaction_value
FROM customers c
JOIN accounts a 
    ON c.customer_id = a.customer_id
JOIN transactions t 
    ON a.account_id = t.account_id
GROUP BY 
    c.customer_id,
    c.customer_name,
    c.city,
    c.customer_segment;
    
SELECT *
FROM customer_transaction_summary
ORDER BY total_transaction_value DESC
LIMIT 10;    