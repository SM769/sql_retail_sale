select count(*) from retail_sale;
desc retail_sale;
select * from retail_sale where transactions_id IS Null or sale_date IS NULL or sale_time IS NULL or customer_id IS NULL or gender IS NULL or age IS NULL or category IS NULL or quantiy is null or price_per_unit IS NULL or cogs IS NULL or total_sale IS NULL;
select count(distinct customer_id) from retail_sale;#unique customer we have
select distinct category from retail_sale;#unique customer we have#
#SQL query to retrive sales made on 2022-11-05
select * from retail_sale where sale_date = '2022-11-05';
#SQL query to retrive all txns where the category is clothing and the quentity sold is more than 10 in the month of NOV -2022
select * from retail_sale where category = 'clothing' and quantiy >=4 and sale_date between '2022-11-01' and '2022-11-30'; 
#Query to calculate total sale for each category
#Query to find avg age of customer who purchase iteam form beauty category
select round(avg(age),2) from retail_sale where category = 'Beauty';
#SQL query to find all transactions where totao_sale is > 1000
select * from retail_sale where total_sale > 1000;
#SQL query to find total no. of txns made by each gender in each category
select category,gender,count(*) from retail_sale group by category,gender;
#SQL query to calculate the avg sale for each month.Find out best selling month in each year
select year,month,avg_sale from
(select year(sale_date) as year,month(sale_date) as month,avg(total_sale) as avg_sale,RANK() OVER(PARTITION BY year(sale_date) order by avg(total_sale) desc) as ranke from retail_sale group by 1,2)
as t1 where ranke = 1;

#SQL query to find the top 5 customer based on higest total sale
Select customer_id,sum(total_sale) as sales from retail_sale group by customer_id order by sales desc limit 5;

#SQL query to find number of unique customers who purchaesd item from each category
select category,count(distinct customer_id) from retail_sale group by category;


#Write a SQL query to craete each shift and number of order (example Morning<12, afternoon between 12 and 17, evening > 17)
WITH hourly_sale as
(
Select *,
	CASE 
		WHEN hour(sale_time) < 12 THEN 'Morning' 
		WHEN hour(sale_time) between 12 and 17  THEN 'Afternoon'
		ELSE 'Evening'
	END as shift
from retail_sale )
Select shift,count(*) from hourly_sale group by shift