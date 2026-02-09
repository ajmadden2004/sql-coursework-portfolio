# Ally Madden

CREATE DATABASE GolfTournament;

USE GolfTournament;

-- School
CREATE TABLE School (
    school_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- Team
CREATE TABLE Team (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    school_id INT,
    name VARCHAR(100) NOT NULL,
    FOREIGN KEY (school_id) REFERENCES School(school_id)
);

-- Player
CREATE TABLE Player (
    player_id INT PRIMARY KEY AUTO_INCREMENT,
    team_id INT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    year VARCHAR(50) NOT NULL,
    FOREIGN KEY (team_id) REFERENCES Team(team_id)
);

-- Course
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- Course Setup
CREATE TABLE CourseSetup (
    setup_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    sex VARCHAR(50),
    tee_name VARCHAR(50),
    yardage INT,
    slope INT,
    rating FLOAT,
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Hole
CREATE TABLE Hole (
    hole_id INT PRIMARY KEY AUTO_INCREMENT,
    setup_id INT,
    hole_number INT,
    par INT,
    yardage INT,
    FOREIGN KEY (setup_id) REFERENCES CourseSetup(setup_id)
);

-- Event
CREATE TABLE Event (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    school_id INT,
    name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (school_id) REFERENCES School(school_id)
);

-- Round
CREATE TABLE Round (
    round_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    setup_id INT,
    event_id INT,
    score INT,
    par INT,         	
    fairways_hit INT,      
    total_fairways INT,    
    GIR INT,               
    putts INT,             
    scrambling FLOAT,      
    FOREIGN KEY (player_id) REFERENCES Player(player_id),
    FOREIGN KEY (setup_id) REFERENCES CourseSetup(setup_id),
    FOREIGN KEY (event_id) REFERENCES Event(event_id)
);

-- Insert values into School
INSERT INTO School (school_id, name, location) VALUES
(1, 'Harvard University', 'Cambridge, MA'),
(2, 'Stanford University', 'Stanford, CA'),
(3, 'University of California, Berkeley', 'Berkeley, CA'),
(4, 'Massachusetts Institute of Technology', 'Cambridge, MA'),
(5, 'University of Michigan', 'Ann Arbor, MI'),
(6, 'Princeton University', 'Princeton, NJ'),
(7, 'Yale University', 'New Haven, CT'),
(8, 'Columbia University', 'New York, NY'),
(9, 'University of Chicago', 'Chicago, IL'),
(10, 'University of Texas, Austin', 'Austin, TX');

-- Insert values into Team
INSERT INTO Team (team_id, school_id, name) VALUES
(1, 1, 'Harvard Crimson'),
(2, 2, 'Stanford Cardinal'),
(3, 3, 'Cal Golden Bears'),
(4, 4, 'MIT Engineers'),
(5, 5, 'Michigan Wolverines'),
(6, 6, 'Princeton Tigers'),
(7, 7, 'Yale Bulldogs'),
(8, 8, 'Columbia Lions'),
(9, 9, 'Chicago Maroons'),
(10, 10, 'Texas Longhorns');

-- Insert values into Player (5 players per team)
INSERT INTO Player (player_id, team_id, first_name, last_name, year) VALUES
(1, 1, 'Emily', 'Davis', 'Senior'),
(2, 1, 'Sophia', 'Brown', 'Junior'),
(3, 1, 'Olivia', 'Wilson', 'Sophomore'),
(4, 1, 'Jessica', 'Taylor', 'Freshman'),
(5, 1, 'Mia', 'Anderson', 'Senior'),
(6, 2, 'Ava', 'Martinez', 'Junior'),
(7, 2, 'Isabella', 'Smith', 'Sophomore'),
(8, 2, 'Ella', 'Johnson', 'Freshman'),
(9, 2, 'Amelia', 'Thomas', 'Senior'),
(10, 2, 'Charlotte', 'Davis', 'Junior'),
(11, 3, 'Harper', 'Moore', 'Sophomore'),
(12, 3, 'Abigail', 'Taylor', 'Freshman'),
(13, 3, 'Emily', 'Martinez', 'Senior'),
(14, 3, 'Ella', 'Brown', 'Junior'),
(15, 3, 'Sophia', 'Anderson', 'Sophomore'),
(16, 4, 'Olivia', 'Wilson', 'Freshman'),
(17, 4, 'Jessica', 'Thomas', 'Senior'),
(18, 4, 'Mia', 'Davis', 'Junior'),
(19, 4, 'Ava', 'Martinez', 'Sophomore'),
(20, 4, 'Isabella', 'Smith', 'Freshman'),
(21, 5, 'Emily', 'Johnson', 'Senior'),
(22, 5, 'Sophia', 'Taylor', 'Junior'),
(23, 5, 'Olivia', 'Anderson', 'Sophomore'),
(24, 5, 'Jessica', 'Moore', 'Freshman'),
(25, 5, 'Mia', 'Martinez', 'Senior'),
(26, 6, 'Ava', 'Brown', 'Junior'),
(27, 6, 'Isabella', 'Wilson', 'Sophomore'),
(28, 6, 'Ella', 'Smith', 'Freshman'),
(29, 6, 'Amelia', 'Johnson', 'Senior'),
(30, 6, 'Charlotte', 'Davis', 'Junior'),
(31, 7, 'Harper', 'Moore', 'Sophomore'),
(32, 7, 'Abigail', 'Taylor', 'Freshman'),
(33, 7, 'Emily', 'Martinez', 'Senior'),
(34, 7, 'Ella', 'Brown', 'Junior'),
(35, 7, 'Sophia', 'Anderson', 'Sophomore'),
(36, 8, 'Olivia', 'Wilson', 'Freshman'),
(37, 8, 'Jessica', 'Thomas', 'Senior'),
(38, 8, 'Mia', 'Davis', 'Junior'),
(39, 8, 'Ava', 'Martinez', 'Sophomore'),
(40, 8, 'Isabella', 'Smith', 'Freshman'),
(41, 9, 'Emily', 'Johnson', 'Senior'),
(42, 9, 'Sophia', 'Taylor', 'Junior'),
(43, 9, 'Olivia', 'Anderson', 'Sophomore'),
(44, 9, 'Jessica', 'Moore', 'Freshman'),
(45, 9, 'Mia', 'Martinez', 'Senior'),
(46, 10, 'Ava', 'Brown', 'Junior'),
(47, 10, 'Isabella', 'Wilson', 'Sophomore'),
(48, 10, 'Ella', 'Smith', 'Freshman'),
(49, 10, 'Amelia', 'Johnson', 'Senior'),
(50, 10, 'Charlotte', 'Davis', 'Junior');

-- Insert values into Course
INSERT INTO Course (course_id, name, location) VALUES
(1, 'Pebble Beach Golf Links', 'Pebble Beach, CA'),
(2, 'Augusta National Golf Club', 'Augusta, GA'),
(3, 'St Andrews Links', 'St Andrews, Scotland'),
(4, 'Royal County Down Golf Club', 'Newcastle, Northern Ireland'),
(5, 'Pinehurst Resort', 'Pinehurst, NC'),
(6, 'Shinnecock Hills Golf Club', 'Southampton, NY'),
(7, 'Oakmont Country Club', 'Oakmont, PA'),
(8, 'Cypress Point Club', 'Pebble Beach, CA'),
(9, 'Muirfield', 'Gullane, Scotland'),
(10, 'Royal Melbourne Golf Club', 'Black Rock, Australia');

-- Insert values into CourseSetup
INSERT INTO CourseSetup (setup_id, course_id, sex, tee_name, yardage, slope, rating) VALUES
(1, 1, 'Female', 'Championship', 6200, 135, 72.5),
(2, 2, 'Female', 'Member', 5800, 130, 70.0),
(3, 3, 'Female', 'Pro', 6400, 138, 73.0),
(4, 4, 'Female', 'Championship', 6000, 132, 71.5),
(5, 5, 'Female', 'Member', 5900, 131, 71.0),
(6, 6, 'Female', 'Pro', 6100, 134, 71.8),
(7, 7, 'Female', 'Open', 6300, 137, 72.3),
(8, 8, 'Female', 'Open', 6000, 133, 71.2),
(9, 9, 'Female', 'Amateur', 6100, 132, 71.0),
(10, 10, 'Female', 'Amateur', 5700, 129, 69.5);

-- Insert values into Hole (18 holes for setup_id 1 to 10)
INSERT INTO Hole (hole_id, setup_id, hole_number, par, yardage) VALUES
(1, 1, 1, 4, 350),
(2, 1, 2, 4, 320),
(3, 1, 3, 5, 470),
(4, 1, 4, 4, 400),
(5, 1, 5, 3, 270),
(6, 1, 6, 4, 380),
(7, 1, 7, 4, 350),
(8, 1, 8, 5, 530),
(9, 1, 9, 3, 290),
(10, 1, 10, 4, 400),
(11, 1, 11, 4, 340),
(12, 1, 12, 3, 150),
(13, 1, 13, 5, 500),
(14, 1, 14, 4, 420),
(15, 1, 15, 3, 160),
(16, 1, 16, 4, 360),
(17, 1, 17, 5, 510),
(18, 1, 18, 4, 380),
(19, 2, 1, 4, 340),
(20, 2, 2, 4, 310),
(21, 2, 3, 5, 450),
(22, 2, 4, 4, 390),
(23, 2, 5, 3, 260),
(24, 2, 6, 4, 370),
(25, 2, 7, 4, 340),
(26, 2, 8, 5, 520),
(27, 2, 9, 3, 280),
(28, 2, 10, 4, 390),
(29, 2, 11, 4, 330),
(30, 2, 12, 3, 140),
(31, 2, 13, 5, 490),
(32, 2, 14, 4, 410),
(33, 2, 15, 3, 150),
(34, 2, 16, 4, 350),
(35, 2, 17, 5, 500),
(36, 2, 18, 4, 370),
(37, 3, 1, 4, 355),
(38, 3, 2, 4, 325),
(39, 3, 3, 5, 475),
(40, 3, 4, 4, 405),
(41, 3, 5, 3, 275),
(42, 3, 6, 4, 385),
(43, 3, 7, 4, 355),
(44, 3, 8, 5, 535),
(45, 3, 9, 3, 295),
(46, 3, 10, 4, 405),
(47, 3, 11, 4, 345),
(48, 3, 12, 3, 155),
(49, 3, 13, 5, 505),
(50, 3, 14, 4, 425),
(51, 3, 15, 3, 165),
(52, 3, 16, 4, 365),
(53, 3, 17, 5, 515),
(54, 3, 18, 4, 385),
(55, 4, 1, 4, 360),
(56, 4, 2, 4, 330),
(57, 4, 3, 5, 485),
(58, 4, 4, 4, 410),
(59, 4, 5, 3, 280),
(60, 4, 6, 4, 390),
(61, 4, 7, 4, 360),
(62, 4, 8, 5, 550),
(63, 4, 9, 3, 300),
(64, 4, 10, 4, 410),
(65, 4, 11, 4, 350),
(66, 4, 12, 3, 160),
(67, 4, 13, 5, 520),
(68, 4, 14, 4, 430),
(69, 4, 15, 3, 170),
(70, 4, 16, 4, 370),
(71, 4, 17, 5, 520),
(72, 4, 18, 4, 390),
(73, 5, 1, 4, 350),
(74, 5, 2, 4, 320),
(75, 5, 3, 5, 470),
(76, 5, 4, 4, 400),
(77, 5, 5, 3, 270),
(78, 5, 6, 4, 380),
(79, 5, 7, 4, 350),
(80, 5, 8, 5, 530),
(81, 5, 9, 3, 290),
(82, 5, 10, 4, 400),
(83, 5, 11, 4, 340),
(84, 5, 12, 3, 150),
(85, 5, 13, 5, 500),
(86, 5, 14, 4, 420),
(87, 5, 15, 3, 160),
(88, 5, 16, 4, 360),
(89, 5, 17, 5, 510),
(90, 5, 18, 4, 380),
(91, 6, 1, 4, 355),
(92, 6, 2, 4, 325),
(93, 6, 3, 5, 475),
(94, 6, 4, 4, 405),
(95, 6, 5, 3, 275),
(96, 6, 6, 4, 385),
(97, 6, 7, 4, 355),
(98, 6, 8, 5, 535),
(99, 6, 9, 3, 295),
(100, 6, 10, 4, 405),
(101, 6, 11, 4, 345),
(102, 6, 12, 3, 155),
(103, 6, 13, 5, 505),
(104, 6, 14, 4, 425),
(105, 6, 15, 3, 165),
(106, 6, 16, 4, 365),
(107, 6, 17, 5, 515),
(108, 6, 18, 4, 385),
(109, 7, 1, 4, 360),
(110, 7, 2, 4, 330),
(111, 7, 3, 5, 480),
(112, 7, 4, 4, 410),
(113, 7, 5, 3, 280),
(114, 7, 6, 4, 390),
(115, 7, 7, 4, 360),
(116, 7, 8, 5, 550),
(117, 7, 9, 3, 300),
(118, 7, 10, 4, 410),
(119, 7, 11, 4, 350),
(120, 7, 12, 3, 160),
(121, 7, 13, 5, 520),
(122, 7, 14, 4, 430),
(123, 7, 15, 3, 170),
(124, 7, 16, 4, 370),
(125, 7, 17, 5, 520),
(126, 7, 18, 4, 390),
(127, 8, 1, 4, 365),
(128, 8, 2, 4, 335),
(129, 8, 3, 5, 485),
(130, 8, 4, 4, 415),
(131, 8, 5, 3, 285),
(132, 8, 6, 4, 395),
(133, 8, 7, 4, 365),
(134, 8, 8, 5, 555),
(135, 8, 9, 3, 305),
(136, 8, 10, 4, 415),
(137, 8, 11, 4, 355),
(138, 8, 12, 3, 165),
(139, 8, 13, 5, 525),
(140, 8, 14, 4, 435),
(141, 8, 15, 3, 175),
(142, 8, 16, 4, 375),
(143, 8, 17, 5, 525),
(144, 8, 18, 4, 395),
(145, 9, 1, 4, 370),
(146, 9, 2, 4, 340),
(147, 9, 3, 5, 490),
(148, 9, 4, 4, 420),
(149, 9, 5, 3, 290),
(150, 9, 6, 4, 400),
(151, 9, 7, 4, 370),
(152, 9, 8, 5, 560),
(153, 9, 9, 3, 310),
(154, 9, 10, 4, 420),
(155, 9, 11, 4, 360),
(156, 9, 12, 3, 170),
(157, 9, 13, 5, 530),
(158, 9, 14, 4, 440),
(159, 9, 15, 3, 180),
(160, 9, 16, 4, 380),
(161, 9, 17, 5, 530),
(162, 9, 18, 4, 400),
(163, 10, 1, 4, 375),
(164, 10, 2, 4, 345),
(165, 10, 3, 5, 495),
(166, 10, 4, 4, 425),
(167, 10, 5, 3, 295),
(168, 10, 6, 4, 405),
(169, 10, 7, 4, 375),
(170, 10, 8, 5, 565),
(171, 10, 9, 3, 315),
(172, 10, 10, 4, 425),
(173, 10, 11, 4, 365),
(174, 10, 12, 3, 175),
(175, 10, 13, 5, 535),
(176, 10, 14, 4, 445),
(177, 10, 15, 3, 185),
(178, 10, 16, 4, 385),
(179, 10, 17, 5, 535),
(180, 10, 18, 4, 405);

-- Insert values into Event
INSERT INTO Event (event_id, school_id, name, start_date, end_date) VALUES
(1, 1, 'Harvard Invitational', '2023-04-06', '2023-04-09'),
(2, 2, 'Stanford Classic', '2023-06-15', '2023-06-18'),
(3, 3, 'Cal Open', '2023-07-20', '2023-07-23'),
(4, 4, 'MIT Championship', '2023-05-18', '2023-05-21'),
(5, 5, 'Michigan Cup', '2023-09-25', '2023-10-01'),
(6, 6, 'Princeton Challenge', '2023-03-09', '2023-03-12'),
(7, 7, 'Yale Invitational', '2023-08-10', '2023-08-13'),
(8, 8, 'Columbia Tournament', '2023-09-29', '2023-10-01'),
(9, 9, 'Chicago Classic', '2023-08-24', '2023-08-27'),
(10, 10, 'Texas Showdown', '2023-03-22', '2023-03-26');

-- Insert values into Round
INSERT INTO Round (round_id, player_id, setup_id, event_id, score, par, fairways_hit, total_fairways, GIR, putts, scrambling) VALUES
(1, 1, 1, 1, 70, 72, 10, 14, 12, 28, 66.7),
(2, 1, 2, 2, 72, 72, 8, 14, 11, 31, 60.0),
(3, 1, 3, 3, 68, 72, 11, 14, 13, 27, 75.0),
(4, 2, 4, 4, 75, 72, 9, 14, 10, 30, 50.0),
(5, 2, 5, 5, 73, 72, 9, 14, 12, 29, 55.0),
(6, 2, 6, 6, 69, 72, 10, 14, 14, 26, 70.0),
(7, 3, 7, 7, 74, 72, 7, 14, 10, 32, 40.0),
(8, 3, 8, 8, 67, 72, 12, 14, 13, 25, 80.0),
(9, 3, 9, 9, 71, 72, 9, 14, 11, 29, 65.0),
(10, 4, 10, 10, 76, 72, 6, 14, 9, 33, 35.0),
(11, 4, 1, 1, 72, 72, 8, 14, 11, 31, 60.0),
(12, 4, 2, 2, 73, 72, 9, 14, 12, 29, 55.0),
(13, 5, 3, 3, 69, 72, 10, 14, 14, 26, 70.0),
(14, 5, 4, 4, 68, 72, 11, 14, 13, 27, 75.0),
(15, 5, 5, 5, 75, 72, 9, 14, 10, 30, 50.0),
(16, 6, 6, 6, 70, 72, 10, 14, 12, 28, 66.7),
(17, 6, 7, 7, 72, 72, 7, 14, 10, 32, 40.0),
(18, 6, 8, 8, 74, 72, 6, 14, 9, 33, 35.0),
(19, 7, 9, 9, 67, 72, 12, 14, 13, 25, 80.0),
(20, 7, 10, 10, 71, 72, 9, 14, 11, 29, 65.0),
(21, 7, 1, 1, 70, 72, 10, 14, 12, 28, 66.7),
(22, 8, 2, 2, 72, 72, 8, 14, 11, 31, 60.0),
(23, 8, 3, 3, 68, 72, 11, 14, 13, 27, 75.0),
(24, 8, 4, 4, 75, 72, 9, 14, 10, 30, 50.0),
(25, 9, 5, 5, 73, 72, 9, 14, 12, 29, 55.0),
(26, 9, 6, 6, 69, 72, 10, 14, 14, 26, 70.0),
(27, 9, 7, 7, 74, 72, 7, 14, 10, 32, 40.0),
(28, 10, 8, 8, 67, 72, 12, 14, 13, 25, 80.0),
(29, 10, 9, 9, 71, 72, 9, 14, 11, 29, 65.0),
(30, 10, 10, 10, 76, 72, 6, 14, 9, 33, 35.0),
(31, 11, 1, 1, 72, 72, 8, 14, 11, 31, 60.0),
(32, 11, 2, 2, 73, 72, 9, 14, 12, 29, 55.0),
(33, 11, 3, 3, 69, 72, 10, 14, 14, 26, 70.0),
(34, 12, 4, 4, 68, 72, 11, 14, 13, 27, 75.0),
(35, 12, 5, 5, 75, 72, 9, 14, 10, 30, 50.0),
(36, 12, 6, 6, 70, 72, 10, 14, 12, 28, 66.7),
(37, 13, 7, 7, 72, 72, 7, 14, 10, 32, 40.0),
(38, 13, 8, 8, 74, 72, 6, 14, 9, 33, 35.0),
(39, 13, 9, 9, 67, 72, 12, 14, 13, 25, 80.0),
(40, 14, 10, 10, 71, 72, 9, 14, 11, 29, 65.0),
(41, 14, 1, 1, 70, 72, 10, 14, 12, 28, 66.7),
(42, 14, 2, 2, 72, 72, 8, 14, 11, 31, 60.0),
(43, 15, 3, 3, 68, 72, 11, 14, 13, 27, 75.0),
(44, 15, 4, 4, 75, 72, 9, 14, 10, 30, 50.0),
(45, 15, 5, 5, 73, 72, 9, 14, 12, 29, 55.0),
(46, 16, 6, 6, 69, 72, 10, 14, 14, 26, 70.0),
(47, 16, 7, 7, 74, 72, 7, 14, 10, 32, 40.0),
(48, 16, 8, 8, 67, 72, 12, 14, 13, 25, 80.0),
(49, 17, 9, 9, 71, 72, 9, 14, 11, 29, 65.0),
(50, 17, 10, 10, 76, 72, 6, 14, 9, 33, 35.0),
(51, 17, 1, 1, 72, 72, 8, 14, 11, 31, 60.0),
(52, 18, 2, 2, 73, 72, 9, 14, 12, 29, 55.0),
(53, 18, 3, 3, 69, 72, 10, 14, 14, 26, 70.0),
(54, 18, 4, 4, 68, 72, 11, 14, 13, 27, 75.0),
(55, 19, 5, 5, 75, 72, 9, 14, 10, 30, 50.0),
(56, 19, 6, 6, 70, 72, 10, 14, 12, 28, 66.7),
(57, 19, 7, 7, 72, 72, 11, 14, 13, 29, 65.0),
(58, 19, 7, 7, 74, 72, 7, 14, 10, 32, 40.0),
(59, 20, 8, 8, 67, 72, 12, 14, 13, 25, 80.0),
(60, 20, 9, 9, 71, 72, 9, 14, 11, 29, 65.0),
(61, 20, 10, 10, 76, 72, 6, 14, 9, 33, 35.0),
(62, 21, 1, 1, 72, 72, 8, 14, 11, 31, 60.0),
(63, 21, 2, 2, 73, 72, 9, 14, 12, 29, 55.0),
(64, 21, 3, 3, 69, 72, 10, 14, 14, 26, 70.0),
(65, 22, 4, 4, 68, 72, 11, 14, 13, 27, 75.0),
(66, 22, 5, 5, 75, 72, 9, 14, 10, 30, 50.0),
(67, 22, 6, 6, 70, 72, 10, 14, 12, 28, 66.7),
(68, 23, 7, 7, 72, 72, 7, 14, 10, 32, 40.0),
(69, 23, 8, 8, 74, 72, 6, 14, 9, 33, 35.0),
(70, 23, 9, 9, 67, 72, 12, 14, 13, 25, 80.0),
(71, 24, 10, 10, 71, 72, 9, 14, 11, 29, 65.0),
(72, 24, 1, 1, 70, 72, 10, 14, 12, 28, 66.7),
(73, 24, 2, 2, 72, 72, 8, 14, 11, 31, 60.0),
(74, 25, 3, 3, 68, 72, 11, 14, 13, 27, 75.0),
(75, 25, 4, 4, 75, 72, 9, 14, 10, 30, 50.0),
(76, 25, 5, 5, 73, 72, 9, 14, 12, 29, 55.0),
(77, 26, 6, 6, 69, 72, 10, 14, 14, 26, 70.0),
(78, 26, 7, 7, 74, 72, 7, 14, 10, 32, 40.0),
(79, 26, 8, 8, 67, 72, 12, 14, 13, 25, 80.0),
(80, 27, 9, 9, 71, 72, 9, 14, 11, 29, 65.0),
(81, 27, 10, 10, 76, 72, 6, 14, 9, 33, 35.0),
(82, 27, 1, 1, 72, 72, 8, 14, 11, 31, 60.0),
(83, 28, 2, 2, 73, 72, 9, 14, 12, 29, 55.0),
(84, 28, 3, 3, 69, 72, 10, 14, 14, 26, 70.0),
(85, 28, 4, 4, 68, 72, 11, 14, 13, 27, 75.0),
(86, 29, 5, 5, 75, 72, 9, 14, 10, 30, 50.0),
(87, 29, 6, 6, 70, 72, 10, 14, 12, 28, 66.7),
(88, 29, 7, 7, 72, 72, 7, 14, 10, 32, 40.0),
(89, 30, 8, 8, 74, 72, 6, 14, 9, 33, 35.0),
(90, 30, 9, 9, 67, 72, 12, 14, 13, 25, 80.0),
(91, 30, 10, 10, 71, 72, 9, 14, 11, 29, 65.0),
(92, 31, 1, 1, 70, 72, 10, 14, 12, 28, 66.7),
(93, 31, 2, 2, 72, 72, 8, 14, 11, 31, 60.0),
(94, 31, 3, 3, 68, 72, 11, 14, 13, 27, 75.0),
(95, 32, 4, 4, 75, 72, 9, 14, 10, 30, 50.0),
(96, 32, 5, 5, 73, 72, 9, 14, 12, 29, 55.0),
(97, 32, 6, 6, 69, 72, 10, 14, 14, 26, 70.0),
(98, 33, 7, 7, 74, 72, 7, 14, 10, 32, 40.0),
(99, 33, 8, 8, 67, 72, 12, 14, 13, 25, 80.0),
(100, 33, 9, 9, 71, 72, 9, 14, 11, 29, 65.0),
(101, 34, 10, 10, 76, 72, 6, 14, 9, 33, 35.0),
(102, 34, 1, 1, 72, 72, 8, 14, 11, 31, 60.0),
(103, 34, 2, 2, 73, 72, 9, 14, 12, 29, 55.0),
(104, 35, 3, 3, 69, 72, 10, 14, 14, 26, 70.0),
(105, 35, 4, 4, 68, 72, 11, 14, 13, 27, 75.0),
(106, 35, 5, 5, 75, 72, 9, 14, 10, 30, 50.0),
(107, 36, 6, 6, 70, 72, 10, 14, 12, 28, 66.7),
(108, 36, 7, 7, 72, 72, 7, 14, 10, 32, 40.0),
(109, 36, 8, 8, 74, 72, 6, 14, 9, 33, 35.0),
(110, 37, 9, 9, 67, 72, 12, 14, 13, 25, 80.0),
(111, 37, 10, 10, 71, 72, 9, 14, 11, 29, 65.0),
(112, 37, 1, 1, 70, 72, 10, 14, 12, 28, 66.7),
(113, 38, 2, 2, 72, 72, 8, 14, 11, 31, 60.0),
(114, 38, 3, 3, 68, 72, 11, 14, 15, 28, 74.0),
(115, 38, 3, 3, 68, 72, 11, 14, 13, 27, 75.0),
(116, 38, 4, 4, 75, 72, 9, 14, 10, 30, 50.0),
(117, 39, 5, 5, 73, 72, 9, 14, 12, 29, 55.0),
(118, 39, 6, 6, 69, 72, 10, 14, 14, 26, 70.0),
(119, 39, 7, 7, 74, 72, 7, 14, 10, 32, 40.0),
(120, 40, 8, 8, 67, 72, 12, 14, 13, 25, 80.0),
(121, 40, 9, 9, 71, 72, 9, 14, 11, 29, 65.0),
(122, 40, 10, 10, 76, 72, 6, 14, 9, 33, 35.0),
(123, 41, 1, 1, 72, 72, 8, 14, 11, 31, 60.0),
(124, 41, 2, 2, 73, 72, 9, 14, 12, 29, 55.0),
(125, 41, 3, 3, 69, 72, 10, 14, 14, 26, 70.0),
(126, 42, 4, 4, 68, 72, 11, 14, 13, 27, 75.0),
(127, 42, 5, 5, 75, 72, 9, 14, 10, 30, 50.0),
(128, 42, 6, 6, 70, 72, 10, 14, 12, 28, 66.7),
(129, 43, 7, 7, 72, 72, 7, 14, 10, 32, 40.0),
(130, 43, 8, 8, 74, 72, 6, 14, 9, 33, 35.0),
(131, 43, 9, 9, 67, 72, 12, 14, 13, 25, 80.0),
(132, 44, 10, 10, 71, 72, 9, 14, 11, 29, 65.0),
(133, 44, 1, 1, 70, 72, 10, 14, 12, 28, 66.7),
(134, 44, 2, 2, 72, 72, 8, 14, 11, 31, 60.0),
(135, 45, 3, 3, 68, 72, 11, 14, 13, 27, 75.0),
(136, 45, 4, 4, 75, 72, 9, 14, 10, 30, 50.0),
(137, 45, 5, 5, 73, 72, 9, 14, 12, 29, 55.0),
(138, 46, 6, 6, 69, 72, 10, 14, 14, 26, 70.0),
(139, 46, 7, 7, 74, 72, 7, 14, 10, 32, 40.0),
(140, 46, 8, 8, 67, 72, 12, 14, 13, 25, 80.0),
(141, 47, 9, 9, 71, 72, 9, 14, 11, 29, 65.0),
(142, 47, 10, 10, 76, 72, 6, 14, 9, 33, 35.0),
(143, 47, 1, 1, 72, 72, 8, 14, 11, 31, 60.0),
(144, 48, 2, 2, 73, 72, 9, 14, 12, 29, 55.0),
(145, 48, 3, 3, 69, 72, 10, 14, 14, 26, 70.0),
(146, 48, 4, 4, 68, 72, 11, 14, 13, 27, 75.0),
(147, 49, 5, 5, 75, 72, 9, 14, 10, 30, 50.0),
(148, 49, 6, 6, 70, 72, 10, 14, 12, 28, 66.7),
(149, 49, 7, 7, 72, 72, 7, 14, 10, 32, 40.0),
(150, 50, 8, 8, 74, 72, 6, 14, 9, 33, 35.0),
(151, 50, 9, 9, 67, 72, 12, 14, 13, 25, 80.0),
(152, 50, 10, 10, 71, 72, 9, 14, 11, 29, 65.0);


#1 - What is the average score for each player across all rounds?

select p.first_name, p.last_name, avg(r.score) as avg_score
from Player p
join Round r on p.player_id = r.player_id
group by p.player_id
order by avg(r.score);

#2 - Which courses have a slope rating greater than 130?

select c.name, cs.slope
from Course c
join CourseSetup cs on c.course_id = cs.course_id
where cs.slope > 130
order by cs.slope;

#3 - What is the average putts per round for each player?

select p.first_name, p.last_name, avg(r.putts) as avg_putts
from Player p
join Round r on p.player_id = r.player_id
group by p.player_id
order by avg(r.putts);

#4 - How many fairways hit did each player achieve in total?

select p.first_name, p.last_name, sum(r.fairways_hit) as total_fairways_hit
from Player p
join Round r on p.player_id = r.player_id
group by p.player_id
order by sum(r.fairways_hit) desc;

#5 - Which team has the highest average score for all rounds?

select t.name, avg(r.score) as avg_score
from Team t
join Player p on t.team_id = p.team_id
join Round r on p.player_id = r.player_id
group by t.team_id
order by avg_score desc
limit 1;

#6 - What year in school are most of the players?

select year, count(*) as count
from Player
group by year
order by count desc
limit 2;

#7 - What is the highest scoring round for each player?

select p.first_name, p.last_name, max(r.score) as highest_score
from Player p
join Round r on p.player_id = r.player_id
group by p.player_id;

#8 - Which player has the best scrambling percentage?

select p.first_name, p.last_name, max(r.scrambling) as best_scrambling
from Player p
join Round r on p.player_id = r.player_id
group by p.player_id
order by best_scrambling desc
limit 1;

#9 - How many holes have a yardage greater than 400 yards?

select count(*) as num_holes
from Hole
where yardage > 400;

#10 - What is the longest hole in each course setup?

select setup_id, max(yardage) as longest_yardage
from Hole
group by setup_id;

#11 - Which players have an average GIR (Greens In Regulation) greater than 10?

select p.first_name, p.last_name, avg(r.GIR) as avg_GIR
from Player p
join Round r on p.player_id = r.player_id
group by p.player_id
having avg(r.GIR) > 10;

#12 - What is the distribution of players by year (Freshman, Sophomore, Junior, Senior)?

select year, count(*) as num_players
from Player
group by year;

#13 - What are the total fairways hit by each team?

select t.name as team_name, sum(r.fairways_hit) as total_fairways_hit
from Team t
join Player p on t.team_id = p.team_id
join Round r on p.player_id = r.player_id
group by t.team_id
order by sum(r.fairways_hit) desc;

#14 - Which holes are par 5 on the 'Pebble Beach Golf Links' course?

select h.hole_number, h.yardage
from Hole h
join CourseSetup cs on h.setup_id = cs.setup_id
join Course c on cs.course_id = c.course_id
where c.name = 'Pebble Beach Golf Links' and h.par = 5;

#15 - Which events have players scoring below par?

select distinct e.name as event_name, p.first_name, p.last_name
from Event e
join Round r on e.event_id = r.event_id
join Player p on r.player_id = p.player_id
where r.score < r.par;

# Ally Madden