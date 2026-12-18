CREATE TABLE DimProduct(
       product_id int primary key,
	   /*Deleted product price*/
	   product_category varchar(50),
	   product_type varchar(50),
	   product_detail varchar(50)
)
INSERT INTO DimProduct (product_id,
	                    /*Deleted product price*/
	                    product_category,
	                    product_type,
	                    product_detail)
SELECT product_id,
	   MAX(product_category) AS product_category,
	   MAX(product_type) AS product_type,
	   MAX(product_category) AS product_detail  
FROM [Copy of Coffee Shop Sales]
GROUP BY product_id