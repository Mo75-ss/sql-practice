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
create view sales

