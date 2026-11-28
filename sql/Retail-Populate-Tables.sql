USE RetailDB
GO

-- Insert values from staging table to Customers
INSERT INTO Customers (Customer_ID)
SELECT DISTINCT s.Customer_ID
FROM STG_Retail s
WHERE NOT EXISTS (
	SELECT 1
	FROM Customers c
	WHERE c.Customer_ID = s.Customer_ID
	);

-- Insert values from staging table to Products
INSERT INTO Products (Product_Name, Brand, Raw_Weight, Weight_g)
SELECT DISTINCT 
	s.Product_Name,
	s.Brand,
	s.Raw_Weight,
	CAST(s.Weight_g AS DECIMAL(10, 2))
FROM STG_Retail s
WHERE NOT EXISTS (
	SELECT 1
	FROM Products p
	WHERE p.Product_Name = s.Product_Name
	  AND p.Brand = s.Brand
	  AND p.Raw_Weight = s.Raw_Weight
	);

-- Insert values from staging table to Orders
INSERT INTO Orders (Order_ID, Customer_ID, Product_ID, Order_Date, Unit_Price, Is_Price_Missing)
SELECT
	s.Order_ID,
	s.Customer_ID,
	p.Product_ID,
	s.Order_Date,
	CAST(s.Unit_Price AS DECIMAL(10, 2)),
	CAST(s.Is_Price_Missing AS BIT)
FROM STG_Retail s
JOIN Products p
	ON  p.Product_Name = s.Product_Name
	AND p.Brand = s.Brand
	AND p.Raw_Weight = s.Raw_Weight
WHERE NOT EXISTS (
	SELECT 1
	FROM Orders o
	WHERE o.Order_ID = s.Order_ID
	);

-- Insert values from staging table to Order_Countries
INSERT INTO Order_Countries (Order_ID, Country)
SELECT DISTINCT
	s.Order_ID,
	TRIM(c.value)
FROM STG_Retail s
CROSS APPLY STRING_SPLIT(s.Country, ',') c
WHERE TRIM(c.value) <> ''
  AND NOT EXISTS (
	SELECT 1
	FROM Order_Countries oc
	WHERE oc.Order_ID = s.Order_ID
	  AND oc.Country = TRIM(c.value)
	);

-- Row Count Validation
SELECT 'STG_Retail' AS table_name, COUNT(*) AS row_count FROM stg_retail
UNION ALL SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order_Countries', COUNT(*) FROM Order_Countries;