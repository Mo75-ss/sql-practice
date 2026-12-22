-------*****Aggregate Functions*****---------
use AdventureWorks2017
--1.0-COUNT Function ------------------------------------------------------
select count(*)
from sales.salesorderheader
--2.0-SUM Function  -------------------------------------------------------
select sum(subtotal) as Stotal
from sales.salesorderheader
--3.0-AVG Function  -------------------------------------------------------
select avg(subtotal) as avg_SubTotal
from sales.salesorderheader
--4.0-GROUP BY Function ----------------------------------------------------
select avg(subtotal) as avg_SubTotal , cast(orderdate as date) orderdate
from sales.salesorderheader
GROUP BY cast(orderdate as date) 
--GROUP BY Function 4.1 ------------
select 
avg(subtotal) as avg_SubTotal2 ,
YEAR(orderdate) od_YEAR,
MONTH(orderdate) od_MONTH
from sales.salesorderheader
GROUP BY 
YEAR(orderdate) ,
MONTH(orderdate)
ORDER BY 
YEAR(orderdate),
MONTH(orderdate) 
-------------------------------------------------------------------------
--5-***** IMPORTANT FOR DATA QUALITY ..........

SELECT MAX(ORDERDATE), MIN(ORDERDATE)
FROM  sales.salesorderheader

--*******************************************
--6-DISTINCT Function ---------------
select distinct color 
from production.Product
--------------------------------------------------------------------------------