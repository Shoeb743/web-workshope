--print hello world
select 'Hello World'

select 'चूंकि मानव'
select @@VERSION AS SQLServerversion,DB_NAME() AS Currentdb,
SYSTEM_USER AS loginname
--create db
CREATE DATABASE TodoAppDB;
GO

USE TodoAppDB;
GO

CREATE TABLE dbo.Users (
    UserID INT IDENTITY(1,1)
        CONSTRAINT PK_Users PRIMARY KEY,

    FullName NVARCHAR(100) NOT NULL,

    Email NVARCHAR(150) NOT NULL,

    CreateAT DATETIME2
        CONSTRAINT DF_Users_CreatedAT DEFAULT GETDATE(),

    CONSTRAINT UQ_Users_Email UNIQUE (Email)
);
GO