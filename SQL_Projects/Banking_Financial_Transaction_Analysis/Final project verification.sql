USE BankingAnalysisDB;
GO

-- Q1. Verify the total number of records in every table.
SELECT 'Branches' AS TableName, COUNT(*) AS TotalRecords FROM Branches
UNION ALL
SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL
SELECT 'Accounts', COUNT(*) FROM Accounts
UNION ALL
SELECT 'Transactions', COUNT(*) FROM Transactions
UNION ALL
SELECT 'Loans', COUNT(*) FROM Loans
UNION ALL
SELECT 'LoanPayments', COUNT(*) FROM LoanPayments;


-- Q2. Verify whether all foreign key constraints are satisfied.
DBCC CHECKCONSTRAINTS
WITH ALL_CONSTRAINTS;


-- Q3. Display all views created in the database.
SELECT name AS ViewName
FROM sys.views;


-- Q4. Display all stored procedures created in the database.
SELECT name AS ProcedureName
FROM sys.procedures;


-- Q5. Display all user-defined functions.
SELECT name AS FunctionName
FROM sys.objects
WHERE type IN ('FN', 'IF', 'TF');


-- Q6. Display all primary key and foreign key constraints.
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
ORDER BY TABLE_NAME;


-- Q7. Display all tables in the database.
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
GO