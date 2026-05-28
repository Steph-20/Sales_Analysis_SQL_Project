--ccrm analysis script
--Join all tables into a comprehensive table

create schema analysis;

create table analysis.cst_info as
select 
	c.cst_id,
	concat(c.cst_firstname,' ',c.cst_lastname) as customer_name,
	c.cst_marital_status,
	c.cst_gndr,
	l.cntry
from ccrm.cst_info c
left join ccrm.LOC_A101 l
on c.cst_key = l.cid;

create table analysis.prd_info as
select
	g.prd_key,
	g.prd_nm,
	p.cat,
	p.subcat, 
	p.maintenance,
	g.prd_line,
	g.prd_start_dt,
	g.prd_cost
from ccrm.prd_info g
left join ccrm.PX_CAT_G1V2 p
on g.cat_id = p.id;

create table analysis.sales_details as
select 
	s.sls_prd_key,
	s.sls_ord_num,
	s.sls_order_dt,
	s.sls_ship_dt,
	c.customer_name,
	c.cst_marital_status,
	c.cst_gndr,
	c.cntry,
	s.sls_sales,
	s.sls_quantity,
	s.sls_price
from ccrm.sales_details s
left join analysis.cst_info c
on s.sls_cust_id = c.cst_id;


create table analysis.sales_table as
select 
	s.sls_ord_num,
	s.sls_order_dt,
	s.sls_ship_dt,
	s.customer_name,
	s.cst_marital_status,
	s.cst_gndr,
	s.cntry,
	p.prd_nm,
	p.cat,
	p.subcat,
	p.maintenance,
	p.prd_line,
	p.prd_start_dt,
	p.prd_cost,
	s.sls_sales,
	s.sls_quantity,
	s.sls_price
from analysis.sales_details s
Left join analysis.prd_info p
on p.prd_key = s.sls_prd_key;


	
	select *
	from analysis.sales_table;
	
	
	--Key Analysis
	-- 1. Identifying top rated customers by total sales and total quantity
	
	select
		customer_name,
		sum(sls_sales) as total_sales,
		sum(sls_quantity) as total_quantity
	from analysis.sales_table
	group by customer_name
	order by total_sales desc
	limit 10;	
	
	
	--2. Identifying top rated customers by sales region
	select
		customer_name,
		cntry,
		sum(sls_sales) as total_sales
	from analysis.sales_table
	group by 1,2
	order by total_sales desc
	limit 10;	
	
	
	--3. Identifying the top selling products based on total sales, total quantity.
	select
		prd_nm,
		sum(sls_sales) as total_sales,
		sum(sls_quantity) as total_quantity
	from analysis.sales_table
	group by prd_nm
	order by total_sales desc
	limit 10;	
	
	
	--4. Identifying the overall best product categories
	select
		cat,
		sum(sls_sales) as total_sales
	from analysis.sales_table
	group by 1
	order by total_sales desc
	limit 1;	
	
	--5. Calculate the Year on Year growth to measure the increase and decrease in sales profit based on total sales
	with temp_table as(
	select 
		cast(extract(year from cast(sls_order_dt as date)) as varchar) as year,
		sum(sls_sales) as total_sales
	from analysis.sales_table
	group by 1
	order by 1
)
select 
		year,
		total_sales,
		lag(total_sales) over() as prev_year_sls,
		total_sales - lag(total_sales) over() as yoy_sls_growth 
	from temp_table;
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	