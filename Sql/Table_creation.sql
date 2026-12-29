CREATE DATABASE IF NOT EXISTS zepto_analysis;
USE zepto_analysis;

create table  zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT Null,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity Int,
discountedSellingPrice NUMERIC(8,2),
weightInGms Int,
outOFStock Varchar(10),
quantity int
);


Select * from zepto;

SET SQL_SAFE_UPDATES = 0;
UPDATE zepto
SET outOFStock = CASE
    WHEN UPPER(TRIM(outOFStock)) IN ('TRUE', '1') THEN '1'
    WHEN UPPER(TRIM(outOFStock)) IN ('FALSE', '0') THEN '0'
    ELSE NULL
END;
ALTER TABLE zepto MODIFY COLUMN outOFStock BOOLEAN;
SET SQL_SAFE_UPDATES = 1;






