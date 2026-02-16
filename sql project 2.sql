use practicedb;


-- TO DELETE THE NULL VALURES IN THE DATA 

SELECT *
FROM CarSales
WHERE
     sale_date     IS NULL
     OR sale_time IS NULL 
     OR customer_id IS NULL
     OR gender IS NULL
     OR age IS NULL
     OR category IS NULL
     OR quantiy IS NULL

  -- Select where the quentity,price_per_unit,cogs,total_sales is null


    SELECT *
    FROM CarSales
    WHERE 
         quantiy  is null 
         and price_per_unit is null
         and cogs is null
         and total_sale is null
         and price_per_unit IS NULL
          OR cogs IS NULL;
    

--1, write a SQL query to retrive all columns for sales made on'2022-11-05

SELECT* 
FROM CarSales
WHERE sale_date = '2022-11-07';


--2, write a SQL query toretrive all transactions where the is  'clothing and the quantity sold is more then 4 in the month of 'NOV- 2022 ?
    
    SELECT *
    FROM CarSales
    WHERE
            category = 'Clothing'
        AND sale_date >=  '2022-11-01'
        AND sale_date <   '2022-12-01' 
        AND quantiy >= 4
   
--3 write a query tocalculate the total sales (total_sales) for each category ?

    select 
         category,
         sum(total_sale) as total_revenue,
         count(*) as total_order
    from carsales
         group by category;
--4.write a sql query tifind the average age of the customer who purchased items from the 'Beauty' category  ?

select 
    ROUND(AVG(age),2)  as avg_age
from CarSales
where category = 'Beauty'


-- 5,write a SQL query to find all transactions where the total_sales is greater then 1000 ?
    SELECT * 
    FROM CarSales
    WHERE  total_sale >= 1000;

--6. write a SQL query to find the total number of transaction(transaction_id) made by each gender in each categoty  ?

    SELECT 
        category,
        gender,
       SUM(transactions_id) as total_trasaction,
       COUNT(*) as total_orders
    from CarSales
    group by gender,category
    order by category;

--7 write a query to calculate the avarage sale for each month,find out best selling month in the each year ?

    select
        sales_year,
        sales_month,
         avg_sales
    from(
     select 
        YEAR(sale_date) as sales_year,
        MONTH(sale_date) as  sales_month,
        avg(total_sale) as avg_sales,
        RANK() over (
               partition by year(sale_date)
               order by avg (total_sale) desc
        ) as sales_rank
    from CarSales
    group by 
        YEAR(sale_date),
        month(sale_date)
   )t
   where sales_rank = 1;

--8.write a query to find the top 5 customer based on the higiest total sales  ?
       select top 5
        customer_id,
         sum(total_sale) as total_sales
   from CarSales
    group by customer_id
    order by total_sales desc;

--9,write a sql query tofind the number of unique customer who purchased items from each category  ?
select 
    category,
    count(distinct customer_id) as uniq_customer
from CarSales
   group by category;

-- 10  write a query tocreate each shift abd number of order(ex morning <12,afternoon between 12 & 17  ?

with hourly_sales as
(
    select *,
         case 
         when datepart(hour,sale_time) <12 then 'Morning'
         when datepart(hour,sale_time) between 12 and 17 then 'Affternoon'
         else 'evening'
         end as shift
from CarSales
)
  select 
      shift,
      COUNT(*) as total_sales
  from  hourly_sales
  group by shift;
    






