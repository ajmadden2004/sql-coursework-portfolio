#10 Easy Questions

#1 - What are the names of all the continents?

select Continent_name
from US_GeoPolitics.Continent;

#2 - Which states have a population greater than 10 million?

select Name, Population
from US_GeoPolitics.StateTerritory
where Population > 10000000;

#3 - List all oceans sorted by their area in descending order.

select Ocean_name, Area
from US_GeoPolitics.Ocean
order by Area desc;

#4 - Find the presidents who served more than one term.

select Firstname, Lastname, Num_terms
from US_GeoPolitics.President
where Num_terms > 1;

#5 - Which cities have a population between 100,000 and 500,000?

select Name, Population
from US_GeoPolitics.City
where Population between 100000 and 500000;

#6 - List the states that border Canada.

select Name
from US_GeoPolitics.StateTerritory
where Canada_border = 'Y';

#7 - What are the names of the landmarks designated in the 20th century?

select Name, Designation_year
from US_GeoPolitics.Landmark
where Designation_year between 1901 and 2000;

#8 - Which states have more than 50 counties?

select Name, Num_counties
from US_GeoPolitics.StateTerritory
where Num_counties > 50;

#9 - List the time zones and their IDs.

select Time_zoneID, Time_zone
from US_GeoPolitics.time_zone;

#10 - List all cities that start with 'San'.

select Name
from US_GeoPolitics.City
where Name like 'San%';



#10 Medium Questions

#11 - What are the total electorals for each party in the 2020 election?

select p.Party_name, sum(e.Electorals) as total_electorals
from US_GeoPolitics.Election e
join US_GeoPolitics.Party p on e.Voted_Party = p.PartyCode
where e.Year = 2020
group by p.Party_name;

#12 - How many states does each river pass through?

select r.RiverName, count(rp.StateID) as num_states
from US_GeoPolitics.River r
join US_GeoPolitics.River_Passes rp on r.RiverID = rp.RiverID
group by r.RiverID
order by num_states desc;

#13 - List the population and land area of each state capital.

select st.CapitalCity, st.Capital_population, st.Land_area
from US_GeoPolitics.StateTerritory st;

#14 - Which presidents were born in states with a population greater than 5 million?

select p.Firstname, p.Lastname, st.Name as State, st.Population
from US_GeoPolitics.President p
join US_GeoPolitics.StateTerritory st on p.State_born_in = st.StateID
where st.Population > 5000000;

#15 - Which states have neighboring states with shared miles greater than 300?

select st.Name, ns.NeighborID, ns.Shared_Miles
from US_GeoPolitics.StateTerritory st
join US_GeoPolitics.NeighboringState ns on st.StateID = ns.StateID
where ns.Shared_Miles > 300;

#16 - List the names of the continents and their total land area.

select c.Continent_name, sum(st.Land_area) as total_land_area
from US_GeoPolitics.Continent c
join US_GeoPolitics.StateTerritory st on c.ContinentCode = st.ContinentCode
group by c.Continent_name;

#17 - Which states have the highest and lowest points above 10000 feet? 

select Name, Highest_point
from US_GeoPolitics.StateTerritory
where Highest_point > 10000;

#18 - What is the distribution of electoral votes among the states in the last election year available?

select st.Name as state_name, e.Electorals
from US_GeoPolitics.Election e
join US_GeoPolitics.StateTerritory st on e.StateID = st.StateID
where e.Year = (select max(Year) from US_GeoPolitics.Election)
order by e.Electorals desc;

#19 - Which presidents were born in states that have more than 5 neighboring states?

select p.Firstname, p.Lastname, st.Name as state_name, count(ns.NeighborID) as num_neighbors
from US_GeoPolitics.President p
join US_GeoPolitics.StateTerritory st on p.State_born_in = st.StateID
join US_GeoPolitics.NeighboringState ns on st.StateID = ns.StateID
group by p.PresidentNo, st.Name
having count(ns.NeighborID) > 5;

#20 - List the names of states and their corresponding time zones.

select st.Name as state_name, tz.Time_zone
from US_GeoPolitics.StateTerritory st
join US_GeoPolitics.StateTerritory_timezone stz on st.StateID = stz.StateID
join US_GeoPolitics.time_zone tz on stz.Time_zoneID = tz.Time_zoneID;



