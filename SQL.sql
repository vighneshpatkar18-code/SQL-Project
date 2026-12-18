show databases;


create database banking_db;

Use banking_db;

Create Table Customers (
CustomerID INT Primary Key,
Firstname VARCHAR (50),
Lastname VARCHAR (50),
Email VARCHAR (100),
Phone VARCHAR (15),
Accountcreationdate date
);


CREATE TABLE Accounts (
Account_ID INT PRIMARY KEY,
Accounttype VARCHAR (50),
Balance DECIMAL (10,2)
);

CREATE TABLE Transactions (
Tansaction_ID INT PRIMARY KEY,
Transaction_date DATE,
Amount DECIMAL (10,2),
Transaction_Type VARCHAR (50)
);

CREATE TABLE Branches (
Branch_ID INT PRIMARY KEY,
Branch_name VARCHAR (50),
Branch_Address VARCHAR (50),
Branch_Phone VARCHAR (12)
);

CREATE TABLE Account_Branches (
Assignment_date date
);

CREATE TABLE Loans (
Loan_ID INT PRIMARY KEY,
Loan_amount DECIMAL (10,2),
Loan_Interest DECIMAL (10,2),
Start_date DATE,
End_date DATE
);

SHOW TABLES;

SELECT * FROM Accounts;

ALTER TABLE Customers 
ADD DateofBirth DATE;

ALTER table Customers
MODIFY Phone VARCHAR (50);

ALTER TABLE Accounts
ADD CONSTRAINT Che_minBalance
CHECK (Balance>=1000);


USE banking_db;

SHOW TABLES;

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CustomerID INT;


SELECT * FROM Accounts;

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY First_name VARCHAR (50) NOT NULL;

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

DESCRIBE Accounts;

SET SQL_SAFE_UPDATES=0
UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers;

