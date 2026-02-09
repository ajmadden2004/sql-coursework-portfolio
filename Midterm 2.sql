# Ally Madden

# Question 1

drop schema healthcare;
create schema healthcare;
use healthcare;

create table Patient
(PatientID int,
FirstName varchar(45) NOT NULL,
LastName varchar(45) NOT NULL,
DoB date NOT NULL,
Address varchar(45) NOT NULL,
City varchar(45) NOT NULL,
State char(2) NOT NULL,
primary key (PatientID)
);

create table Visit
(VisitCode int,
AdmissionDtTm datetime NOT NULL,
DischargeDtTm datetime,
BedNo smallint,
Patient_PatientID int NOT NULL,
primary key (VisitCode),
foreign key (Patient_PatientID) references Patient(PatientID)
);

create table Procedures
(ProcedureCode int,
cost decimal(5,2) NOT NULL,
Visit_VisitCode int,
primary key (ProcedureCode),
foreign key (Visit_VisitCode) references Visit(VisitCode)
);

#update the cost data type to decimal(7,2)

update Procedures
set data type = decimal(7,2) where = 'cost';

# add visitType column to the visit table

alter table Visit 
add 'visitType';


Insert into Patient values ('1', 'Jane', 'Doe', '1994-10-22', '123 Stonemill Lane', 'Dayton', 'OH'),
							('2', 'John', 'Smith', '1988-06-27', '345 Irving Avenue', 'Dayton', 'OH'),
                            ('3', 'Betty', 'Lane', '1997-01-03', '678 L Street', 'Dayton', 'OH');
                            
Insert into Visit values ('1', '2022-09-04 09:45:52', '2022-09-04 16:21:04', '1', '1'),
							('2', '2022-09-04 09:48:19', '2022-09-04 14:56:11', '2', '2'),
                            ('3', '2022-09-04 09:57:41', '2022-09-04 15:20:33', '3', '3');

Insert into Procedures values ('1', '179.34', '1'),
								('2', '52.87', '2'),
								('3', '99.16', '3');
                                


# Question 2 
use iowasales;

select DayNameofWeek, sum(SalesUSD) as dollarvalue
from sales
group by DayNameofWeek
order by dollarvalue desc;

# Question 3
use iowasales;

select v.VendorID, v.VendorName, count(StoreID) as numStores
from vendor v
join storehasvendors shv on v.VendorID = shv.VendorID
group by v.VendorID, v.VendorName
order by numStores desc
limit 10;

# Question 4
use iowasales;

#keep all the transactions whos sales are greater than the avergae sale sof all countries

select avg(SalesUSD) as AvgSales
from sales;

select sa.InvoiceID, sa.TransactionDate, sa.SalesUSD
from sales sa
join store s on sa.StoreID = s.StoreID
where s.StoreCounty = 'Cedar';

# Question 5      
use iowasales; 

#show top 3 highest quanitty sold or each weekday

select p.ProductID, p.ProductName, sa.DayNameofWeek, sum(QuantitySold) as QtySold
from product p
join sales sa on p.ProductID = sa.ProductID
group by p.ProductID, p.ProductName, sa.DayNameofWeek
order by DayNameofWeek, QtySold desc;