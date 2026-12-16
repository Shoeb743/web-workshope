--select SYSTEM_USER AS loginuser
----print hello world
--select 'Hello World'
--select N'चूंकि मानव'
--select @@VERSION AS SQLServerversion,
--DB_NAME() AS Currentdb,
--SYSTEM_USER AS loginname
CREATE DATABASE TodoAppDB;
use TodoAppDB;
CREATE TABLE dbo.Users(
    UserID int IDENTITY(1,1)CONSTRAINT PK_Users PRIMARY KEY,
    FullName nvarchar(100) NOT NULL,
    Email nvarchar(150) NOT NULL,
    CreatedAT datetime2 
    CONSTRAINT DF_Users_CreatedAT DEFAULT GETDATE(),
    CONSTRAINT UQ_Users_Email UNIQUE (Email)

);
Create Table dbo.Categories(
CategoryID int IDENTITY (1,1) CONSTRAINT PK_Categories PRIMARY KEY,
CategoryName nvarchar(50) NOT NULL,
);
CREATE TABLE dbo.Tasks(
    TaskID INT IDENTITY(1, 1) CONSTRAINT PK_Tasks PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    Description NVARCHAR(500) NULL,
    UserID INT NOT NULL,
    CategoryID INT NOT NULL,
    Status NVARCHAR(20) CONSTRAINT DF_Tasks_Status DEFAULT N'Pending',
    DueDate DATE NULL,
    CreatedAt DATETIME2
        CONSTRAINT DF_TasksCreatedAt DEFAULT GETDATE(),
    CONSTRAINT FK_Tasks_Users
        FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CONSTRAINT FK_Tasks_Categories
        FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    CONSTRAINT CK_Tasks_Status
        CHECK (Status IN (N'Pending', N'IN PROGRESS', N'COMPLETED'))
);
INSERT INTO Users(FullName,Email)
Values(N'Shoeb',N'123@gmail.com'),
(N'Saif',N'456@gmail.com')

INSERT INTO Categories(CategoryID,CategoryName)
Values
(100,N'Personal'),
(101,N'Work'),
(102,N'Learning'),
(103,N'Shopping')
INSERT INTO Tasks(Title,Description,UserId,CategoryID)
VALUES (N'read a book',N'get a book from library',1,1),
(N'pay bill',N'electricity bill',2,1),
(N'vechicle Service',N'book appoinmemnt',1,1),
(N'send email',N'apply for a leave',1,1),
(N'farwell',N'colleague farewell',1,1),
(N'team lunch',N'celebration team lunch',1,1),
(N'learn html',N'want to learn html5',1,1),
(N'learn css',N'want to learn bootstrap',1,1),
(N'learn js',N'want to learn javascript',1,1),
(N'learn python',N'want to learn python',1,1),
(N'headphones',N'want to get one earphones',1,1),
(N'learn DSA',N'want to learn data strucuture ',1,1)

select * from Users