#10 Hard Questions

#21 - Calculate the total land area of states in each continent, partitioned by continent.

select c.Continent_name, st.StateID, st.Land_area, 
       sum(st.Land_area) over (partition by c.Continent_name) as total_land_area
from US_GeoPolitics.Continent c
join US_GeoPolitics.StateTerritory st on c.ContinentCode = st.ContinentCode;

#22 - Determine which presidents were born in states that border more than 3 other states.

select p.Firstname, p.Lastname, st.Name as state_name, count(ns.NeighborID) as num_neighbors
from US_GeoPolitics.President p
join US_GeoPolitics.StateTerritory st on p.State_born_in = st.StateID
join US_GeoPolitics.NeighboringState ns on st.StateID = ns.StateID
group by p.PresidentNo, st.Name
having count(ns.NeighborID) > 3;

#23 - Find the average population of cities within states, grouped by their oceans.

select o.Ocean_name, st.Name as state_name, avg(ci.Population) as avg_city_population
from US_GeoPolitics.Ocean o
join US_GeoPolitics.StateTerritory st on o.OceanID = st.OceanID
join US_GeoPolitics.City ci on st.StateID = ci.StateID
group by o.Ocean_name, st.Name;

#24 - Determine the average number of counties for states in each continent with a coastline.

select c.Continent_name, avg(st.Num_counties) as avg_num_counties
from US_GeoPolitics.Continent c
join US_GeoPolitics.StateTerritory st on c.ContinentCode = st.ContinentCode
where st.Coastal_miles > 0
group by c.Continent_name;

#25 - Which states have the most electoral votes and the longest rivers?

select st.Name as state_name, max(e.Electorals) as max_electorals, max(r.Length) as longest_river
from US_GeoPolitics.StateTerritory st
join US_GeoPolitics.Election e on st.StateID = e.StateID
join US_GeoPolitics.River_Passes rp on st.StateID = rp.StateID
join US_GeoPolitics.River r on rp.RiverID = r.RiverID
group by st.Name
order by max_electorals desc, longest_river desc;

#26 - Calculate the number of cities in each state that have incorporated before the year 1900.

select st.Name as state_name, count(ci.CityCode) as num_old_cities
from US_GeoPolitics.StateTerritory st
join US_GeoPolitics.City ci on st.StateID = ci.StateID
where ci.Incorporated < 1900
group by st.Name;

#27 - Find the presidents who were born in the state with the highest point in each continent.

select p.Firstname, p.Lastname, st.Name as state_name, c.Continent_name
from US_GeoPolitics.President p
join US_GeoPolitics.StateTerritory st on p.State_born_in = st.StateID
join US_GeoPolitics.Continent c on st.ContinentCode = c.ContinentCode
where st.Highest_point = (select max(st2.Highest_point)
                          from US_GeoPolitics.StateTerritory st2
                          where st2.ContinentCode = c.ContinentCode)
group by p.Firstname, p.Lastname, st.Name, c.Continent_name;

#28 - Identify the states that border the most rivers.

select st.Name as state_name, count(rp.RiverID) as num_rivers
from US_GeoPolitics.StateTerritory st
join US_GeoPolitics.River_Passes rp on st.StateID = rp.StateID
group by st.Name
order by num_rivers desc;

#29 - Calculate the total land area of states in each continent that have more than 10 counties.

select c.Continent_name, st.Name as state_name, sum(st.Land_area) as total_land_area
from US_GeoPolitics.Continent c
join US_GeoPolitics.StateTerritory st on c.ContinentCode = st.ContinentCode
where st.Num_counties > 10
group by c.Continent_name, st.Name;

#30 - Find the top 3 most shared rivers by states that have a coastline.

select r.RiverName, count(rp.StateID) as num_states
from US_GeoPolitics.River r
join US_GeoPolitics.River_Passes rp on r.RiverID = rp.RiverID
join US_GeoPolitics.StateTerritory st on rp.StateID = st.StateID
where st.Coastal_miles > 0
group by r.RiverName
order by num_states desc
limit 3;
