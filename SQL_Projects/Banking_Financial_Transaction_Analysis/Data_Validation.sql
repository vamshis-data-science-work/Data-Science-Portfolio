USE BankingAnalysisDB;
GO

SELECT 'Branches' AS TableName, COUNT(*) AS TotalRecords
FROM Branches

UNION ALL

SELECT 'Customers', COUNT(*)
FROM Customers

UNION ALL

SELECT 'Accounts', COUNT(*)
FROM Accounts

UNION ALL

SELECT 'Transactions', COUNT(*)
FROM Transactions

UNION ALL

SELECT 'Loans', COUNT(*)
FROM Loans

UNION ALL

SELECT 'LoanPayments', COUNT(*)
FROM LoanPayments;