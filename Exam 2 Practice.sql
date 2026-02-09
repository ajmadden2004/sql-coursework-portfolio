# How to create primary and foreign keys/database

create schema library;
use library;

create table authors
(authorID int primary key,
authorname varchar(30)
);

create table books
(bookID int,
title varchar(50),
authorID int,
publicationdate date,
genre varchar(30),
primary key (bookID),
foreign key (authorID) references authors(authorID)
);

insert into authors values ('001', 'Colleen Hoover');

insert into books value ('01', 'It Ends With Us', '001', '02-10-21', 'Romance');

update books
set genre = 'Comedy' where bookID = '01';










create schema college;
use college;

# have to create parent table first before any other tables
create table advisor 
(AdvisorID int primary key,
fname varchar(30),
lname varchar(50),
dob date,
date_of_hire date
);

create table student
(StudentNo int,
stu_fname varchar(30),
stu_lname varchar(50),
dob date,
email varchar(30),
advisorNo int,
primary key (StudentNo),
foreign key (advisorNo) references Advisor(AdvisorID)
);

use iowasales;

#1 - Show each store's full name in the Store table.

select StoreName
from store;

#2 - How many products are in each category?

select c.CategoryName, count(ProductID) as NumOfProducts
from category c
join product p on p.CategoryID = c.CategoryID
group by CategoryName;

#3 - Which stores have sold a specific product (e.g., ProductID = 34995)?

# list store names 
#filter them based on which stores have sold product 34995

select s.StoreName, s.StoreCity, s.StoreCounty
from store s
join sales sa on s.StoreID = sa.StoreID
where sa.ProductID = 34995;

#4 - Rank stores by their total sales in USD.

#find stores and their total sales
#rank by total sales

select s.StoreName, format(sum(SalesUSD), 2) as SalesUSD, rank () over (order by sum(SalesUSD) desc) as rank_
from store s
join sales sa on s.StoreID = sa.StoreID
group by StoreName;

#5 - List vendors providing to each store.

select v.VendorName, s.StoreName
from vendor v
join storehasvendors shv on shv.VendorID = v.VendorID
join store s on s.StoreID = shv.StoreID
order by s.StoreName;

#6 - Rank products by their retail price.

#list products and their retail price
#rank products by price

select ProductName, BtlRetailPrice, rank () over (order by BtlRetailPrice desc) as rank_
from product;

#7 - Find the store that sold the highest quantity of products.

#list stores and number of products sold
#find the highest quanity sold

select s.StoreName, sum(sa.QuantitySold) as QuantitySold
from store s
join sales sa on sa.StoreID = s.StoreID
group by StoreName
order by QuantitySold desc
limit 1;

#8 - Total sales in USD per county.

select s.StoreCounty, format(sum(SalesUSD), 2) as TotalSales
from store s
join sales sa on sa.StoreID = s.StoreID
group by s.StoreCounty;

#9 - List all products in a specific category (e.g., CategoryID = 1).

select p.ProductName, c.CategoryID, c.CategoryName
from product p
join category c on c.CategoryID = p.CategoryID
where c.CategoryID = 1022100;

#10 - Find the most popular products based on the quantity sold.

# product and qautntiy sold
# sort by highest qauntity sold

select p.ProductName, format(sum(QuantitySold), 0) as TotalSold
from product p
join sales s on p.ProductID = s.ProductID
group by p.ProductName
order by sum(QuantitySold) desc;

#11 - Calculate the total volume sold (in liters) by each store.

# list all stores
# find volume sold for each store

select s.StoreName, format(sum(VolumeSoldL), 2) as TotalVolumeSold
from store s
join sales sa on s.StoreID = sa.StoreID
group by s.StoreName
order by sum(VolumeSoldL) desc;

#12 - Total number of vendors each store works with.

#list stores
#count vendors for each store

select s.StoreName, count(VendorID) as TotalVendors
from store s
join storehasvendors shv on s.StoreID = shv.StoreID
group by s.StoreName;
