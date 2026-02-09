use election;
-- 1. Show each party's full name in the election table.

select distinct party from election;

select year_, stateID, case when party = 'R' then 'Republican'
							when party = 'D' then 'Democrat'
                            else 'Independent'
                            end as Party
from election;

# 2. How many states voted for the Democrat candiate in the 2020 election?

select count(*) as DemVotes
from election
where year_ = 2020 and party = 'D';

select sum(case when party = 'D' then 1 else 0 end) as DemVotes
from election
where year_ = 2020;

# 3. Which states have not voted for any Democrat candidate since 1980 (inclusive)?

select distinct stateID
from election
where stateID not in
(select distinct stateID 
from election 
where year_ >= 1980 and party = 'D');

# Using Case

select stateID
from 
	(select stateID, sum(case when party = 'D' then 1 else 0 end) as times_dem
	from election
	where year_ >= 1980
	group by stateID) d
where times_dem = 0;

select stateID, sum(case when party = 'D' then 1 else 0 end) as times_dem
from election
where year_ >= 1980
group by stateID
having times_dem = 0;

use world;
# 4. Sort the regions by their population.

select region, RegionPopulation
from(
select region, format(sum(population),0) as RegionPopulation,
						sum(population) as RegPopulation
from country
group by Region
order by RegPopulation desc) t;

# 5. Rank countries in each region by their population.

select Name, Region, Population,
			rank() over (partition by region order by population desc) as R
from country
order by Region;

# 6. Which countries are the most populous in each region?

#1  population of each countries and their region
#2 find max population in eaach region

select Region, Name, Population
from country;

select t.region, t.MAXPopulation, c.Name
from
(select region, max(population) as MAXPopulation
from country
group by region) t
join country c on t.MAXPopulation = c.Population
order by region;

# 7. Which countries are the least populated in each region?
# 8. Rank countries by the percentage of their population that live in their largest cities.

select *, rank () over (order by MegaCityPopRatio desc) UrbanPopRank
from (
select code, c.Name, sum(y.population) / c.population as MegaCityPopRatio
from country c
join city y on c.code = y.countrycode
group by code
order by MegaCityPopRatio desc) t;

# 9. In how many countries is English spoken? (easy question example for exam)

	select count(*) as CountriesSpeakEnglish
    from countrylanguage
    where language = 'English';

# 10. In how many countries is English an official language?

	select count(*)
    from countrylanguage
    where Language = 'English' and IsOfficial = 'T';

# 11. What is the total population of countries in which English is an official language? (intermediate/hard)

select format(sum(population),0) as Overall_Eng_Pop
from countrylanguage cl
join country c
on cl.countrycode = c.code
where language = 'English' and IsOfficial = 'T';

# 12. Rank the languages of the world by the total number of speakers. (hard)

#1 - total number of speakers for each language
#2 - rank them

select Continent, language, format(sum(population*percentage/100),0) as TotalSpeakers 
			, rank () over (partition by continent order by sum(population*percentage/100) desc) as Rank_
from countrylanguage cl
join country c on cl.countrycode = c.code
group by continent, language;


select language, format(sum(totalspeakers),0) as totalspeakers,
rank () over (order by sum(totalspeakers) desc) worldrank
from
(
select language, name, percentage/100 * population as totalspeakers,
				rank () over (order by percentage/100 * population desc) as rank_
from country c
join countrylanguage cl
on c.code = cl.countrycode) t 
group by language;
