
USE BankingAnalysisDB
GO

-- 1. Branches
CREATE TABLE Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    State VARCHAR(50),
    IFSCCode VARCHAR(20) UNIQUE
)

-- 2. Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Phone VARCHAR(15),
    City VARCHAR(50),
    State VARCHAR(50),
    BranchID INT,
    CustomerSince DATE,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
)

-- 3. Accounts
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    AccountNumber VARCHAR(20) UNIQUE NOT NULL,
    AccountType VARCHAR(30),
    OpeningDate DATE,
    Balance DECIMAL(18,2),
    AccountStatus VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
)

-- 4. Transactions
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionDate DATETIME2,
    TransactionType VARCHAR(20),
    Amount DECIMAL(18,2),
    TransactionMode VARCHAR(30),
    TransactionStatus VARCHAR(20),
    Description VARCHAR(200),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
)

-- 5. Loans
CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    LoanType VARCHAR(50),
    LoanAmount DECIMAL(18,2),
    InterestRate DECIMAL(5,2),
    LoanStartDate DATE,
    LoanEndDate DATE,
    LoanStatus VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 6. Loan Payments
CREATE TABLE LoanPayments (
    PaymentID INT PRIMARY KEY,
    LoanID INT NOT NULL,
    DueDate DATE,
    PaymentDate DATE NULL,
    DueAmount DECIMAL(18,2),
    PaidAmount DECIMAL(18,2),
    PaymentStatus VARCHAR(20),
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
)
GO


USE BankingAnalysisDB
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'