SELECT @@VERSION AS SQLServerVersion

SELECT DB_NAME() AS CurrentDatabase


CREATE DATABASE BankingAnalysisDB
GO

USE BankingAnalysisDB
GO


SELECT name FROM sys.databases
WHERE name = 'BankingAnalysisDB'