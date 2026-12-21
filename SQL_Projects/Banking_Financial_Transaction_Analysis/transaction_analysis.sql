USE BankingAnalysisDB
GO

-- Which transaction type is most frequently used?

SELECT TransactionType,COUNT(*) AS TotalTransactions
FROM Transactions
GROUP BY TransactionType
ORDER BY TotalTransactions DESC


-- Which transaction type contributes the highest transaction value?

SELECT TransactionType,SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY TransactionType
ORDER BY TotalAmount DESC


-- How many transactions were successful, pending or failed?

SELECT COUNT(*) AS TotalTransactions,SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY Status


-- What are the bank's ten largest transactions?

SELECT TOP 10 TransactionID,AccountID,TransactionType,Amount,TransactionDate,Status
FROM Transactions
ORDER BY Amount DESC


-- On which days was transaction activity highest?

SELECT CAST(TransactionDate AS DATE) AS TransactionDay,COUNT(*) AS TotalTransactions,SUM(Amount) AS DailyTransactionAmount
FROM Transactions
GROUP BY CAST(TransactionDate AS DATE)
ORDER BY TotalTransactions DESC


-- How does transaction activity change month by month?

SELECT YEAR(TransactionDate) AS TransactionYear,MONTH(TransactionDate) AS TransactionMonth,COUNT(*) AS TotalTransactions,SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY YEAR(TransactionDate),MONTH(TransactionDate)
ORDER BY TransactionYear,TransactionMonth


-- Q7. Who are the bank's most active customers by transaction value?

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
C.CustomerID,C.FirstName,C.LastName
ORDER BY TotalTransactionAmount DESC
