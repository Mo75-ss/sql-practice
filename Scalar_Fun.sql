------*****Scalar Function*****-------

use AdventureWorks2017
--1-SUBSTRING scaler function 1.0 -
select salesordernumber, SUBSTRING(salesordernumber,3,LEN(salesordernumber)) as new_number 
from sales.SalesOrderHeader
---------------------------------------------------------------------------------
--SUBSTRING scaler function 1.1-
select salesordernumber, SUBSTRING(salesordernumber,3,(LEN(salesordernumber)-2)) as new_2number 
from sales.SalesOrderHeader
----------------------------------------------------------------------------------------
select *
from Customers
--2-Replace Function 2.0  ------------
select contactname , REPLACE(contactname,'Maria Anders', 'mohamed shaban' ) 
from customers
--Replace Function 2.1
select salesordernumber, replace(salesordernumber,'so','') as new_3number 
from sales.SalesOrderHeader
------------------------------------------------------------------------------------------
select * 
from sales.SalesOrderHeader

--3-Round Function 3.0   -------------
select ROUND(subtotal ,2) , subtotal 
from sales.SalesOrderHeader
------------------------------------------------------------------------------------------
--4-Absulte Function 4.0 -------------
select 100 ,-100 , abs(100) , abs(-100)
------------------------------------------------------------------------------------------
--5-Date Function 5.0   --------------
select GETDATE()
select DATEADD(day , 5 , getdate() )
select DATEADD(MONTH , 5 , getdate() )
select DATEADD(YEAR , 5 , getdate() )
-- DateDiff Function 5.1 -------------

select DATEDIFF(YEAR , BirthDate ,GETDATE()) AS AGE ,BirthDate
from EmployeeS
-------------------------------------------------------------------------------------------
 --6-Cast Function 6.0  --------------FUN that change data type
 select cast(GETDATE() as DATE)
 --Cast Function 6.1    --------------==> 20565.6206 = 20565 #
select cast(subtotal as int ) , subtotal 
from sales.SalesOrderHeader
--try_Cast Function 6.2 --------------- the important soluation in specailly case #
select try_cast('Ahmed' as int )

--------------------------------------------------------------------------------------------









