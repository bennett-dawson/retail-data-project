# Retail Analytics Pipeline: Python → SQL Server → Power BI

End-to-end data analytics project. I built an ETL pipeline that cleans a messy retail dataset in Python (pandas), loads it into a SQL Server star schema, and delivers an interactive Power BI dashboard with KPIs and business recommendations for stakeholders.

**Tools:** Python (pandas, NumPy, regex), T-SQL, SQL Server, SSMS, Power BI, DAX, Power Query

## Dashboard
![Overview](dashboard/screenshots/retail-dashboard-sheet1.png)
![Products & Pricing](dashboard/screenshots/retail-dashboard-sheet2.png)

## Business Insights
- **Customer retention:** only 13.5% of customers place a repeat order, making retention the largest growth opportunity.
- **Demand trend:** monthly order volume is flat, with no visible growth trend.
- **Market concentration:** France is the largest market by a wide margin.
- **Pricing:** larger products (500 g+) average ~$11 vs. ~$13 for smaller packs, suggesting a pricing review.

## Data Pipeline

### 1. Extract and Clean (Python / pandas)
- Profiled the raw dataset (3,000 rows) for missing values, duplicates, and inconsistent formats.
- Removed rows missing both product name and brand; removed duplicate OrderIDs (verified they had different customers and dates).
- Standardized text fields, brand names, and multi-value country fields using regex.
- Parsed unstructured weight text ("200 g", "180gr") into a numeric `Weight_g` feature.
- Imputed missing prices using brand-level medians with an overall-median fallback, and added an `Is_Price_Missing` flag to keep imputed values identifiable.
- Result: 2,978 clean rows.

### 2. Load and Model (SQL Server / T-SQL)
- Designed a star schema: `Orders` (fact table), `Customers` and `Products` (dimensions), and `Order_Countries` (bridge table for the many-to-many country field).
- Wrote re-runnable DDL (create, drop-if-exists) and DML (staging table, `INSERT ... SELECT`, `CROSS APPLY STRING_SPLIT`, `NOT EXISTS`) scripts.
- Added primary and foreign key constraints, an index on `Products`, and row-count validation checks.

### 3. Analyze and Visualize (Power BI / DAX)
- Built a data model with a custom date table and relationships to the SQL tables.
- Wrote DAX measures for KPIs: total orders, unique customers, repeat customer rate, and average price (reported vs. estimated).
- Designed a two-page dashboard with slicers, Top N filters, and a full-months-only filter to avoid partial-period distortion.

## Data Quality and Limitations
- About 12% of prices were estimated and about 20% of weights are missing.
- No quantity or cost data, so order value is not revenue or profit.
- Country reflects where a product is sold, not customer location.

## Repository Structure
- data/ raw and cleaned datasets
- notebooks/ Python cleaning script
- sql/ schema (DDL) and load (DML) scripts
- dashboard/ Power BI file and screenshots

## Data Source
- [Kaggle: https://www.kaggle.com/datasets/nudratabbas/real-world-retail-data-for-data-cleaning-easy]

*Claude (Anthropic) was used as a support tool for guidance, code review, and validation. All decisions, testing, and final work are my own.*
