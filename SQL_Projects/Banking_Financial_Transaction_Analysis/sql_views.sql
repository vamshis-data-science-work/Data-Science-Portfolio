USE BankingAnalysisDB;
GO

-- Q1. Create a view containing customer and account information.
CREATE OR ALTER VIEW vw_Customer_Accounts
AS
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    A.AccountID,
    A.AccountType,
    A.Balance
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID;
GO


-- Q2. Create a view containing customer transaction information.
CREATE OR ALTER VIEW vw_Customer_Transactions
AS
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    A.AccountID,
    T.TransactionID,
    T.TransactionType,
    T.Amount,
    T.TransactionDate,
    T.Status
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
JOIN Transactions T
    ON A.AccountID = T.AccountID;
GO


-- Q3. Create a view containing loan and customer information.
CREATE OR ALTER VIEW vw_Customer_Loans
AS
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    L.LoanID,
    L.LoanAmount,
    L.InterestRate,
    L.Status
FROM Customers C
JOIN Loans L
    ON C.CustomerID = L.CustomerID;
GO


-- Q4. Create a view containing loan repayment and outstanding information.
CREATE OR ALTER VIEW vw_Loan_Repayment_Summary
AS
SELECT
    L.LoanID,
    L.CustomerID,
    L.LoanAmount,
    ISNULL(SUM(P.PaymentAmount), 0) AS TotalPaid,
    L.LoanAmount - ISNULL(SUM(P.PaymentAmount), 0)
        AS OutstandingAmount
FROM Loans L
LEFT JOIN LoanPayments P
    ON L.LoanID = P.LoanID
GROUP BY L.LoanID, L.CustomerID, L.LoanAmount;
GO


-- Q5. Display all customer account details using the view.
SELECT * FROM vw_Customer_Accounts;


-- Q6. Display successful transactions using the view.
SELECT *
FROM vw_Customer_Transactions
WHERE Status = 'Successful';


-- Q7. Display customers with outstanding loan amounts.
SELECT *
FROM vw_Loan_Repayment_Summary
WHERE OutstandingAmount > 0;


-- Q8. Display customers with approved loans.
SELECT *
FROM vw_Customer_Loans
WHERE Status = 'Approved';