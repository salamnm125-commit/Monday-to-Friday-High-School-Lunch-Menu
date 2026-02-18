## MONDAY TO FRIDAY HIGH SCHOOL LUNCH ITEMS (Calling Days & Receive Menu System)

CREATE DATABASE SCHOOL;
USE SCHOOL;

CREATE TABLE days (
    day_id INT PRIMARY KEY,
    day_name VARCHAR(20)
);

INSERT INTO days VALUES
(1,'Monday'),
(2,'Tuesday'),
(3,'Wednesday'),
(4,'Thursday'),
(5,'Friday');

select * from days;

CREATE TABLE menu (
    menu_id INT PRIMARY KEY,
    item_name VARCHAR(50),
    item_type VARCHAR(20)
);

INSERT INTO menu VALUES
(101,'Rice & Dal','Veg'),
(102,'Chapati & Curry','Veg'),
(103,'veg Biryani','Veg'),
(104,'Lemon Rice','Veg'),
(105,'Curd Rice','Veg'),
(106,'Fruit & Milk','Healthy');

CREATE TABLE day_menu (
    id INT PRIMARY KEY,
    day_id INT,
    menu_id INT,
    FOREIGN KEY (day_id) REFERENCES days(day_id),
    FOREIGN KEY (menu_id) REFERENCES menu(menu_id)
);

INSERT INTO day_menu VALUES
(1,1,101),   -- Monday
(2,2,102),   -- Tuesday
(3,3,103),   -- Wednesday
(4,4,104),   -- Thursday
(5,5,105),   -- Friday
(6,1,106),
(7,3,106),
(8,5,106);

SELECT 
d.day_name,
m.item_name,
m.item_type
FROM day_menu dm
JOIN days d ON dm.day_id = d.day_id
JOIN menu m ON dm.menu_id = m.menu_id
ORDER BY d.day_id;



## “Give me the friday menu.”
SELECT 
d.day_name,
m.item_name,
m.item_type
FROM day_menu dm
JOIN days d ON dm.day_id = d.day_id
JOIN menu m ON dm.menu_id = m.menu_id
WHERE d.day_name = 'friday';

## Which days have Veg items?
SELECT DISTINCT
d.day_name
FROM day_menu dm
JOIN days d ON dm.day_id = d.day_id
JOIN menu m ON dm.menu_id = m.menu_id
WHERE m.item_type = 'Veg';



