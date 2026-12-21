
USE BankingAnalysisDB;
GO

INSERT INTO Branches
(BranchID, BranchName, City, State, IFSCCode)
VALUES
(1, 'Hyderabad Main Branch', 'Hyderabad', 'Telangana', 'BANK000001'),
(2, 'Secunderabad Branch', 'Secunderabad', 'Telangana', 'BANK000002'),
(3, 'Warangal Branch', 'Warangal', 'Telangana', 'BANK000003'),
(4, 'Vijayawada Branch', 'Vijayawada', 'Andhra Pradesh', 'BANK000004'),
(5, 'Bangalore Branch', 'Bangalore', 'Karnataka', 'BANK000005')
GO



INSERT INTO Customers
(CustomerID, FirstName, LastName, Gender, DateOfBirth,
 Phone, City, State, BranchID, CustomerSince)
VALUES
(101, 'Rahul', 'Sharma', 'Male', '1998-05-12',
 '9876543210', 'Hyderabad', 'Telangana', 1, '2021-06-15'),

(102, 'Priya', 'Reddy', 'Female', '2000-08-20',
 '9876543211', 'Secunderabad', 'Telangana', 2, '2022-01-10'),

(103, 'Arjun', 'Kumar', 'Male', '1995-11-03',
 '9876543212', 'Warangal', 'Telangana', 3, '2020-03-18'),

(104, 'Sneha', 'Patel', 'Female', '1999-02-14',
 '9876543213', 'Vijayawada', 'Andhra Pradesh', 4, '2023-07-22'),

(105, 'Kiran', 'Rao', 'Male', '1997-09-25',
 '9876543214', 'Bangalore', 'Karnataka', 5, '2021-11-05')
GO



INSERT INTO Accounts
(AccountID, CustomerID, AccountNumber, AccountType,
 OpeningDate, Balance, AccountStatus)
VALUES
(201, 101, 'ACC10001', 'Savings', '2021-06-15', 75000, 'Active'),
(202, 102, 'ACC10002', 'Current', '2022-01-10', 120000, 'Active'),
(203, 103, 'ACC10003', 'Savings', '2020-03-18', 45000, 'Active'),
(204, 104, 'ACC10004', 'Salary', '2023-07-22', 65000, 'Active'),
(205, 105, 'ACC10005', 'Savings', '2021-11-05', 90000, 'Active')
GO



INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, TransactionType,
 Amount, TransactionMode, TransactionStatus, Description)
VALUES
(301, 201, '2026-01-05 10:30:00', 'Credit', 25000, 'UPI', 'Success', 'Salary credit'),
(302, 201, '2026-01-06 12:15:00', 'Debit', 1500, 'UPI', 'Success', 'Shopping'),
(303, 202, '2026-01-07 09:45:00', 'Credit', 50000, 'NEFT', 'Success', 'Business payment'),
(304, 203, '2026-01-08 15:20:00', 'Debit', 5000, 'ATM', 'Success', 'Cash withdrawal'),
(305, 204, '2026-01-09 11:00:00', 'Credit', 30000, 'IMPS', 'Success', 'Salary credit'),
(306, 205, '2026-01-10 16:30:00', 'Debit', 2000, 'UPI', 'Failed', 'Payment failed')
GO



INSERT INTO Loans
(LoanID, CustomerID, LoanType, LoanAmount, InterestRate,
 LoanStartDate, LoanEndDate, LoanStatus)
VALUES
(401, 101, 'Home Loan', 2500000, 8.5, '2024-01-01', '2044-01-01', 'Active'),
(402, 102, 'Personal Loan', 300000, 11.5, '2025-02-01', '2028-02-01', 'Active'),
(403, 103, 'Education Loan', 500000, 9.0, '2023-06-01', '2030-06-01', 'Active'),
(404, 104, 'Vehicle Loan', 700000, 10.0, '2025-01-01', '2030-01-01', 'Active'),
(405, 105, 'Personal Loan', 200000, 12.0, '2022-01-01', '2025-01-01', 'Closed')
GO



INSERT INTO LoanPayments
(PaymentID, LoanID, DueDate, PaymentDate,
 DueAmount, PaidAmount, PaymentStatus)
VALUES
(501, 401, '2026-01-05', '2026-01-05', 15000, 15000, 'Paid'),
(502, 401, '2026-02-05', '2026-02-05', 15000, 15000, 'Paid'),
(503, 402, '2026-01-10', '2026-01-12', 10000, 10000, 'Late'),
(504, 403, '2026-01-15', NULL, 12000, 0, 'Pending'),
(505, 404, '2026-01-20', '2026-01-20', 14000, 14000, 'Paid'),
(506, 405, '2025-01-05', '2025-01-05', 8000, 8000, 'Paid');
GO


