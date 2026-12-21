USE BankingAnalysisDB;
GO

-- Q1. Which transactions have unusually high amounts?
-- Assumed threshold: 50000.
SELECT
    TransactionID,
    AccountID,
    TransactionType,
    Amount,
    TransactionDate
FROM Transactions
WHERE Amount >= 50000
ORDER BY Amount DESC;


-- Q2. Which accounts have more than 5 transactions on the same day?
SELECT
    AccountID,
    CAST(TransactionDate AS DATE) AS TransactionDay,
    COUNT(*) AS TotalTransactions
FROM Transactions
GROUP BY AccountID, CAST(TransactionDate AS DATE)
HAVING COUNT(*) > 5;


-- Q3. Which accounts have multiple transactions with the same amount?
SELECT
    AccountID,
    Amount,
    COUNT(*) AS RepeatedTransactions
FROM Transactions
GROUP BY AccountID, Amount
HAVING COUNT(*) > 2;


-- Q4. Which transactions have failed status?
SELECT
    TransactionID,
    AccountID,
    Amount,
    TransactionDate,
    Status
FROM Transactions
WHERE Status = 'Failed';


-- Q5. Which accounts have unusually high total withdrawals?
SELECT
    AccountID,
    SUM(Amount) AS TotalWithdrawals
FROM Transactions
WHERE TransactionType = 'Withdrawal'
AND Status = 'Successful'
GROUP BY AccountID
HAVING SUM(Amount) >= 100000
ORDER BY TotalWithdrawals DESC;


-- Q6. Which accounts have both high deposits and high withdrawals?
SELECT
    AccountID,
    SUM(CASE
        WHEN TransactionType = 'Deposit' THEN Amount
        ELSE 0 END) AS TotalDeposits,
    SUM(CASE
        WHEN TransactionType = 'Withdrawal' THEN Amount
        ELSE 0 END) AS TotalWithdrawals
FROM Transactions
WHERE Status = 'Successful'
GROUP BY AccountID
HAVING SUM(CASE
    WHEN TransactionType = 'Deposit' THEN Amount
    ELSE 0 END) >= 50000
AND SUM(CASE
    WHEN TransactionType = 'Withdrawal' THEN Amount
    ELSE 0 END) >= 50000;


-- Q7. Which accounts have the highest failed transaction counts?
SELECT
    AccountID,
    COUNT(*) AS FailedTransactions,
    SUM(Amount) AS FailedTransactionAmount
FROM Transactions
WHERE Status = 'Failed'
GROUP BY AccountID
ORDER BY FailedTransactions DESC;


-- Q8. Which transactions are above the overall average transaction amount?
SELECT
    TransactionID,
    AccountID,
    Amount,
    TransactionType,
    TransactionDate
FROM Transactions
WHERE Amount > (SELECT AVG(Amount) FROM Transactions)
ORDER BY Amount DESC;


-- Q9. Which customers have accounts flagged for repeated high-value transactions?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    COUNT(T.TransactionID) AS HighValueTransactions
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
JOIN Transactions T
    ON A.AccountID = T.AccountID
WHERE T.Amount >= 50000
GROUP BY C.CustomerID, C.FirstName, C.LastName
HAVING COUNT(T.TransactionID) > 2;


-- Q10. Which accounts have unusual transaction volume compared with the overall account average?
SELECT
    AccountID,
    COUNT(*) AS TotalTransactions
FROM Transactions
GROUP BY AccountID
HAVING COUNT(*) >
(
    SELECT AVG(TransactionCount * 1.0)
    FROM
    (
        SELECT COUNT(*) AS TransactionCount
        FROM Transactions
        GROUP BY AccountID
    ) X
);