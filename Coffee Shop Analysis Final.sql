/* KPI ANALYSIS */
SELECT
    COUNT(DISTINCT f.transaction_id) AS Number_Of_Transactions,
    SUM(f.transaction_qty * f.unit_price) AS Total_Revenue,
    SUM(f.transaction_qty) AS Total_Quantity,
    COUNT(DISTINCT s.store_location) AS Stores
FROM FactSales f
JOIN DimStore s ON f.store_id = s.store_id;

/* OVERALL Avarage Oder Value(AOV) and Avarage Order Basket(ABS) */
SELECT
    COUNT(DISTINCT f.transaction_id) AS Total_Transactions,
    SUM(f.transaction_qty) AS Total_Units_Sold,
    SUM(f.transaction_qty * f.unit_price) AS Total_Revenue,
    CAST(
        SUM(f.transaction_qty * f.unit_price) * 1.0
        / NULLIF(COUNT(DISTINCT f.transaction_id), 0)
        AS DECIMAL(10, 2)
    ) AS AOV,
    CAST(
        SUM(f.transaction_qty) * 1.0
        / NULLIF(COUNT(DISTINCT f.transaction_id), 0)
        AS DECIMAL(10, 2)
    ) AS ABS
FROM FactSales f;

/* AOV & ABS BY STORE */
SELECT
    s.store_location AS Location,
    COUNT(DISTINCT f.transaction_id) AS Total_Transactions,
    SUM(f.transaction_qty) AS Total_Units_Sold,
    SUM(f.transaction_qty * f.unit_price) AS Total_Revenue,
    CAST(
        SUM(f.transaction_qty * f.unit_price) * 1.0
        / NULLIF(COUNT(DISTINCT f.transaction_id), 0)
        AS DECIMAL(10, 2)
    ) AS AOV,
    CAST(
        SUM(f.transaction_qty) * 1.0
        / NULLIF(COUNT(DISTINCT f.transaction_id), 0)
        AS DECIMAL(10, 2)
    ) AS ABS
FROM FactSales f
JOIN DimStore s ON f.store_id = s.store_id
GROUP BY s.store_location
ORDER BY Total_Revenue DESC;

/* CATEGORY PERFORMANCE IN REVENUE */
SELECT
    p.product_category AS Category,
    COUNT(DISTINCT f.transaction_id) AS Total_Transactions,
    SUM(f.transaction_qty * f.unit_price) AS Total_Revenue
FROM FactSales f
JOIN DimProduct p ON f.product_id = p.product_id
GROUP BY p.product_category
ORDER BY Total_Revenue DESC;

/* TOP 5 SELLING PRODUCTS BY REVENUE */
SELECT TOP 5
    p.product_id,
    p.product_category,
    p.product_type,
    p.product_detail,
    SUM(f.transaction_qty) AS Units_Sold,
    COUNT(DISTINCT f.transaction_id) AS Transactions,
    SUM(f.transaction_qty * f.unit_price) AS Total_Revenue
FROM FactSales f
JOIN DimProduct p ON f.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category,
    p.product_type,
    p.product_detail
ORDER BY Total_Revenue DESC;

/* TOP 5 SELLING PRODUCTS BY UNITS SOLD */
SELECT TOP 5
    p.product_id,
    p.product_category,
    p.product_type,
    p.product_detail,
    SUM(f.transaction_qty) AS Units_Sold,
    COUNT(DISTINCT f.transaction_id) AS Transactions,
    SUM(f.transaction_qty * f.unit_price) AS Total_Revenue
FROM FactSales f
JOIN DimProduct p ON f.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category,
    p.product_type,
    p.product_detail
ORDER BY Units_Sold DESC;

/* REVENUE BY MONTH */
SELECT
    d.[year],
    d.[month_num] AS Month_Num,
    d.[month_name] AS Month_Name,
    SUM(f.transaction_qty * f.unit_price) AS Revenue
FROM FactSales f
JOIN DimDate d ON f.transaction_date = d.[date]
GROUP BY
    d.[year],
    d.[month_num],
    d.[month_name]
ORDER BY
    d.[year],
    d.[month_num];

/* MORNING / DAY / NIGHT TRANSACTION BUCKETS */
SELECT
    CASE
        WHEN DATEPART(HOUR, f.transaction_time) BETWEEN 7 AND 11 THEN 'MORNING'
        WHEN DATEPART(HOUR, f.transaction_time) BETWEEN 12 AND 17 THEN 'DAY'
        ELSE 'NIGHT'
    END AS Time_of_Day,
    COUNT(DISTINCT f.transaction_id) AS Total_Transactions
FROM FactSales f
GROUP BY
    CASE
        WHEN DATEPART(HOUR, f.transaction_time) BETWEEN 7 AND 11 THEN 'MORNING'
        WHEN DATEPART(HOUR, f.transaction_time) BETWEEN 12 AND 17 THEN 'DAY'
        ELSE 'NIGHT'
    END
ORDER BY Total_Transactions DESC;

/* WEEKDAY VS WEEKEND PERFORMANCE */
SELECT
    CASE
        WHEN DATENAME(WEEKDAY, d.[date]) IN ('Saturday', 'Sunday') THEN 'Weekend'
        ELSE 'Weekday'
    END AS Day_Type,
    COUNT(DISTINCT f.transaction_id) AS Total_Transactions,
    SUM(f.transaction_qty) AS Total_Units_Sold,
    SUM(f.transaction_qty * f.unit_price) AS Total_Revenue,
    CAST(
        SUM(f.transaction_qty * f.unit_price) * 1.0
        / NULLIF(COUNT(DISTINCT f.transaction_id), 0)
        AS DECIMAL(10, 2)
    ) AS AOV,
    CAST(
        SUM(f.transaction_qty) * 1.0
        / NULLIF(COUNT(DISTINCT f.transaction_id), 0)
        AS DECIMAL(10, 2)
    ) AS ABS
FROM FactSales f
JOIN DimDate d ON f.transaction_date = d.[date]
GROUP BY
    CASE
        WHEN DATENAME(WEEKDAY, d.[date]) IN ('Saturday', 'Sunday') THEN 'Weekend'
        ELSE 'Weekday'
    END
ORDER BY Total_Revenue DESC;

/*HOURLY SALES AND REVENUE*/
SELECT
    DATEPART(HOUR, transaction_time)    AS hour_of_day,
    COUNT(transaction_id)               AS total_transactions,
    SUM(transaction_qty)                AS units_sold,
    SUM(transaction_qty * unit_price)   AS total_revenue
FROM FactSales
GROUP BY DATEPART(HOUR, transaction_time)
ORDER BY hour_of_day;
