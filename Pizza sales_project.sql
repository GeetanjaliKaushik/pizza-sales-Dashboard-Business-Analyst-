select * from PizzaSalesdata
# 1.	Total_revenue
select CAST(SUM(Total_price) as decimal(10,2)) as Total_Revenue from PizzaSalesdata;

select ROUND(SUM(quantity*unitprice),2 AS Total Revenue from pizzasalesdata

# 2.	Average_order_value
SELECT CAST(SUM(Total_price) / COUNT(DISTINCT order_id) AS decimal(10,2)) AS Average_order_value
FROM Pizzasalesdata;

# 3. Total_Pizza_sales 
SELECT SUM(quantity) AS Total_Pizza_sales from PizzaSalesdata;

# 4. Total orders
select count(distinct order_id) as Total_orders from PizzaSalesdata;

# 5. Average_pizza_per_order
select cast(cast(sum(quantity) as decimal(10,2)) / 
cast(count(distinct order_id) as decimal(10,2)) as decimal(10,2))
as Average_Pizza_per_order 
from PizzaSalesdata;

6.	Daily trend forTotal orders
SELECT DATENAME(WEEKDAY,order_date) AS Order_Day ,
COUNT(DISTINCT order_id) AS Total_orders
FROM PizzaSalesdata
GROUP BY DATENAME(WEEKDAY,order_date)
ORDER BY Total_orders;

7.	Monthly trend for orders
SELECT DATENAME(MONTH, order_date) as Month_name, 
COUNT(Distinct order_id) AS Total_Orders from PizzaSalesdata group by DATENAME(month, order_date)

8.	Percentage of sales by pizza category
select pizza_category , CAST(SUM(total_price) as decimal(10,2)) as Total_Revenue,
CAST(sum(total_price) * 100 / (SELECT SUM(total_price) from PizzaSalesdata) 
AS decimal(10,2)) AS PCT from PizzaSalesdata
Group by pizza_category;

9.	Percentage of sales by pizza size
select pizza_size , CAST(SUM(total_price) as decimal(10,2)) as Total_Revenue,
CAST(sum(total_price) * 100 / (SELECT SUM(total_price) from PizzaSalesdata) 
AS decimal(10,2)) AS PCT from PizzaSalesdata
Group by pizza_size
Order by pizza_size

10.	Total pizza sold by pizza category
select pizza_category , sum(quantity) as Total_Quantity_sold
from PizzaSalesdata
where MONTH(order_date) = 2
group by pizza_category
Order by Total_Quantity_sold desc

11.	Total 5 pizzas by revenue
Select Top 5 pizza_name, SUM(total_price) as Total_Revenue
from PizzaSalesdata
GRoup by pizza_name
Order by Total_Revenue desc

#12.	Bottom 5 pizzas_by revenue
Select Top 5 pizza_name, SUM(total_price) as Total_Revenue
from PizzaSalesdata
GRoup by pizza_name
Order by Total_Revenue

# 13.	Top_5 pizzas by_Total_order
Select Top 5 pizza_name, COUNT(distinct order_id) as Total_Orders
from PizzaSalesdata
GRoup by pizza_name
Order by Total_Orders desc;

# 14.	Bottom 5 pizzas_by Total_order
Select Top 5 pizza_name, COUNT(distinct order_id) as Total_Orders
from PizzaSalesdata
GRoup by pizza_name
Order by Total_Orders;

# 15. Top_ 5 pizzas_by quantity
Select Top 5 pizza_name, SUM(quantity) as Total_pizza_sold
from PizzaSalesdata
GRoup by pizza_name
Order by Total_pizza_sold desc;

# 16.Bottom 5 pizzas by_Total quantity
Select Top 5 pizza_name, SUM(quantity) as Total_pizza_sold
from PizzaSalesdata
GRoup by pizza_name
Order by Total_pizza_sold;
