--Total number of customers

SELECT COUNT(*) AS TotalCustomers
FROM Customers


--Total number of bank accounts

SELECT COUNT(*) AS TotalAccounts
FROM Accounts


--Total customers in each city

SELECT City,COUNT(*) AS TotalCustomers FROM Customers
GROUP BY City
ORDER BY TotalCustomers DESC


--Total accounts by account type

SELECT AccountType,COUNT(*) AS TotalAccounts
FROM Accounts
GROUP BY AccountType
ORDER BY TotalAccounts DESC


--Average account balance

SELECT AVG(Balance) AS AverageBalance
FROM Accounts


-- Highest and lowest account balances

SELECT MAX(Balance) AS HighestBalance,MIN(Balance) AS LowestBalance
FROM Accounts


--Branch-wise customer analysis

SELECT B.BranchName,COUNT(C.CustomerID) AS TotalCustomers
FROM Branches B
LEFT JOIN Customers C
ON B.BranchID = C.BranchID
GROUP BY B.BranchName
ORDER BY TotalCustomers DESC