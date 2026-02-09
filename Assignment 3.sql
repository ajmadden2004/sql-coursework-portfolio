# Ally Madden

# Northwind
# 1. How many people report to each manager in the Northwind database?
use northwind;

select m.EmployeeID, m.FirstName, m.LastName,
count(e.EmployeeID) as numReporting
from employee e
join employee m on e.ReportsTo = m.EmployeeID
group by m.EmployeeID, m.FirstName, m.LastName;

# visit_america2
# 2. Which states were never a starting point for any traveler?
use visit_america2;

select distinct StateID
from state 
where StateID not in
(select StateID
from visit
where Visit_order = 1);

# 3. List the name of travelers who completed their journey quicker than the overall average journey time.
#select trv.Traveler_ID, trv.trv_firstName, trv.trv_LastName, tt.TotalTime  # 664.42

select trv.Traveler_ID, trv.trv_FirstName, trv.trv_LastName
from traveler trv
join (select Traveler_ID, sum(Time_in_state) as TotalTime
from visit
group by Traveler_ID) tt on trv.Traveler_ID = tt.Traveler_ID
where tt.TotalTime < (select avg(TotalTime)
from 
(select Traveler_ID, sum(Time_in_state) as TotalTime
from visit
group by Traveler_ID) at);

# 4. Compare the population of the states that border with Mexico with those that border with Canada.

select m.MexicoBorder, c.CanadaBorder
from 
(select sum(state_population) as MexicoBorder
from state
where Mexico = 1) m, 
(select sum(state_population) as CanadaBorder
from state
where Canada = 1) c;

# World
# 5. Show a list of countries names together with their capital cities.
use world;

select co.Name, ci.Name
from country co
join city ci on ci.ID = co.Capital;

# 6. Rank countries by their GNP per capita.

select Code, Name, (GNP/Population) as GNP_Capita
from country
order by GNP_Capita desc;

# 7. How many people when this database was created spoke Spanish throughout the world (either officially or unofficially)?

select round(sum(c.Population*(Percentage/100)),0) as SpanishSpeakers
from country c
join countrylanguage cl on cl.CountryCode = c.Code
where cl.Language = 'Spanish';

# 8. Compare the world regions by their average gross national products.

select distinct Region, avg(GNP) as AvgGNP
from country
group by Region
order by AvgGNP desc;

#9. Sort the regions by their population.

select distinct Region, format(sum(Population),0) as RegionPopulation
from country
group by Region
order by sum(Population) desc;

#10. Rank countries in each region by their population.

select Name, Region, Population
from country
order by Region, Population desc;
 
#11. Which countries are the most populous in each region?

select ct.Name, c.Region, c.Population
from (select c.Region, max(c.Population) as Population
from country c
group by Region) c
join country ct on ct.Population = c.Population
where ct.Population>0
order by c.Region;