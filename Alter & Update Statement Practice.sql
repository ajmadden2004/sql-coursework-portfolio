create database Register;
use Register;

create table Student
(StudentID int not null primary key auto_increment,
firstname varchar(50) not null,
lastname varchar(75) not null,
address varchar(100),
city varchar(30),
state char(2),
zipcode char(5)
);

insert into student(firstname, lastname, address, city, state, zipcode) value
                           ('Francois', 'Froehly', '300 University Place', 'Dayton', 'OH', '45469');
                           
 # the next insertion will fail. Why?                          
insert into student values (1, 'Jackson', 'Polgar', '200 West St.', 'Logan', 'OH', '46300'),
						   (2, 'Judith', 'Hillary', '125 Michigan Ave.', 'Chicago', 'IL', '67500');
                           
insert into student values (2, 'Jackson', 'Polgar', '200 West St.', 'Logan', 'OH', '46300'),
						   (3, 'Judith', 'Hillary', '125 Michigan Ave.', 'Chicago', 'IL', '67500');
                           

alter table student rename applicant;

alter table applicant
	modify column firstname varchar(30);

alter table applicant 
	add column dateofbirth date after lastname;
    
update applicant 
	set dateofbirth = '2003-06-22' where firstname = 'Jackson' and lastname = 'Polgar';

update applicant 
	set dateofbirth = '2002-03-08' where firstname = 'Judith' and lastname = 'Hillary';
    
delete from applicant where studentID = 1;

delete from applicant;

drop table applicant;

drop database register;