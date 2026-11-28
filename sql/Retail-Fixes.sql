-- ALter Column fixes if any text column was left as MAX - Stops hanging queries
ALTER TABLE stg_retail ALTER COLUMN Product_Name NVARCHAR(200);
ALTER TABLE stg_retail ALTER COLUMN Brand        NVARCHAR(150);
ALTER TABLE stg_retail ALTER COLUMN Raw_Weight   NVARCHAR(50);
ALTER TABLE stg_retail ALTER COLUMN Country      NVARCHAR(300);

-- Add a unique index on Products, which speeds up the join and the NOT EXISTS check
CREATE UNIQUE INDEX UX_Products_Name_Brand_Weight
ON Products (Product_Name, Brand, Raw_Weight);