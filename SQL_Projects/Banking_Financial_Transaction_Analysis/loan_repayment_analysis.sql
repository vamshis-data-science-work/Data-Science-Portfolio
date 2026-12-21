USE BankingAnalysisDB;
GO

-- Q1. How many loan repayment records are available?
SELECT COUNT(*) AS TotalPayments
FROM LoanPayments;


-- Q2. What is the total repayment amount received by the bank?
SELECT SUM(PaymentAmount) AS TotalRepaymentAmount
FROM LoanPayments;


-- Q3. How much repayment has been received for each loan?
SELECT
    L.LoanID,
    L.LoanAmount,
    ISNULL(SUM(P.PaymentAmount), 0) AS TotalPaid
FROM Loans L
LEFT JOIN LoanPayments P
    ON L.LoanID = P.LoanID
GROUP BY L.LoanID, L.LoanAmount
ORDER BY TotalPaid DESC;


-- Q4. What is the outstanding amount for each loan?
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
GROUP BY L.LoanID, L.CustomerID, L.LoanAmount
ORDER BY OutstandingAmount DESC;


-- Q5. Which loans are completely paid?
SELECT
    L.LoanID,
    L.CustomerID,
    L.LoanAmount,
    SUM(P.PaymentAmount) AS TotalPaid
FROM Loans L
JOIN LoanPayments P
    ON L.LoanID = P.LoanID
GROUP BY L.LoanID, L.CustomerID, L.LoanAmount
HAVING SUM(P.PaymentAmount) >= L.LoanAmount;


-- Q6. Which loans have partial repayments?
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
GROUP BY L.LoanID, L.CustomerID, L.LoanAmount
HAVING ISNULL(SUM(P.PaymentAmount), 0) > 0
AND SUM(P.PaymentAmount) < L.LoanAmount;


-- Q7. Which customers have the highest repayment amounts?
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(P.PaymentAmount) AS TotalRepayment
FROM Customers C
JOIN Loans L
    ON C.CustomerID = L.CustomerID
JOIN LoanPayments P
    ON L.LoanID = P.LoanID
GROUP BY C.CustomerID, C.FirstName, C.LastName
ORDER BY TotalRepayment DESC;


-- Q8. What is the monthly loan repayment trend?
SELECT
    YEAR(PaymentDate) AS PaymentYear,
    MONTH(PaymentDate) AS PaymentMonth,
    COUNT(*) AS TotalPayments,
    SUM(PaymentAmount) AS TotalRepaid
FROM LoanPayments
GROUP BY YEAR(PaymentDate), MONTH(PaymentDate)
ORDER BY PaymentYear, PaymentMonth;


-- Q9. How many repayments were successful, pending or failed?
SELECT
    PaymentStatus,
    COUNT(*) AS TotalPayments,
    SUM(PaymentAmount) AS TotalAmount
FROM LoanPayments
GROUP BY PaymentStatus;


-- Q10. Which loans have no repayment records?
SELECT
    L.LoanID,
    L.CustomerID,
    L.LoanAmount
FROM Loans L
LEFT JOIN LoanPayments P
    ON L.LoanID = P.LoanID
WHERE P.LoanID IS NULL;