SELECT*FROM [BlinkIT_Grocery];

select count(*)FROM [BlinkIT_Grocery];


update [BlinkIT_Grocery]
set [Item_Fat_Content]=
case
when [Item_Fat_Content] in('LF','low fat') then 'Low Fat'
when [Item_Fat_Content]='reg' then 'Regular'
else [Item_Fat_Content]
end
**KPIs

select cast(sum(Sales)/1000000 as decimal(10,2)) as total_sales_millions
from [BlinkIT_Grocery];
#the avearge revenue per sale
select cast(avg(Sales)  as decimal(10,0))as avg_sales from [BlinkIT_Grocery];

##the total_countof different items sold
select count(*) as no_of_items from [BlinkIT_Grocery];

##suppose we want it sum_for particular columns
select cast(sum(Sales)/1000000 as decimal(10,2)) as total_sales
from [BlinkIT_Grocery]
where Outlet_Establishment_Year =2022;

##the average customer rating for_the items sold
select cast(avg(Rating) as decimal(10,2)) as avg_rating
from [BlinkIT_Grocery];

##GRANULAR REQUIRMENT
1.
SELECT Item_Fat_Content,
       cast(sum(Sales)/1000 as decimal(10,2)) as total_sales_thousands,
	   cast(avg(Sales)  as decimal(10,0))as avg_sales,
	   count(*) as no_of_items,
	   cast(avg(Rating) as decimal(10,2)) as avg_rating
from [BlinkIT_Grocery]
where Outlet_Establishment_Year=2020
group by Item_Fat_Content
order by total_sales_thousands desc;

2.ITEMTYPE
SELECT*FROM [BlinkIT_Grocery];

SELECT  TOP 5 Item_Type,
       cast(sum(Sales)as decimal(10,2)) as total_sales,
	   cast(avg(Sales)  as decimal(10,0))as avg_sales,
	   count(*) as no_of_items,
	   cast(avg(Rating) as decimal(10,2)) as avg_rating
from [BlinkIT_Grocery]
group by Item_Type
order by total_sales desc

3.
SELECT Outlet_Location_Type,
       ISNULL([Low Fat],0) as Low_Fat,
	   ISNULL([Regular],0) as Regular
from
(
    select Outlet_Location_Type,Item_Fat_Content,
	cast(sum(Sales)as decimal(10,2)) as total_sales
	from [BlinkIT_Grocery]
	group by Outlet_Location_Type,Item_Fat_Content
)AS SourceTable
pivot
(
    sum(Total_Sales)
	for Item_Fat_Content in ([Low Fat],[Regular])
) AS PivotTable
Order by Outlet_Location_Type

4.
select Outlet_Establishment_Year,
	cast(sum(Sales)as decimal(10,2)) as total_sales,
	cast(avg(Sales)  as decimal(10,0))as avg_sales,
	count(*) as no_of_items,
	cast(avg(Rating) as decimal(10,2)) as avg_rating
from [BlinkIT_Grocery]
group by Outlet_Establishment_Year
order by Outlet_Establishment_Year desc

5.
SELECT 
    Outlet_Size,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS total_sales,
    CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS sales_percentage
FROM BlinkIT_Grocery
GROUP BY Outlet_Size
ORDER BY total_sales DESC;
6.
select Outlet_Location_Type,
	cast(sum(Sales)as decimal(10,2)) as total_sales,
	CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS sales_percentage
	cast(avg(Sales)  as decimal(10,0))as avg_sales,
	count(*) as no_of_items,
	cast(avg(Rating) as decimal(10,2)) as avg_rating
from [BlinkIT_Grocery]
group by Outlet_Location_Type
order by Total_sales desc

7.
select Outlet_Type,
	cast(sum(Sales)as decimal(10,2)) as total_sales,
	CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS sales_percentage,
	cast(avg(Sales)  as decimal(10,0))as avg_sales,
	count(*) as no_of_items,
	cast(avg(Rating) as decimal(10,2)) as avg_rating
from [BlinkIT_Grocery]
group by Outlet_Type
order by Total_sales desc;



	








