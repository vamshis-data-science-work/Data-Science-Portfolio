/*INDEXING*/

USE BankingAnalysisDB;
GO

-- Q1. Create an index to improve customer account searches.
IF NOT EXISTS
(
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Accounts_CustomerID'
    AND object_id = OBJECT_ID('Accounts')
)
CREATE NONCLUSTERED INDEX IX_Accounts_CustomerID
ON Accounts(CustomerID);
GO


-- Q2. Create an index to improve account transaction searches.
IF NOT EXISTS
(
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Transactions_AccountID'
    AND object_id = OBJECT_ID('Transactions')
)
CREATE NONCLUSTERED INDEX IX_Transactions_AccountID
ON Transactions(AccountID);
GO


-- Q3. Create an index to improve transaction date filtering.
IF NOT EXISTS
(
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Transactions_TransactionDate'
    AND object_id = OBJECT_ID('Transactions')
)
CREATE NONCLUSTERED INDEX IX_Transactions_TransactionDate
ON Transactions(TransactionDate);
GO


-- Q4. Create an index to improve customer loan searches.
IF NOT EXISTS
(
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Loans_CustomerID'
    AND object_id = OBJECT_ID('Loans')
)
CREATE NONCLUSTERED INDEX IX_Loans_CustomerID
ON Loans(CustomerID);
GO


-- Q5. Create an index to improve loan repayment searches.
IF NOT EXISTS
(
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_LoanPayments_LoanID'
    AND object_id = OBJECT_ID('LoanPayments')
)
CREATE NONCLUSTERED INDEX IX_LoanPayments_LoanID
ON LoanPayments(LoanID);
GO


-- Q6. Display all indexes available in the database.
SELECT
    OBJECT_NAME(object_id) AS TableName,
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE object_id > 0
ORDER BY TableName;
GO



/*Query performance testing*/

-- Q7. Measure transaction query execution performance.
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT
    AccountID,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalAmount
FROM Transactions
WHERE TransactionDate >= '2026-01-01'
GROUP BY AccountID;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO



