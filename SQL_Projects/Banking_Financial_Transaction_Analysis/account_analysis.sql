USE BankingAnalysisDB;
GO

-- Q1. How many bank accounts are available in each account type?
SELECT
    AccountType,
    COUNT(*) AS TotalAccounts
FROM Accounts
GROUP BY AccountType
ORDER BY TotalAccounts DESC;


-- Q2. What is the total balance maintained in each account type?
SELECT
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
ORDER BY TotalBalance DESC;


-- Q3. Which are the top 10 accounts with the highest balances?
SELECT TOP 10
    AccountID,
    CustomerID,
    AccountType,
    Balance
FROM Accounts
ORDER BY Balance DESC;


-- Q4. Which are the bottom 10 accounts with the lowest balances?
SELECT TOP 10
    AccountID,
    CustomerID,
    AccountType,
    Balance
FROM Accounts
ORDER BY Balance ASC;


-- Q5. Which accounts have zero balance?
SELECT
    AccountID,
    CustomerID,
    AccountType,
    Balance
FROM Accounts
WHERE Balance = 0;


-- Q6. Which accounts have balances below the bank's minimum balance threshold?
-- Assumed minimum balance threshold: 1000.
SELECT
    AccountID,
    CustomerID,
    AccountType,
    Balance
FROM Accounts
WHERE Balance < 1000
ORDER BY Balance ASC;


-- Q7. How many accounts does each customer maintain?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    COUNT(A.AccountID) AS TotalAccounts
FROM Customers C
LEFT JOIN Accounts A
    ON C.CustomerID = A.CustomerID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
ORDER BY TotalAccounts DESC;


-- Q8. Which bank branches have the highest number of accounts?
SELECT
    B.BranchID,
    B.BranchName,
    COUNT(A.AccountID) AS TotalAccounts
FROM Branches B
LEFT JOIN Accounts A
    ON B.BranchID = A.BranchID
GROUP BY
    B.BranchID,
    B.BranchName
ORDER BY TotalAccounts DESC;


-- Q9. What is the total account balance maintained by each branch?
SELECT
    B.BranchName,
    COUNT(A.AccountID) AS TotalAccounts,
    SUM(A.Balance) AS TotalBranchBalance
FROM Branches B
LEFT JOIN Accounts A
    ON B.BranchID = A.BranchID
GROUP BY B.BranchName
ORDER BY TotalBranchBalance DESC;


-- Q10. What is the average balance maintained in each account type?
SELECT
    AccountType,
    AVG(Balance) AS AverageBalance
FROM Accounts
GROUP BY AccountType
ORDER BY AverageBalance DESC;


-- Q11. Which accounts have the highest number of transactions?
SELECT TOP 10
    A.AccountID,
    A.CustomerID,
    COUNT(T.TransactionID) AS TotalTransactions
FROM Accounts A
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY
    A.AccountID,
    A.CustomerID
ORDER BY TotalTransactions DESC;


-- Q12. Which accounts have no transaction records?
SELECT
    A.AccountID,
    A.CustomerID,
    A.AccountType,
    A.Balance
FROM Accounts A
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
WHERE T.TransactionID IS NULL;


-- Q13. How can accounts be classified based on their balance?
SELECT
    AccountID,
    CustomerID,
    Balance,
    CASE
        WHEN Balance >= 100000 THEN 'High Balance'
        WHEN Balance >= 50000 THEN 'Medium Balance'
        WHEN Balance > 0 THEN 'Low Balance'
        ELSE 'Zero Balance'
    END AS BalanceCategory
FROM Accounts
ORDER BY Balance DESC;


-- Q14. What percentage of total bank accounts belong to each account type?
SELECT
    AccountType,
    COUNT(*) AS TotalAccounts,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS AccountPercentage
FROM Accounts
GROUP BY AccountType
ORDER BY AccountPercentage DESC;
