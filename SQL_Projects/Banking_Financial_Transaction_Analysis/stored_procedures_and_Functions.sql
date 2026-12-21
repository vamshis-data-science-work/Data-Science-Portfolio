USE BankingAnalysisDB;
GO

-- Q1. Create a stored procedure to display all customer details.
CREATE OR ALTER PROCEDURE sp_GetAllCustomers
AS
BEGIN
    SELECT *
    FROM Customers;
END;
GO

-- Execute Q1.
EXEC sp_GetAllCustomers;
GO


-- Q2. Create a stored procedure to search for a customer using CustomerID.
CREATE OR ALTER PROCEDURE sp_GetCustomerByID
    @CustomerID INT
AS
BEGIN
    SELECT *
    FROM Customers
    WHERE CustomerID = @CustomerID;
END;
GO

-- Execute Q2.
EXEC sp_GetCustomerByID @CustomerID = 1;
GO


-- Q3. Create a stored procedure to display transactions for an account.
CREATE OR ALTER PROCEDURE sp_GetAccountTransactions
    @AccountID INT
AS
BEGIN
    SELECT *
    FROM Transactions
    WHERE AccountID = @AccountID
    ORDER BY TransactionDate DESC;
END;
GO

-- Execute Q3.
EXEC sp_GetAccountTransactions @AccountID = 1;
GO


-- Q4. Create a stored procedure to display loans by status.
CREATE OR ALTER PROCEDURE sp_GetLoansByStatus
    @LoanStatus VARCHAR(30)
AS
BEGIN
    SELECT *
    FROM Loans
    WHERE Status = @LoanStatus;
END;
GO

-- Execute Q4.
EXEC sp_GetLoansByStatus @LoanStatus = 'Approved';
GO


-- Q5. Create a stored procedure to display transactions within a date range.
CREATE OR ALTER PROCEDURE sp_GetTransactionsByDate
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SELECT *
    FROM Transactions
    WHERE TransactionDate >= @StartDate
      AND TransactionDate < DATEADD(DAY, 1, @EndDate)
    ORDER BY TransactionDate;
END;
GO

-- Execute Q5.
EXEC sp_GetTransactionsByDate
    @StartDate = '2026-01-01',
    @EndDate = '2026-12-31';
GO