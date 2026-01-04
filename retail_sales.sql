use retail_sales
select * from retail_sales

select count(*) from retail_sales
select COUNT(distinct customer_id) from retail_sales;
select distinct category from retail_sales

select * from retail_sales
where
transactions_id is null or sale_date is null or sale_time is null or customer_id is null or gender is null or age IS NULL OR  category is null 
or price_per_unit is null or cogs is null or total_sale is null;

delete from retail_sales
where
transactions_id is null or sale_date is null or sale_time is null or customer_id is null or gender is null or age IS NULL OR  category is null 
or price_per_unit is null or cogs is null or total_sale is null;

--QUERY--
---1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'---
select * from [dbo].[retail_sales]
where sale_date='2022-11-05'

---2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the
---month of Nov-2022:
select  * from retail_sales
where
category = 'clothing'
and
quantiy >= 4
and
year(sale_date)=2022
and
month(sale_date)=11

---3. Write a SQL query to calculate the total sales (total_sale) for each category.:
select category,sum(total_sale) as net_sale, count(*) as total_orders from retail_sales
group by category

---4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:
select AVG(age) as avg_age from retail_sales
where category='beauty'

---5. Write a SQL query to find all transactions where the total_sale is greater than 1000.:
select * from retail_sales
where total_sale>=1000

---6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:
select gender,category, count(transactions_id) as total_tran from retail_sales
group by category,gender

---7. Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:

SELECT 
    sales_year AS year,
    sales_month AS month,
    avg_sale
FROM (
    SELECT 
        YEAR(sale_date)  AS sales_year,
        MONTH(sale_date) AS sales_month,
        AVG(total_sale)  AS avg_sale,
        RANK() OVER (
            PARTITION BY YEAR(sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS rank
    FROM retail_sales
    GROUP BY 
        YEAR(sale_date),
        MONTH(sale_date)
) t1
WHERE rank = 1;

---8. Write a SQL query to find the top 5 customers based on the highest total sales 
select top  5  customer_id,sum(total_sale) as total_sales from retail_sales
group by customer_id
order by total_sales
desc ;

---9. Write a SQL query to find the number of unique customers who purchased items from each category.:
select category,count(distinct customer_id) from retail_sales
group by category

---10. Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):

WITH hourly_sale
AS
(
SELECT *,
    CASE
        WHEN datepart(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN datepart(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END as shift
FROM retail_sales
)
SELECT 
    shift,
    COUNT(*) as total_orders    
FROM hourly_sale
GROUP BY shift;
