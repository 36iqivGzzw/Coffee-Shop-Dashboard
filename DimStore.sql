CREATE TABLE DimStore(
       store_id int primary key,
	   store_location varchar(50)
)

INSERT INTO DimStore (store_id , store_location)
SELECT DISTINCT store_id, store_location FROM [Copy of Coffee Shop Sales]