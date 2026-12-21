USE BankingAnalysisDB;
GO

-- Q1. What is the yearly transaction volume?
SELECT
    YEAR(TransactionDate) AS TransactionYear,
    COUNT(*) AS TotalTransactions
FROM Transactions
GROUP BY YEAR(TransactionDate)
ORDER BY TransactionYear;


-- Q2. What is the quarterly transaction amount?
SELECT
    YEAR(TransactionDate) AS TransactionYear,
    DATEPART(QUARTER, TransactionDate) AS TransactionQuarter,
    SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY
    YEAR(TransactionDate),
    DATEPART(QUARTER, TransactionDate)
ORDER BY TransactionYear, TransactionQuarter;


-- Q3. Which weekday has the highest transaction volume?
SELECT
    DATENAME(WEEKDAY, TransactionDate) AS WeekDayName,
    COUNT(*) AS TotalTransactions
FROM Transactions
GROUP BY DATENAME(WEEKDAY, TransactionDate),
         DATEPART(WEEKDAY, TransactionDate)
ORDER BY TotalTransactions DESC;


-- Q4. What is the monthly average transaction amount?
SELECT
    YEAR(TransactionDate) AS TransactionYear,
    MONTH(TransactionDate) AS TransactionMonth,
    AVG(Amount) AS AverageTransactionAmount
FROM Transactions
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
ORDER BY TransactionYear, TransactionMonth;


-- Q5. Which month has the highest transaction amount?
SELECT TOP 1
    YEAR(TransactionDate) AS TransactionYear,
    MONTH(TransactionDate) AS TransactionMonth,
    SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
ORDER BY TotalAmount DESC;


-- Q6. How many transactions occur in each hour?
SELECT
    DATEPART(HOUR, TransactionDate) AS TransactionHour,
    COUNT(*) AS TotalTransactions
FROM Transactions
GROUP BY DATEPART(HOUR, TransactionDate)
ORDER BY TransactionHour;


-- Q7. What is the cumulative transaction amount over time?
SELECT
    TransactionDate,
    TransactionID,
    Amount,
    SUM(Amount) OVER (
        ORDER BY TransactionDate, TransactionID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS CumulativeAmount
FROM Transactions;


-- Q8. How does this month's transaction amount compare with the previous month?
WITH MonthlyTransactions AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(TransactionDate),
            MONTH(TransactionDate), 1
        ) AS TransactionMonth,
        SUM(Amount) AS TotalAmount
    FROM Transactions
    GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
)
SELECT
    TransactionMonth,
    TotalAmount,
    LAG(TotalAmount) OVER (
        ORDER BY TransactionMonth
    ) AS PreviousMonthAmount
FROM MonthlyTransactions
ORDER BY TransactionMonth;


-- Q9. Which months have the highest number of failed transactions?
SELECT
    YEAR(TransactionDate) AS TransactionYear,
    MONTH(TransactionDate) AS TransactionMonth,
    COUNT(*) AS FailedTransactions
FROM Transactions
WHERE Status = 'Failed'
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
ORDER BY FailedTransactions DESC;


-- Q10. What is the month-wise successful deposit and withdrawal trend?
SELECT
    YEAR(TransactionDate) AS TransactionYear,
    MONTH(TransactionDate) AS TransactionMonth,
    SUM(CASE
        WHEN TransactionType = 'Deposit'
        AND Status = 'Successful' THEN Amount
        ELSE 0 END) AS TotalDeposits,
    SUM(CASE
        WHEN TransactionType = 'Withdrawal'
        AND Status = 'Successful' THEN Amount
        ELSE 0 END) AS TotalWithdrawals
FROM Transactions
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
ORDER BY TransactionYear, TransactionMonth;