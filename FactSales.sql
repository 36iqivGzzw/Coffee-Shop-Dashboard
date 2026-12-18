CREATE TABLE FactSales (
    transaction_id INT PRIMARY KEY,
    transaction_date DATE NOT NULL,
    transaction_time TIME NOT NULL,
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    transaction_qty INT NOT NULL,
    unit_price DECIMAL(16, 2) NOT NULL,
    CONSTRAINT FK_FactSales_Date FOREIGN KEY (transaction_date) REFERENCES DimDate([date]),
    CONSTRAINT FK_FactSales_Store FOREIGN KEY (store_id) REFERENCES DimStore(store_id),
    CONSTRAINT FK_FactSales_Product FOREIGN KEY (product_id) REFERENCES DimProduct(product_id)
);

INSERT INTO FactSales (transaction_id, transaction_date, transaction_time, store_id, product_id, transaction_qty, unit_price)
SELECT
    transaction_id,
    CAST(transaction_date AS DATE),
    CAST(transaction_time AS TIME),
    store_id,
    product_id,
    transaction_qty,
    unit_price
FROM [Copy of Coffee Shop Sales];