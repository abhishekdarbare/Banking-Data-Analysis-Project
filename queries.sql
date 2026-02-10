
---------------------------- ANALYSIS ----------------------------------

SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transactions;
SELECT * FROM loans;

-- Total Credit vs Total Debit in Bank
SELECT transaction_type, SUM(amount) AS total_amount
FROM transactions
GROUP BY transaction_type;

-- Branch-wise Total Balance
SELECT branch, SUM(balance) AS total_balance
FROM accounts
GROUP BY branch;

-- Customers who have taken Loans
SELECT c.customer_id, c.name, l.loan_type, l.loan_amount
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id;

-- Customers who have both Account and Loan
SELECT DISTINCT c.customer_id, c.name
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN loans l ON c.customer_id = l.customer_id;

-- Most Active Account (highest number of transactions)
SELECT account_id, COUNT(*) AS total_transactions
FROM transactions
GROUP BY account_id
ORDER BY total_transactions DESC
LIMIT 1;

-- Highest Balance Customer
SELECT c.name, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
ORDER BY a.balance DESC
LIMIT 1;

-- Total Amount Transacted by Each Account
SELECT account_id, SUM(amount) AS total_transacted
FROM transactions
GROUP BY account_id;

-- Credit and Debit Amount per Account
SELECT account_id,
SUM(CASE WHEN transaction_type = 'Credit' THEN amount ELSE 0 END) AS total_credit,
SUM(CASE WHEN transaction_type = 'Debit' THEN amount ELSE 0 END) AS total_debit
FROM transactions
GROUP BY account_id;

-- Loan Distribution by Type
SELECT loan_type, COUNT(*) AS total_loans, SUM(loan_amount) AS total_amount
FROM loans
GROUP BY loan_type;

-- Customers with Balance more than 1 Lakh
SELECT c.name, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
WHERE a.balance > 100000;

------------------------------ ADVANCED ANALYSIS ---------------------------------------

-- Customers whose balance is above the average balance
SELECT c.customer_id, c.name, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
WHERE a.balance > (
    SELECT AVG(balance) FROM accounts
);

-- Account with highest total credited amount
SELECT account_id, SUM(amount) AS total_credit
FROM transactions
WHERE transaction_type = 'Credit'
GROUP BY account_id
ORDER BY total_credit DESC
LIMIT 1;

-- Customers who never took any loan
SELECT c.customer_id, c.name
FROM customers c
LEFT JOIN loans l ON c.customer_id = l.customer_id
WHERE l.loan_id IS NULL;

-- Rank accounts by balance (Window Function)
SELECT account_id, balance,
RANK() OVER (ORDER BY balance DESC) AS balance_rank
FROM accounts;

-- Running total of transactions for each account
SELECT account_id, transaction_date, amount,
SUM(amount) OVER (PARTITION BY account_id ORDER BY transaction_date) AS running_total
FROM transactions;

-- Top 2 highest balance accounts
SELECT *
FROM (
    SELECT account_id, balance,
    DENSE_RANK() OVER (ORDER BY balance DESC) AS rnk
    FROM accounts
) AS ranked
WHERE rnk <= 2;

-- Find duplicate transactions (if any)
SELECT account_id, transaction_date, amount, COUNT(*) AS cnt
FROM transactions
GROUP BY account_id, transaction_date, amount
HAVING COUNT(*) > 1;

-- Customers with more than one account
SELECT customer_id, COUNT(*) AS total_accounts
FROM accounts
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Highest loan amount for each loan type
SELECT loan_type, MAX(loan_amount) AS highest_loan
FROM loans
GROUP BY loan_type;

-- Accounts with no transactions
SELECT a.account_id
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL;