create table retail_sales(
    order_id INT,
	product varchar(50),
	category varchar(50),
	sales int,
	cost int,
	profit int
);
insert into retail_sales
values(101,'laptop','electronics',50000,42000,8000),
      (102,	'mobile','electtronics',20000,16000,4000),
      (103,	'chair','furniture',5000,4000,1000),
      (104,	'table','furniture',10000,8000,2000),
      (105,'headphones','electronics',3000,2400,600);
select*from retail_sales;
--total sales
select sum(sales)as total_sales
from retail_sales;
--total profit
select sum(profit)as total_profit
from retail_sales;
--best selling product by sales value
select product,sales
from retail_sales
order by sales desc
limit 1;
--category wise sales
select category,sum(sales)as total_sales
from retail_sales
group by category;
select distinct category from retail_sales;
update retail_sales
set category='electronics'
where category='electtronics';