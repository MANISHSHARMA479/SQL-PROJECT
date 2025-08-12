-- view data structure and columns__
select * from sales;

--check if there is any null values--
SELECT *
FROM sales
WHERE 
    transaction_id IS NULL OR
    sale_date IS NULL OR
    sale_time IS NULL OR
    customer_id IS NULL OR
    gender IS NULL OR
    age IS NULL OR
    category IS NULL OR
    quantity IS NULL OR
    price_per_unit IS NULL OR
    cogs IS NULL OR
    total_sale IS NULL;
    
    --delete null values or fill null values--
    SELECT *
FROM sales
WHERE 
    transaction_id IS NULL OR
    sale_date IS NULL OR
    sale_time IS NULL OR
    customer_id IS NULL OR
    gender IS NULL OR
    age IS NULL OR
    category IS NULL OR
    quantity IS NULL OR
    price_per_unit IS NULL OR
    cogs IS NULL OR
    total_sale IS NULL;


--Q.1 change column name--
alter table sales Rename column ï»¿transactions_id to transaction_id;

--Q.2 change column name to quantity as entered wrong in dataset--
alter table sales Rename column quantiy to quantity;

--Q.3 view total number of rows--
select count(*) as total_sale from sales;

--Q.4 how many customers are there--
select count(distinct transaction_id) from sales;

--Q.5 how many categories we deal in--
select distinct category from sales;

--Q.6 retrieve the sale made on 2022-11-05--
select count(*) as totalsale from sales where sale_date = '2022-11-05';

--Q.7 retrieve all transaction where category is clothing, quantity sold is more than 3 in november 2022--
select * from sales where category = 'clothing' and sale_date between'2022-11-01' and '2022-11-30' and quantity > '3'; 

--Q.8 calculate total sale of each category--
select category,sum(total_sale), count(*) as orders from sales group by category;

--Q.9 find the average age of customer who purchased product from beauty category--
select round(avg(age), 2), category from sales where category = 'beauty';

--Q.10 view all transactions where total sale is greater than 1000--
select * from sales where total_sale > 1000;

--Q.11 find total number of transaction(transaction_id) made by each gender in each category--
select count(transaction_id), gender, category from sales group by gender, category order by gender;

--Q.12 calculate avg sale for each month and find best selling month in each year--

select * from (select year(sale_date) as year, 
month(sale_date) as month,
avg(total_sale),
rank() over(partition by year(sale_date) order by avg(total_sale) desc) as ranks
from sales
group by 1, 2)as t1 where ranks = 1;

--Q.13find top 5 customer based on highest total sale--
select distinct(customer_id), sum(total_sale) as totalsale from sales group by 1 order by 2 desc limit 5;

--Q.14 find number of unique custome who purchased items from each category--
select count(distinct customer_id) as customers, category from sales group by 2;

--Q.15 write query to create each shift and number of orders(example- morning < 12, noon >=12 <16, evening >16)--
with hourly_sales as(select *, 
case 
when hour(sale_time) < 12 then 'morning'
when hour(sale_time) between 12 and 17 then 'noon'
else 'evening'
end as shift
from sales)
select count(transaction_id), shift from hourly_sales group by shift;

--END--







