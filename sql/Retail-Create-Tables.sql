USE master
GO

-- Create the RetailDB if it does not exist
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'RetailDB')
BEGIN
	CREATE DATABASE RetailDB;
END;
GO

USE RetailDB
GO

-- Drop tables if they exist before creating them
DROP TABLE IF EXISTS Order_Countries, Orders, Products, Customers, STG_Retail;
GO

-- Create tables based on star schema
CREATE TABLE Customers (
	Customer_ID INT NOT NULL PRIMARY KEY 
	);

CREATE TABLE Products (
	Product_ID INT NOT NULL IDENTITY(1, 1) PRIMARY KEY,
	Product_Name NVARCHAR(200) NOT NULL,
	Brand NVARCHAR(150) NOT NULL,
	Raw_Weight NVARCHAR(50) NOT NULL,
	Weight_g DECIMAL(10, 2) NULL
	);

CREATE TABLE Orders (
	Order_ID VARCHAR(20) NOT NULL PRIMARY KEY,
	Customer_ID INT NOT NULL,
	Product_ID INT NOT NULL,
	Order_Date DATE NOT NULL,
	Unit_Price DECIMAL(10, 2) NOT NULL,
	Is_Price_Missing BIT NOT NULL,
	CONSTRAINT FK_Orders_Customers FOREIGN KEY (Customer_ID) REFERENCES Customers (Customer_ID),
	CONSTRAINT FK_Orders_Products FOREIGN KEY (Product_ID) REFERENCES Products (Product_ID)
	);

CREATE TABLE Order_Countries (
	Order_ID VARCHAR(20) NOT NULL,
	Country NVARCHAR(100) NOT NULL,
	CONSTRAINT PK_Order_Countries PRIMARY KEY (Order_ID, Country),
	CONSTRAINT FK_Order_Countries_Orders FOREIGN KEY (Order_ID) REFERENCES Orders (Order_ID)
	);