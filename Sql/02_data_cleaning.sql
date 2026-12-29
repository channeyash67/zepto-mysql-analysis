-- different product categories
SELECT DISTINCT category
from zepto
order by category;


-- products in stock vs out of stock
SELECT outofStock,COUNT(sku_id)
FROM zepto
GROUP BY outofStock;

-- product names present multiple times
SELECT name,COUNT(sku_id)as "Number of SKUs"
FROM zepto
GROUP BY name
HAVING count(sku_id)>1
ORDER BY count(sku_id) DESC;

select * from zepto
where mrp=0 or discountedSellingPrice=0;


Delete From zepto
Where mrp=0;


UPDATE zepto
SET mrp=mrp /100.0,
discountedSellingPrice=discountedSellingPrice / 100.0;





