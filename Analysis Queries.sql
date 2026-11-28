--Replace errors and incorrect values
update blinkit
set item_fat_content = 'Low Fat'
where item_fat_content in ('low fat', 'lf','LF')

update blinkit 
set item_fat_content = 'Regular'
where item_fat_content in ('reg','REG')

--Write query To help Blinkit prioritize high-revenue inventory and shelf space, find the top 10 item_type categories based on total sales. 
-- places Calculate the total sales for each item_type or categories.
select item_type ,round(sum(sales)::numeric,2) as total_sales from blinkit
group by item_type
order by total_sales desc limit 10;

--Write a SQL query to calculate the total sales for each item_fat_content category in the blinkit table, 
--and rank the results from highest to lowest total sales to identify which dietary segment generates the most revenue.
select item_fat_content,round(sum(sales)::numeric,2) as total_sales from blinkit
group by item_fat_content
order by total_sales desc;

--Write a SQL query to calculate the total sales for each outlet_establishment_year in the blinkit table,
--and order the results from Hight to Low yearly total sales to analyze how store opening years impact overall revenue.
select outlet_establishment_year ,round(sum(sales)::numeric,2) as total_sales from blinkit
group by outlet_establishment_year
order by total_sales desc;

--Write a SQL query to identify the top 10 item_type categories with the highest cumulative display exposure in the blinkit table by calculating the total item_visibility for each category,
-- and ranking them from highest to lowest.
select item_type, round(sum(item_visibility)::numeric,2) as total_visibility from blinkit
group by item_type
order by total_visibility desc limit 10;

--Write a SQL query to calculate the total item_weight for each item_type category in the blinkit table, 
--and order the results from highest to lowest total weight to understand product weight distribution across categories.
select item_type, round(sum(item_weight)::numeric,2) as total_weight from blinkit
group by item_type
order by total_weight desc;

--write a query outlet size by high revenue generate.
SELECT 
    outlet_size,
    ROUND(SUM(sales)::numeric, 2) AS total_sales
FROM blinkit
GROUP BY outlet_size
ORDER BY total_sales DESC;

-- write a query top 10 rating by item_type. 
select item_type ,round(avg(rating)::numeric,2) as avg_rating from blinkit
group by item_type 
order by avg_rating desc limit 10;


		