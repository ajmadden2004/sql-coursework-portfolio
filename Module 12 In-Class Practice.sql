use world;
# 1. List all country names where English is an official language.

select Name
from country c
join countrylanguage cl
on c.Code = cl.CountryCode
where language = 'English' and IsOfficial = 'T';

-- Outer Join & Recursive Join
# 2. Which countries or territories do not have language data in this database? 

select Code, Name
from country
where code not in (select distinct countryCode from countrylanguage);

select * from
    (select code, name, language
    from country c
    left join countrylanguage cl
    on c.Code = cl.CountryCode) t
where language is null
order by language;

-- Bonus
# 3. List country names and all their official languages where English is an official language.
#a) step 1

select c.Name, cl.Language
from country c
join countrylanguage cl
on c.Code = cl.CountryCode
where c.Code in (
    select CountryCode
    from countrylanguage
    where Language = 'English' and IsOfficial = 'T'
) and cl.IsOfficial = 'T';


use software_co;
# 4. Return the name of each employee and their mentors.

select emp.EmployeeID, emp.FName, emp.LName, 'is mentored by' as '', mentor.EmployeeID, mentor.FName, mentor.LName
from employee emp
join mentorship m
on emp.EmployeeID = m.MenteeID
join employee mentor
on m.MentorID = mentor.EmployeeID;

