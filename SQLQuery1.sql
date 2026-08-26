select * from [dbo].[openpowerlifting]

----show all columns name 
select COLUMN_NAME from INFORMATION_SCHEMA.COLUMNS
where table_name = 'openpowerlifting'

select Division from [dbo].[openpowerlifting] 

update [dbo].[openpowerlifting] set 
 Bench4Kg = 0 where Bench4Kg = ' '

 select * from [dbo].[openpowerlifting] 

 ---2. Display only Name, Sex and TotalKg.
 select Name,Sex,TotalKg from [dbo].[openpowerlifting] 

 ---3. Find female lifters.
 select sex from [dbo].[openpowerlifting] 
 where sex = 'M';

 ---4. Find male lifters.
 select sex from [dbo].[openpowerlifting] 
 where sex = 'F'

 ----5. Find lifters whose TotalKg is greater than 500.

select * from [dbo].[openpowerlifting] 

select Name,
TotalKg from [dbo].[openpowerlifting] 
where TotalKg >=500

----6. Find lifters between 300 and 500 TotalKg.
select Name ,Totalkg from [dbo].[openpowerlifting] 
where Totalkg between 300 and 500;

---7. Find lifters using Raw equipment.
Select * from [dbo].[openpowerlifting] 
where Equipment = 'Raw';

-----8. Find unique equipment types.

select distinct 
Equipment from [dbo].[openpowerlifting] 

----9. Find unique divisions
select Distinct division
from [dbo].[openpowerlifting] 

---10. Sort lifters by TotalKg highest to lowest

select totalkg from [dbo].[openpowerlifting] 
order by totalkg desc

----11. ⭐ Find maximum TotalKg
select max(Totalkg) as Maximum from [dbo].[openpowerlifting] 


--12. Find minimum TotalKg
select min(Totalkg) as 
Minimum
from [dbo].[openpowerlifting] 

---13. ⭐ Find average TotalKg
select Avg(Totalkg) as 
Average
from [dbo].[openpowerlifting] 

---14. Count total records
select count(*) Total_records from [dbo].[openpowerlifting] 

---15. Count lifters by Sex
select 
count(*)
as Total_count ,Sex
from [dbo].[openpowerlifting] 
group by Sex 
---16 Find average TotalKg by Sex

select Sex,Avg(Totalkg) as Avg_totalkg from [dbo].[openpowerlifting] 
group by sex 

----C. GROUP BY / HAVING — Q17 to Q21
---17. ⭐ Count lifters by Equipment

select count(*) as Count_Equipment ,Equipment from [dbo].[openpowerlifting] 
group by Equipment


select * from [dbo].[openpowerlifting] 
----18. Find average Wilks by Equipment
select Equipment, Avg(wilks) as Avg_Walks from [dbo].[openpowerlifting] 
group by Equipment

--19. ⭐ Find divisions having more than 100 records

select Division from [dbo].[openpowerlifting] 
where Division > 100

----20. Find Sex with average TotalKg greater than 300
select Sex,Avg(Totalkg) as Avg_Totalkg from [dbo].[openpowerlifting] 
group by Sex
having Avg(Totalkg) >300

---21. Find Equipment with more than 500 lifters

select Equipment,Count(*) as Total_Equipment
from [dbo].[openpowerlifting] 
group by Equipment 
having count(*)>500

---D. CASE WHEN — Q22 to Q24
---22. ⭐ Categorize lifters based on TotalKg

select *from [dbo].[openpowerlifting] 

Select Name,
totalkg ,
case 
when  totalkg>900 then 'high'
when totalkg>500 then 'Mediam'
else 'low'
END AS
Performance
 from  [dbo].[openpowerlifting] 

 ----23. Categorize age
 select Name,Age,
 case
 when Age>34 then 'High'
 when Age>20 then 'Mediam'
 else 'Low'
END AS Age_Category
 from [dbo].[openpowerlifting] 

 ---24. ⭐ Find whether a lifter has a valid TotalKg

 select * from  [dbo].[openpowerlifting] 

 select Name,Totalkg,
 case
 when Totalkg>500 Then 'Invalid'
 when Totalkg>300 then 'Missing'
 else 'Valid'
 End AS Whether 
 from [dbo].[openpowerlifting] 

 ----25. ⭐ How do you find NULL values?
 
 Select * from 
 [dbo].[openpowerlifting] 
 where Totalkg IS Null

 ----Q25. Find duplicate names.

 select Name,count(*) as Duplicate_count from [dbo].[openpowerlifting] 
 group by Name
 having count(*) > 1 

 ---Q27. Remove duplicate records using CTE.

 with CTE  as
 (
 select *, ROW_NUMBER() over(partition by Name,Sex,Equipment,Age order by Meetid ) as rn 
 from [dbo].[openpowerlifting]
 )
Delete from CTE
where rn >1

SELECT * FROM CTE WHERE rn > 1

