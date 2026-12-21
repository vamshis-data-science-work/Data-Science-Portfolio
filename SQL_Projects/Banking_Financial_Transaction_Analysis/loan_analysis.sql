USE BankingAnalysisDB;
GO

-- Q1. How many total loans have been issued by the bank?
SELECT
    COUNT(*) AS TotalLoans
FROM Loans;


-- Q2. How many loans are available in each loan status?
SELECT
    Status,
    COUNT(*) AS TotalLoans
FROM Loans
GROUP BY Status
ORDER BY TotalLoans DESC;


-- Q3. What is the total loan amount issued by the bank?
SELECT
    SUM(LoanAmount) AS TotalLoanAmount
FROM Loans;


-- Q4. What is the average loan amount issued by the bank?
SELECT
    AVG(LoanAmount) AS AverageLoanAmount
FROM Loans;


-- Q5. Which are the top 10 highest-value loans?
SELECT TOP 10
    LoanID,
    CustomerID,
    LoanAmount,
    InterestRate,
    Status
FROM Loans
ORDER BY LoanAmount DESC;


-- Q6. Which customers have received multiple loans?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    COUNT(L.LoanID) AS TotalLoans
FROM Customers C
JOIN Loans L
    ON C.CustomerID = L.CustomerID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
HAVING COUNT(L.LoanID) > 1
ORDER BY TotalLoans DESC;


-- Q7. Which customers have the highest total loan amount?
SELECT TOP 10
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(L.LoanAmount) AS TotalLoanAmount
FROM Customers C
JOIN Loans L
    ON C.CustomerID = L.CustomerID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
ORDER BY TotalLoanAmount DESC;


-- Q8. What is the total loan amount for each loan status?
SELECT
    Status,
    SUM(LoanAmount) AS TotalLoanAmount
FROM Loans
GROUP BY Status
ORDER BY TotalLoanAmount DESC;


-- Q9. Which customers have pending loan applications?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    L.LoanID,
    L.LoanAmount,
    L.Status
FROM Customers C
JOIN Loans L
    ON C.CustomerID = L.CustomerID
WHERE L.Status = 'Pending';


-- Q10. Which customers have rejected loan applications?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    L.LoanID,
    L.LoanAmount,
    L.Status
FROM Customers C
JOIN Loans L
    ON C.CustomerID = L.CustomerID
WHERE L.Status = 'Rejected';


-- Q11. What is the average interest rate for each loan status?
SELECT
    Status,
    AVG(InterestRate) AS AverageInterestRate
FROM Loans
GROUP BY Status;


-- Q12. Which loans have interest rates higher than the overall average?
SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    InterestRate,
    Status
FROM Loans
WHERE InterestRate >
    (SELECT AVG(InterestRate) FROM Loans)
ORDER BY InterestRate DESC;


-- Q13. Which customers have both bank accounts and loans?
SELECT DISTINCT
    C.CustomerID,
    C.FirstName,
    C.LastName
FROM Customers C
JOIN Accounts A
    ON C.CustomerID = A.CustomerID
JOIN Loans L
    ON C.CustomerID = L.CustomerID;


-- Q14. Which customers have accounts but have never applied for a loan?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName
FROM Customers C
WHERE EXISTS
    (
        SELECT 1
        FROM Accounts A
        WHERE A.CustomerID = C.CustomerID
    )
AND NOT EXISTS
    (
        SELECT 1
        FROM Loans L
        WHERE L.CustomerID = C.CustomerID
    );


-- Q15. What percentage of loans belong to each loan status?
SELECT
    Status,
    COUNT(*) AS TotalLoans,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS LoanPercentage
FROM Loans
GROUP BY Status
ORDER BY LoanPercentage DESC;


-- Q16. Which customers have total loan amounts greater than the average loan amount per customer?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(L.LoanAmount) AS TotalLoanAmount
FROM Customers C
JOIN Loans L
    ON C.CustomerID = L.CustomerID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
HAVING SUM(L.LoanAmount) >
    (
        SELECT AVG(CustomerLoanTotal)
        FROM
        (
            SELECT SUM(LoanAmount) AS CustomerLoanTotal
            FROM Loans
            GROUP BY CustomerID
        ) AS CustomerLoanSummary
    )
ORDER BY TotalLoanAmount DESC;
