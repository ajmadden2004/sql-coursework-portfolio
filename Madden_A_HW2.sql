-- Ally Madden

CREATE DATABASE CourseRegistration;

USE CourseRegistration;


CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    firstName VARCHAR(45) NOT NULL,
    lastName VARCHAR(45) NOT NULL
);

CREATE TABLE Department (
    DepartmentCode INT PRIMARY KEY,
    Department_name VARCHAR(45) NOT NULL
);

CREATE TABLE Program (
    ProgramCode CHAR(3) PRIMARY KEY,
    Program_name VARCHAR(45) NOT NULL,
    DepartmentCode INT NOT NULL,
    FOREIGN KEY (DepartmentCode) REFERENCES Department(DepartmentCode)
);
    
CREATE TABLE Course (
    CourseNo INT PRIMARY KEY,
    title VARCHAR(45) NOT NULL,
    credit_hours INT NOT NULL,
    ProgramCode CHAR(3) NOT NULL,
    FOREIGN KEY (ProgramCode) REFERENCES Program(ProgramCode)
);

CREATE TABLE Prerequisite ( 
    CourseNo INT,
    Prerequisite_CourseNo INT,
    PRIMARY KEY (CourseNo, Prerequisite_CourseNo),
    FOREIGN KEY (CourseNo) REFERENCES Course(CourseNo),
    FOREIGN KEY (Prerequisite_CourseNo) REFERENCES Course(CourseNo)
);

CREATE TABLE Language (
    LanguageCode INT PRIMARY KEY,
    Language_name VARCHAR(45) NOT NULL,
    StudentID INT NOT NULL,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
);

CREATE TABLE Registration (
    StudentID INT,
    CourseNo INT,
    Semester INT,
    Year INT,
    Grade CHAR(1) NOT NULL,
    PRIMARY KEY (StudentID, CourseNo, Semester, Year),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseNo) REFERENCES Course(CourseNo)
);


-- Insert data into Department table
INSERT INTO Department (DepartmentCode, Department_name) VALUES
(1, 'Business'),
(2, 'Management Information Systems'),
(3, 'Computer Science'),
(4, 'Mathematics'),
(5, 'Operations and Supply Chain Management'),
(6, 'Business Analytics'),
(7, 'Human Resources'),
(8, 'Marketing'),
(9, 'Finance'),
(10, 'Economics');

-- Insert data into Program table
INSERT INTO Program (ProgramCode, Program_name, DepartmentCode) VALUES
('BUS', 'Business', 1),
('MIS', 'Management Information Systems', 2),
('CSC', 'Computer Science', 3),
('MAT', 'Mathematics', 4),
('OSM', 'Operations and Supply Chain Management', 5),
('BAN', 'Business Analytics', 6),
('HRM', 'Human Resources', 7),
('MKT', 'Marketing', 8),
('FIN', 'Finance', 9),
('ECO', 'Economics', 10);

-- Insert data into Student table
INSERT INTO Student (StudentID, firstName, lastName) VALUES
(1, 'John', 'Doe'),
(2, 'Jane', 'Smith'),
(3, 'Jim', 'Brown'),
(4, 'Jake', 'Wilson'),
(5, 'Jill', 'Johnson'),
(6, 'Jerry', 'Davis'),
(7, 'Jessica', 'Taylor'),
(8, 'Jack', 'Martinez'),
(9, 'Judy', 'Anderson'),
(10, 'James', 'Thomas');

-- Insert data into Course table
INSERT INTO Course (CourseNo, title, credit_hours, ProgramCode) VALUES
(1, 'Introduction to Business', 3, 'BUS'),
(2, 'Management Information Systems', 3, 'MIS'),
(3, 'Data Structures', 3, 'CSC'),
(4, 'Calculus I', 4, 'MAT'),
(5, 'Operations Management', 3, 'OSM'),
(6, 'Business Analytics', 3, 'BAN'),
(7, 'Human Resource Management', 3, 'HRM'),
(8, 'Marketing Principles', 3, 'MKT'),
(9, 'Financial Accounting', 3, 'FIN'),
(10, 'Microeconomics', 3, 'ECO');

-- Insert data into Prerequisite table
INSERT INTO Prerequisite (CourseNo, Prerequisite_CourseNo) VALUES
(2, 1),  -- Management Information Systems requires Introduction to Business
(3, 1),  -- Data Structures requires Introduction to Business
(3, 2),  -- Data Structures also requires Management Information Systems
(5, 1),  -- Operations Management requires Introduction to Business
(6, 2),  -- Business Analytics requires Management Information Systems
(6, 3),  -- Business Analytics also requires Data Structures
(7, 1),  -- Human Resource Management requires Introduction to Business
(8, 1),  -- Marketing Principles requires Introduction to Business
(9, 1),  -- Financial Accounting requires Introduction to Business
(10, 9); -- Microeconomics requires Financial Accounting

-- Insert data into Language table
INSERT INTO Language (LanguageCode, Language_name, StudentID) VALUES
(1, 'English', 1),
(2, 'Spanish', 2),
(3, 'French', 3),
(4, 'German', 4),
(5, 'Chinese', 5),
(6, 'Japanese', 6),
(7, 'Italian', 7),
(8, 'Portuguese', 8),
(9, 'Russian', 9),
(10, 'Korean', 10);

-- Insert data into Registration table
INSERT INTO Registration (StudentID, CourseNo, Semester, Year, Grade) VALUES
(1, 1, 1, 2023, 'A'),
(2, 2, 1, 2023, 'B'),
(3, 3, 1, 2023, 'C'),
(4, 4, 1, 2023, 'B'),
(5, 5, 1, 2023, 'A'),
(6, 6, 1, 2023, 'A'),
(7, 7, 1, 2023, 'B'),
(8, 8, 1, 2023, 'C'),
(9, 9, 1, 2023, 'A'),
(10, 10, 1, 2023, 'B');
