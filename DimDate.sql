CREATE TABLE DimDate(
    [date] DATE PRIMARY KEY,
    [year] INT NOT NULL,
    [month_num] INT NOT NULL,
    [month_name] VARCHAR(20) NOT NULL,
    [day_of_month] INT NOT NULL,
    [day_of_week_num] INT NOT NULL,
    [day_name] VARCHAR(20) NOT NULL
)
INSERT INTO DimDate ([date],
                    [year],
                    [month_num],
                    [month_name],
                    [day_of_month],
                    [day_of_week_num],
                    [day_name]
)
SELECT DISTINCT
    CAST(transaction_date AS DATE) AS [date],
    YEAR(transaction_date) AS [year], 
    MONTH(transaction_date) AS [month_num], 
    DATENAME(MONTH, transaction_date) AS [month_name],
    DAY(transaction_date) AS [day_of_month],
    DATEPART(WEEKDAY, transaction_date) AS [day_of_week_num],
    DATENAME(WEEKDAY, transaction_date) AS [day_name] 
FROM [Copy of Coffee Shop Sales]