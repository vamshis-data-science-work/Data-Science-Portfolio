USE BankingAnalysisDB;
GO

-- Q1. Which customers have an account balance greater than the average account balance?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    A.Balance
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
WHERE A.Balance > (SELECT AVG(Balance) FROM Accounts);


-- Q2. Which customers have the highest account balance in each branch?
SELECT
    B.BranchName,
    C.CustomerID,
    C.FirstName,
    C.LastName,
    A.Balance
FROM Accounts A
JOIN Customers C
    ON A.CustomerID = C.CustomerID
JOIN Branches B
    ON A.BranchID = B.BranchID
WHERE A.Balance =
(
    SELECT MAX(A2.Balance)
    FROM Accounts A2
    WHERE A2.BranchID = A.BranchID
);


-- Q3. Which customers have more loans than the average number of loans per customer?
SELECT
    CustomerID,
    COUNT(*) AS TotalLoans
FROM Loans
GROUP BY CustomerID
HAVING COUNT(*) >
(
    SELECT AVG(LoanCount * 1.0)
    FROM
    (
        SELECT COUNT(*) AS LoanCount
        FROM Loans
        GROUP BY CustomerID
    ) X
);


-- Q4. Rank customers based on their total account balance.
SELECT
    CustomerID,
    TotalBalance,
    RANK() OVER (ORDER BY TotalBalance DESC) AS CustomerRank
FROM
(
    SELECT
        CustomerID,
        SUM(Balance) AS TotalBalance
    FROM Accounts
    GROUP BY CustomerID
) X;


-- Q5. Find the top 3 customers in each branch based on account balance.
SELECT *
FROM
(
    SELECT
        C.CustomerID,
        C.FirstName,
        C.LastName,
        A.BranchID,
        A.Balance,
        DENSE_RANK() OVER (
            PARTITION BY A.BranchID
            ORDER BY A.Balance DESC
        ) AS BranchRank
    FROM Customers C
    JOIN Accounts A
        ON C.CustomerID = A.CustomerID
) X
WHERE BranchRank <= 3;


-- Q6. Find customers whose transaction amounts are greater than their own average transaction amount.
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    T.TransactionID,
    T.Amount
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
JOIN Transactions T
    ON A.AccountID = T.AccountID
WHERE T.Amount >
(
    SELECT AVG(T2.Amount)
    FROM Accounts A2
    JOIN Transactions T2
        ON A2.AccountID = T2.AccountID
    WHERE A2.CustomerID = C.CustomerID
);


-- Q7. Find the second-highest account balance.
SELECT MAX(Balance) AS SecondHighestBalance
FROM Accounts
WHERE Balance <
(
    SELECT MAX(Balance)
    FROM Accounts
);


-- Q8. Find customers who have never performed a withdrawal.
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName
FROM Customers C
WHERE NOT EXISTS
(
    SELECT 1
    FROM Accounts A
    JOIN Transactions T
        ON A.AccountID = T.AccountID
    WHERE A.CustomerID = C.CustomerID
    AND T.TransactionType = 'Withdrawal'
);


-- Q9. Calculate the running total of loan repayments for each loan.
SELECT
    LoanID,
    PaymentDate,
    PaymentAmount,
    SUM(PaymentAmount) OVER (
        PARTITION BY LoanID
        ORDER BY PaymentDate, PaymentID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningRepayment
FROM LoanPayments;


-- Q10. Find customers whose total loan amount is greater than their total account balance.
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    ISNULL(A.TotalBalance, 0) AS TotalBalance,
    ISNULL(L.TotalLoanAmount, 0) AS TotalLoanAmount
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
    SELECT CustomerID, SUM(LoanAmount) AS TotalLoanAmount
    FROM Loans
    GROUP BY CustomerID
) L
    ON C.CustomerID = L.CustomerID
WHERE ISNULL(L.TotalLoanAmount, 0) >
      ISNULL(A.TotalBalance, 0);