---Q28. Find the athlete with the highest TotalKg.

Select * from [dbo].[openpowerlifting] 
where Totalkg  = (
Select max(Totalkg) as Highest_Totalkg from [dbo].[openpowerlifting])

----Q29. Find athletes with TotalKg greater than average.

select * from [dbo].[openpowerlifting] 
where totalkg> (
select avg(totalkg) as Avg_Totalkg from [dbo].[openpowerlifting] )

---Q30. Find the second-highest TotalKg.

Select max(Totalkg) as Secound_highest_Salary 
from [dbo].[openpowerlifting] 
where Totalkg<(
Select avg(totalkg) from [dbo].[openpowerlifting] 
)

---Q31. Find athletes with the same TotalKg as another athlete.

select * from [dbo].[openpowerlifting] 
where Totalkg IN 
(
Select Totalkg from [dbo].[openpowerlifting] 
group by Totalkg
having count(*)>1
);

---CATEGORY 8: CTE ⭐⭐⭐
---Q32. What is a CTE?

------Q33. Find athletes above average TotalKg using CTE.
with Avg_total
as
( select avg(totalkg) as AVG_Totalkg from [dbo].[openpowerlifting] 
)
select o.* from [dbo].[openpowerlifting] o
cross join Avg_total a 
where o.TotalKg > a.AVG_Totalkg

----Q34. Rank athletes using a CTE.

Select * from [dbo].[openpowerlifting]

With AvgTotal AS
(
Select Avg(Totalkg) as Avgkg
from [dbo].[openpowerlifting]
)
select * from [dbo].[openpowerlifting]
where TotalKg >(Select AvgKg from AvgTotal)

----Q32 ⭐⭐⭐ Find top 3 lifters

with RankedFilter as 
(
select Name,TotalKg ,Rank() over(Order by Totalkg desc) as Ranking
from [dbo].[openpowerlifting]
)
select * from RankedFilter
where Ranking>3

---Q33 ⭐⭐⭐ Find top 3 lifters in each Sex

with Sexfilter as 
(
select Name,sex,Totalkg,
rank() over(Partition by Sex order by Totalkg desc) as Rankeds
from [dbo].[openpowerlifting]
) 
select * from Sexfilter
where Rankeds<=3;

----10. Window Functions
---Q34 ⭐⭐⭐ What is ROW_NUMBER()?

select Name ,Totalkg,
Row_number() over(order by Totalkg desc) as de
from [dbo].[openpowerlifting]
---Q35 ⭐⭐⭐ RANK vs DENSE_RANK

select Name,Sex,Totalkg,
Rank() over(Order by Totalkg desc) as Rank_No,
Dense_rank() over (order by Totalkg desc) as Dence_RankNO
from [dbo].[openpowerlifting]

-----Q36 ⭐⭐⭐ Rank lifters within each Division

select * from [dbo].[openpowerlifting]

select Name,Division,Totalkg,
rank() over(Partition by Division order by Totalkg desc) as Rank_Division 
from [dbo].[openpowerlifting]

----11. Duplicate Data
---Q37 ⭐⭐⭐ Find duplicate names

select Name,count(*) as Duplicate 
from [dbo].[openpowerlifting]
group by Name
having count(*)>1

---Q38 ⭐⭐⭐ Find duplicate Name + Sex combinations

select Name,Sex ,count(*) as Duplicates from [dbo].[openpowerlifting]
group by Name,Sex
having count(*)>1

----Q39 ⭐⭐⭐ What is a View?


create view Cropped 
as
(
Select Name,Sex,Totalkg from [dbo].[openpowerlifting]
)

select * from Cropped 

---Q40 ⭐⭐⭐ Create a view for high-performing lifters


create view vi_Performing1
As
Select Name,Sex,totalkg,Wilks  from [dbo].[openpowerlifting]
where totalkg>500

Select * from vi_Performing1

---13. Data Analysis Questions
---Q41 ⭐⭐⭐ Find average TotalKg by Equipment

select Name,Equipment,Avg(totalkg) as Avg_total from [dbo].[openpowerlifting]
group by Name,Equipment
order by Avg(totalkg) desc

---Q42 ⭐⭐⭐ Find maximum Wilks by Sex

Select Name,Sex,Max('wilks') as Mix_wilks from [dbo].[openpowerlifting]
group  by Name,Sex

----Q43 ⭐⭐⭐ Find the best Squat

select * from [dbo].[openpowerlifting]

select
Name,BestSquatkg 
from [dbo].[openpowerlifting]
where BestSquatkg=
(
select Max(BestSquatkg) as Bes_Squstkt
from [dbo].[openpowerlifting]
)

----Q44 ⭐⭐⭐ Find the best Bench

select Name,BestBenchKg from [dbo].[openpowerlifting]
where BestBenchKg = (
select Max(BestBenchkg) as Max_BestBenchkg from [dbo].[openpowerlifting]
)

----
select 