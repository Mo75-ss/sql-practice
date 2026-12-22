use AdventureWorks2017
with productsales as (
select p.Name , sum(d.orderqty) as totalsold 
from sales.SalesOrderHeader as h 
join sales.SalesOrderDetail as d
on d.SalesOrderID=h.SalesOrderID
join Production.Product as p
on p.ProductID=d.ProductID
group by p.Name )
select Name , totalsold 
FROM productsales
where totalsold > 1000
order by totalsold desc

-------------------------------------------------------------

with CustomerSales as ( 
select customerid ,sum(totaldue)  as TOTALDU
from Sales.SalesOrderHeader
Group By CustomerID 
)
select Customerid , TOTALDU
from CustomerSales 
where totalDU >50000
order by TOTALDU desc

--------------------------------------------------------------

with CustomerSales as ( 
select p.firstname , p.lastname  ,c.customerid ,sum(s.totaldue)  as TOTALDU
from Sales.SalesOrderHeader as s
join sales.customer as c
on c.customerid=s.customerid 
join person.person as p 
on  p.BusinessEntityID = c.personid
Group By  p.firstname , p.lastname ,c.CustomerID 
)
select firstname ,lastname, TOTALDU
from CustomerSales 
where totalDU >50000
order by TOTALDU desc

