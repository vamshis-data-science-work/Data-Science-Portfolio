USE BankingAnalysisDB;
GO

-- Q1. Who are the top 10 high-value customers based on their total account balance?
SELECT TOP 10
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(A.Balance) AS TotalBalance
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
ORDER BY TotalBalance DESC;


-- Q2. Which customers have multiple bank accounts?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    COUNT(A.AccountID) AS TotalAccounts
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
HAVING COUNT(A.AccountID) > 1
ORDER BY TotalAccounts DESC;


-- Q3. Which customers have zero or low account balances?
-- Here, low balance means 1000 or below.
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    A.AccountID,
    A.Balance
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
WHERE A.Balance <= 1000
ORDER BY A.Balance ASC;


-- Q4. Who are the inactive customers?
-- Inactive means no transactions in the last 90 days
-- relative to the latest transaction date in the dataset.
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    MAX(T.TransactionDate) AS LastTransactionDate
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
HAVING
    MAX(T.TransactionDate) IS NULL
    OR MAX(T.TransactionDate) <
       DATEADD(DAY, -90, (SELECT MAX(TransactionDate) FROM Transactions))
ORDER BY LastTransactionDate;


-- Q5. Which customers have the highest transaction activity?
SELECT TOP 10
    C.CustomerID,
    C.FirstName,
    C.LastName,
    COUNT(T.TransactionID) AS TotalTransactions,
    SUM(T.Amount) AS TotalTransactionAmount
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
ORDER BY TotalTransactions DESC;


-- Q6. What is the transaction behavior of each customer?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    COUNT(T.TransactionID) AS TotalTransactions,
    SUM(CASE WHEN T.TransactionType = 'Deposit'
        THEN T.Amount ELSE 0 END) AS TotalDeposits,
    SUM(CASE WHEN T.TransactionType = 'Withdrawal'
        THEN T.Amount ELSE 0 END) AS TotalWithdrawals,
    SUM(CASE WHEN T.TransactionType = 'Transfer'
        THEN T.Amount ELSE 0 END) AS TotalTransfers
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
ORDER BY TotalTransactions DESC;


-- Q7. How can customers be segmented based on their total account balance?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(A.Balance) AS TotalBalance,
    CASE
        WHEN SUM(A.Balance) >= 100000 THEN 'High Value Customer'
        WHEN SUM(A.Balance) >= 50000 THEN 'Medium Value Customer'
        WHEN SUM(A.Balance) > 0 THEN 'Low Value Customer'
        ELSE 'Zero Balance Customer'
    END AS CustomerSegment
FROM Customers C
LEFT JOIN Accounts A
    ON C.CustomerID = A.CustomerID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
ORDER BY TotalBalance DESC;
