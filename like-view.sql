use AdventureWorks2017
------ LIKE -------------

select FirstName 
from Person.Person
where FirstName like '%m%'
-------------------------
select name 
from Production.Product
where name like '%road%'
------103 ROW-----------
select name 
from Production.Product
where name like '%road'
-------0 ROW------------
select name 
from Production.Product
where name like 'road%'
------46 ROW------------
----------------------------------
-------- VIEWS ----------
---استعلام بيتحفظ جوه الداتا بيز بإسمه -----------
go
CREATE VIEW Sales.vw_MonthlySalesByTerritory 
as 
select 
FORMAT(soh.orderdate , 'yyyy-MM') AS SalesMonth ,
st.name AS Territory,
count (distinct soh.salesorderid)as orders,
SUM(soh.TotalDue) AS Revenue
from sales.SalesOrderHeader as soh
join sales.SalesTerritory as st 
on st.TerritoryID=soh.TerritoryID
group by FORMAT(soh.orderdate , 'yyyy-MM')  , st.name  ;

----------------
SELECT *
FROM Sales.vw_MonthlySalesByTerritory
ORDER BY SalesMonth, Revenue DESC; 
-----------------------------------------------------------------------
go
create view Sales.vw_ProductSales 
as 
select p.productid ,sum( s.orderqty) as TotalQty
from sales.SalesOrderDetail as s
join Production.Product as p
on p.ProductID=s.ProductID
group by  p.productid;
--------------------------
go
select *
from sales.vw_ProductSales
--------------------------
go 
select top(5) *
from sales.vw_ProductSales
order by TotalQty desc

-----------------------------------
go
ALTER VIEW sales.vw_ProductSales 
as 
select p.productid , p.Name ,sum( s.orderqty) as TotalQty
from sales.SalesOrderDetail as s
join Production.Product as p
on p.ProductID=s.ProductID
group by  p.productid,p.Name;
-----------------------
go 
select top(5) *
from sales.vw_ProductSales
order by TotalQty desc
-------------------------------------------------------------------