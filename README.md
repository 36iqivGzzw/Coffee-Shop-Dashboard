# Coffee-Shop-Sales-Dashboard
A sales analysis dashboard built around the questions a coffee shop manager is likely to ask. My goal was to use curiosity to bridge managerial thinking and dashboard development.

data source: A clean coffee shop sales dataset from [Kaggle](https://www.kaggle.com/datasets/ahmedabbas757/coffee-sales).
File: ![dataset](Coffee%20Shop%20Sales.xlsx)
# Problem Statement:
*
*
*
*
# Key Insights:
*
*
*
*
# Processing:
1. Downloaded the Excel dataset from Kaggle.
2. Imported it into Microsoft SQL Server as .csv file.
3. Split one large table into one fact table and three dimension tables
   ([SQL queries](DimProduct.sql))
   ([SQL queries](DimStore.sql))
   ([SQL queries](DimDate.sql))
   ([SQL queries](FactSales.sql)).
5. Analysed the data to answer the problem statement questions [SQL queries](Coffee%20Shop%20Analysis%20Final.sql). 
6. Modelled a star schema in Power BI.
7. Wrote the DAX measures I needed.
8. Built the visuals, prioritising usability.
9. Created a key insights page.
![Star schema](Coffee%20Shop%20Sales%20Star%20Schema.png)
# Tools:
* SQL
* Power BI(Including DAX)
# Limitations:
Some visuals don't yet have tooltips that would help users. I'm working on
this and will update the dashboard. 
