-- Q1. Top 10 products by discount percentage
SELECT distinct name,mrp,discountPercent
FROM zepto
ORDER By discountPercent Desc
Limit 10;



-- Q2 .What are the products with high mrp but out of stock

SELECT distinct name,mrp
FROM zepto
Where outofStock= TRUE and mrp >300
ORDER BY mrp DESC;


-- Q3.Calculate Estimated Revenue for each category

Select category,
SUM(discountedSellingPrice * availableQuantity)as total_revenue
from zepto
Group by Category
order by total_revenue ;


-- Q4. Find all products where MRP is greater than RS 500 and discount is less than 10%

SELECT DISTINCT name,mrp,discountPercent
FROm zepto 
WHERE mrp>500 AND discountPercent < 10
Order by mrp desc,discountPercent desc;


-- Q5 Identify the top 5 categories offering the highest average discount percentage

SELECT category,
ROUND(AVG(discountPercent),2) As avg_discount
From zepto
Group by category
order by avg_discount Desc 
Limit 5;


-- Q6 Find the price per gram for products above 100g and sort by best value

SELECT DISTINCT name,weightInGms,discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS  price_per_gram
From zepto
WHERE weightInGms >= 100
ORDER By price_per_gram;


-- Q7.Group the product into categories like Low,medium,Bulk.

SELECT Distinct name,weightInGms,
CASE WHEN weightInGms <1000 THEN 'Low'
	 WHEN weightInGms <5000 THEN 'Medium'
     ELSE 'Bulk'
     END AS weight_category
From zepto;

-- Q8.What is the total Inventory Weight Per Category

SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;


-- Q9.Top 3 Most Discounted Items per Category

With ranked_items AS(
Select category,name,discountPercent,
        Dense_rank() over (Partition By category Order by discountPercent Desc) as rnk
        from zepto
)
Select category,name,discountPercent,rnk
from ranked_items
where rnk<=3;



-- Q10.  Rank ctegories by Average Discount

SELECT
    Category,
    ROUND(AVG(discountPercent), 2) AS avg_discount,
    Dense_rank() OVER (ORDER BY AVG(discountPercent) DESC) AS discount_rank
FROM zepto
GROUP BY Category;


