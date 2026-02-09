use world;
#1. Create a list of country names together with their official languages.

select Name, Language
from country
inner join countrylanguage
on code = countrycode
where IsOfficial = 'T'
order by name;

#2. Show each country's name and its large cities.

select Name,
from country
join city ci
on co.Name = ci.Name;

select co.Name as Country, Code, ci.Name, CountryCode
from country
join city ci
on co.Name = ci.Name;

#3. Order countries by the number of languages spoken in them.

select Name, Language
from country
inner join countrylanguage
on code = countrycode
where IsOfficial = 'T'or 'F'
order by name;

#4. Which states swang between the 2016 and 2020 elections?

select e16.stateID as state16, e16.party, e20.stateID, e20.party
from election e16
join election e20
on e16.stateID = e20.stateID
where e16.year_ = 2016 
	and e20.year_ = 2020 and e16.party <> e20.party;
