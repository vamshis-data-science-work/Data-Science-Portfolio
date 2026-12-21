USE BankingAnalysisDB;
GO

-- Q1. How many branches are available in the bank?
SELECT COUNT(*) AS TotalBranches
FROM Branches;


-- Q2. How many customers belong to each branch?
SELECT
    B.BranchID,
    B.BranchName,
    COUNT(C.CustomerID) AS TotalCustomers
FROM Branches B
LEFT JOIN Customers C
    ON B.BranchID = C.BranchID
GROUP BY B.BranchID, B.BranchName
ORDER BY TotalCustomers DESC;


-- Q3. How many accounts are maintained by each branch?
SELECT
    B.BranchName,
    COUNT(A.AccountID) AS TotalAccounts
FROM Branches B
LEFT JOIN Accounts A
    ON B.BranchID = A.BranchID
GROUP BY B.BranchName
ORDER BY TotalAccounts DESC;


-- Q4. What is the total account balance of each branch?
SELECT
    B.BranchName,
    SUM(A.Balance) AS TotalBranchBalance
FROM Branches B
LEFT JOIN Accounts A
    ON B.BranchID = A.BranchID
GROUP BY B.BranchName
ORDER BY TotalBranchBalance DESC;


-- Q5. Which branches have the highest transaction volume?
SELECT
    B.BranchName,
    COUNT(T.TransactionID) AS TotalTransactions
FROM Branches B
LEFT JOIN Accounts A
    ON B.BranchID = A.BranchID
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY B.BranchName
ORDER BY TotalTransactions DESC;


-- Q6. What is the total transaction amount for each branch?
SELECT
    B.BranchName,
    SUM(T.Amount) AS TotalTransactionAmount
FROM Branches B
LEFT JOIN Accounts A
    ON B.BranchID = A.BranchID
LEFT JOIN Transactions T
    ON A.AccountID = T.AccountID
GROUP BY B.BranchName
ORDER BY TotalTransactionAmount DESC;


-- Q7. What is the total loan amount associated with each branch?
SELECT
    B.BranchName,
    SUM(L.LoanAmount) AS TotalLoanAmount
FROM Branches B
LEFT JOIN Customers C
    ON B.BranchID = C.BranchID
LEFT JOIN Loans L
    ON C.CustomerID = L.CustomerID
GROUP BY B.BranchName
ORDER BY TotalLoanAmount DESC;


-- Q8. Which branches have the highest average account balance?
SELECT
    B.BranchName,
    AVG(A.Balance) AS AverageBalance
FROM Branches B
JOIN Accounts A
    ON B.BranchID = A.BranchID
GROUP BY B.BranchName
ORDER BY AverageBalance DESC;


-- Q9. What percentage of total customer accounts does each branch have?
SELECT
    B.BranchName,
    COUNT(A.AccountID) AS TotalAccounts,
    CAST(
        COUNT(A.AccountID) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM Accounts), 0)
        AS DECIMAL(10,2)
    ) AS AccountPercentage
FROM Branches B
LEFT JOIN Accounts A
    ON B.BranchID = A.BranchID
GROUP BY B.BranchName
ORDER BY AccountPercentage DESC;


-- Q10. Which branches have the highest number of approved loans?
SELECT
    B.BranchName,
    COUNT(L.LoanID) AS ApprovedLoans
FROM Branches B
LEFT JOIN Customers C
    ON B.BranchID = C.BranchID
LEFT JOIN Loans L
    ON C.CustomerID = L.CustomerID
    AND L.Status = 'Approved'
GROUP BY B.BranchName
ORDER BY ApprovedLoans DESC;