USE BankingAnalysisDB;
GO

-- Q1. How can customers be classified based on their account balances?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    ISNULL(SUM(A.Balance), 0) AS TotalBalance,
    CASE
        WHEN ISNULL(SUM(A.Balance), 0) >= 100000 THEN 'Premium'
        WHEN ISNULL(SUM(A.Balance), 0) >= 50000 THEN 'Gold'
        WHEN ISNULL(SUM(A.Balance), 0) > 0 THEN 'Silver'
        ELSE 'Basic'
    END AS CustomerCategory
FROM Customers C
LEFT JOIN Accounts A
    ON C.CustomerID = A.CustomerID
GROUP BY C.CustomerID, C.FirstName, C.LastName;


-- Q2. How can customers be classified based on transaction frequency?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    COUNT(T.TransactionID) AS TotalTransactions,
    CASE
        WHEN COUNT(T.TransactionID) >= 20 THEN 'Highly Active'
        WHEN COUNT(T.TransactionID) >= 10 THEN 'Active'
        WHEN COUNT(T.TransactionID) > 0 THEN 'Less Active'
        ELSE 'No Transactions'
    END AS ActivityCategory
FROM Customers C
LEFT JOIN Accounts A
    ON C.CustomerID = A.CustomerID
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY C.CustomerID, C.FirstName, C.LastName;


-- Q3. Who are the customers with both high balances and high transaction activity?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(A.Balance) AS TotalBalance,
    COUNT(T.TransactionID) AS TotalTransactions
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY C.CustomerID, C.FirstName, C.LastName
HAVING SUM(A.Balance) >= 50000
AND COUNT(T.TransactionID) >= 10;


-- Q4. Which customers have high balances but very low transaction activity?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(A.Balance) AS TotalBalance,
    COUNT(T.TransactionID) AS TotalTransactions
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY C.CustomerID, C.FirstName, C.LastName
HAVING SUM(A.Balance) >= 50000
AND COUNT(T.TransactionID) <= 2;


-- Q5. Which customers have loans but no successful transactions?
SELECT DISTINCT
    C.CustomerID,
    C.FirstName,
    C.LastName
FROM Customers C
JOIN Loans L
    ON C.CustomerID = L.CustomerID
WHERE NOT EXISTS
(
    SELECT 1
    FROM Accounts A
    JOIN Transactions T
        ON A.AccountID = T.AccountID
    WHERE A.CustomerID = C.CustomerID
    AND T.Status = 'Successful'
);


-- Q6. What is the overall customer segmentation based on account balance and loan status?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    ISNULL(A.TotalBalance, 0) AS TotalBalance,
    CASE
        WHEN L.CustomerID IS NOT NULL THEN 'Loan Customer'
        ELSE 'Non-Loan Customer'
    END AS LoanCategory,
    CASE
        WHEN ISNULL(A.TotalBalance, 0) >= 100000 THEN 'High Value'
        WHEN ISNULL(A.TotalBalance, 0) >= 50000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS BalanceCategory
FROM Customers C
LEFT JOIN
(
    SELECT CustomerID, SUM(Balance) AS TotalBalance
    FROM Accounts
    GROUP BY CustomerID
) A
    ON C.CustomerID = A.CustomerID
LEFT JOIN
(
    SELECT DISTINCT CustomerID
    FROM Loans
) L
    ON C.CustomerID = L.CustomerID;