# Coffee-Shop-Sales-Dashboard
A sales analysis dashboard built around the questions a coffee shop manager is likely to ask. My goal was to use curiosity to bridge managerial thinking and dashboard development.
![Dashboard](Dashboard.png)
data source: A clean coffee shop sales dataset from [Kaggle](https://www.kaggle.com/datasets/ahmedabbas757/coffee-sales).
File: [dataset](Coffee%20Shop%20Sales.xlsx)

# Problem Statement:
- When are the busiest and quietest hours of the day?
- How do sales change month to month?
- Which products and categories generate the most revenue, and which one are the top selling?
- How do sales compare across stores?

# Key Insights:
#                Morning Rush Drives More Orders
Finding: Morning orders account for 54.82% (81k+) of transactions, with sales increasing as from 06:00 in total revenue with a peak at 10:00 before it drops drastically by 52.24% from 11:00 in hourly revenue.
Action: Make sure to have enough stock (priorotizing products that we have seen that are well selling and contributing) and workers on duty to accommodate the morning rush and strategically introduce afternoon drink-and-pastry combo sales to lift mid-day revenue.

#                Revenue Nearly Doubled After February
Finding: Monthly revenue and transactions stayed flat in January(81k in revenue) then a small drop in February(76k in revenue) before surging in April and peaking in June.
Action: Audit what drove the March to April inflection (seasonal foot traffic, pricing, or local promos) and lock in inventory and staffing ahead of next peak demand and also an audit of what made a drop in sales and revenue in february so that we avoid the same mistakes next time

#                Coffee and Tea brings ~66%+ towards the total revenue

Finding: Coffee (270k+) and Tea (196k+) generate more revenue of the 698k+ total revenue, with packaged chocolate contributing lowest amount in revenue.
Action: Prioritize stock availability for coffee and tea while supplying low stock on packaged chocolate to match its performance in revenue constribution. 
Top 5 selling products: Barista espresso, Brewed Chai tea, Hot Chocolate, Gourmet brewed coffee, Brewed black tea in this order in terms of revenue.

#                Revenue Is Evenly Split Across All 3 Locations
Finding: Hell's Kitchen (236k+, 33.84%), Lower Manhattan (230k+, 32.92%), and Astoria (232k+, 33.23%) contribute nearly equal shares of total revenue and sales.
Action: Evaluate branches on basket size and afternoon conversion rather than raw revenue alone to uncover store specific growth opportunities.
# Processing:
1. Downloaded the Excel dataset from Kaggle.
2. Loading: Imported it into Microsoft SQL Server as .csv file.
3. Extraction: Split one large table into one fact table and three dimension tables
   ([DimProduct](DimProduct.sql))
   ([DimStore](DimStore.sql))
   ([DimDate](DimDate.sql))
   ([FactSales](FactSales.sql)).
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
