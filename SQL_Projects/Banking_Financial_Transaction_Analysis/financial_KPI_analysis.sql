USE BankingAnalysisDB;
GO

-- Q1. What is the total amount of successful deposits?
SELECT SUM(Amount) AS TotalDeposits
FROM Transactions
WHERE TransactionType = 'Deposit'
AND Status = 'Successful';


-- Q2. What is the total amount of successful withdrawals?
SELECT SUM(Amount) AS TotalWithdrawals
FROM Transactions
WHERE TransactionType = 'Withdrawal'
AND Status = 'Successful';


-- Q3. What is the total number of successful transactions?
SELECT COUNT(*) AS SuccessfulTransactions
FROM Transactions
WHERE Status = 'Successful';


-- Q4. What is the transaction success rate?
SELECT
    COUNT(CASE WHEN Status = 'Successful' THEN 1 END)
        * 100.0 / NULLIF(COUNT(*), 0) AS SuccessRate
FROM Transactions;


-- Q5. What is the transaction failure rate?
SELECT
    COUNT(CASE WHEN Status = 'Failed' THEN 1 END)
        * 100.0 / NULLIF(COUNT(*), 0) AS FailureRate
FROM Transactions;


-- Q6. What is the average transaction value?
SELECT AVG(Amount) AS AverageTransactionAmount
FROM Transactions;


-- Q7. What is the total balance maintained across all accounts?
SELECT SUM(Balance) AS TotalBankAccountBalance
FROM Accounts;


-- Q8. What is the total amount of approved loans?
SELECT SUM(LoanAmount) AS TotalApprovedLoanAmount
FROM Loans
WHERE Status = 'Approved';


-- Q9. What is the overall loan repayment percentage?
SELECT
    SUM(P.PaymentAmount) * 100.0 /
    NULLIF(SUM(L.LoanAmount), 0) AS RepaymentPercentage
FROM Loans L
LEFT JOIN LoanPayments P
    ON L.LoanID = P.LoanID
WHERE L.Status = 'Approved';


-- Q10. What is the overall financial summary of the bank?
SELECT
    (SELECT COUNT(*) FROM Customers) AS TotalCustomers,
    (SELECT COUNT(*) FROM Accounts) AS TotalAccounts,
    (SELECT SUM(Balance) FROM Accounts) AS TotalAccountBalance,
    (SELECT COUNT(*) FROM Transactions) AS TotalTransactions,
    (SELECT SUM(Amount) FROM Transactions
        WHERE Status = 'Successful') AS SuccessfulTransactionAmount,
    (SELECT SUM(LoanAmount) FROM Loans
        WHERE Status = 'Approved') AS TotalApprovedLoans;