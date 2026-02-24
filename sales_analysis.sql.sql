/*table create*/
create table sales_data(
 order_id varchar(20) primary key,
 order_date date,
 costomer_name varchar(30),
 region varchar (30),
 catagory varchar (30),
 sales decimal(10,2),
 profit decimal(10,2)
 );

/*insert data*/
 insert into sales_data values
  ('CA-2012-124891','2012-07-31','Rick Hansen','East','Technology',2309.65,762.18);

/*view table*/
 select * from sales_data;

 insert into sales_data values
('IN-2013-77878','05-02-2013','Justin Ritter','Oceania','Furniture',3709.395,-288.765);

  insert into sales_data values
  ('IN-2013-71249','17-10-2013','Craig Reiter','Oceania','Technology',5175.171,919.971);

/*total sales*/
  select sum(sales)as total_sales
  from sales_data;

/*total profit*/
  select sum (profit)as total_profit
  from sales_data;

/*group by region*/
select region, sum(sales)as region_sales
  from sales_data
  group by region;

/*group by catagory*/
select "catagory",
sum(sales)as total_sales,
sum(profit)as total_profit
from sales_data
group by "catagory";

/*profit analysis*/
select *
from sales_data
where profit < 0;