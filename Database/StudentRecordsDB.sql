/* Run this script in SQL Server Management Studio or Visual Studio SQL Server Object Explorer.
   It creates the database and tables. It does not insert a default account or plaintext password. */
IF DB_ID(N'StudentRecordsDB') IS NULL
    CREATE DATABASE StudentRecordsDB;
GO

USE StudentRecordsDB;
GO

IF OBJECT_ID(N'dbo.Users', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        UserId INT IDENTITY(1,1) PRIMARY KEY,
        Username NVARCHAR(50) NOT NULL UNIQUE,
        Salt VARBINARY(16) NOT NULL,
        Hash VARBINARY(32) NOT NULL,
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT SYSUTCDATETIME()
    );
END;
GO

IF OBJECT_ID(N'dbo.Students', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Students (
        StudentId NVARCHAR(20) NOT NULL PRIMARY KEY,
        FullName NVARCHAR(150) NOT NULL,
        Course NVARCHAR(100) NOT NULL,
        YearLevel INT NOT NULL CHECK (YearLevel BETWEEN 1 AND 6),
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Students_CreatedAt DEFAULT SYSUTCDATETIME(),
        UpdatedAt DATETIME2 NULL
    );
END;
GO
