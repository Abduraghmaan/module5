-- To create database
Create Database Sportscene ;
-- Select database
Use Sportscene ;

Create Table Orders (
order_id Int auto_increment primary key , 
customer_id INT NOT NULL,
Amount Decimal (10,2),
status Varchar (20)   

);

show Tables;

Insert Into Orders(Order_id, customer_id, Amount, status)
Values
(1,001,450,'pending'),
(2, 002, 2050, 'paid'),
(3, 003, 775, 'cancelled'),
(4, 004, 150, 'paid'),
(5,005,450,'pending'),
(6, 006, 250, 'paid'),
(7, 007, 75, 'cancelled'),
(8, 008, 140, 'paid'),
(9,009,490,'pending'),
(10, 0010, 250, 'paid'),
(11, 0011, 275, 'cancelled'),
(12, 0012, 170, 'paid'),
(13,0013,950,'pending'),
(14, 0014, 3150, 'paid'),
(15, 0015, 475, 'cancelled'),
(16, 0016, 750, 'paid'),
(17,0017,4520,'pending'),
(18, 0018, 550, 'paid'),
(19, 0019, 875, 'cancelled'),
(20, 0020, 1150, 'paid');


select * from Orders;

-- rename column name Aliase

SELECT 
    o.order_id AS OrderNumber,
    o.customer_id AS CustomerID,
    o.amount AS OrderAmount
FROM Orders AS o;

SELECT DISTINCT
    customer_id,
    amount
FROM Orders;

SELECT
    order_id,
    status,
    CASE 
        WHEN status = 'PAID' THEN 'Completed'
        WHEN status = 'PENDING' THEN 'Awaiting Payment'
        WHEN status = 'CANCELLED' THEN 'Not Completed'
        ELSE 'Unknown Status'
    END AS StatusMeaning
FROM Orders;

Create table Customerss(
 customer_id Int auto_increment ,
 CustomerName varchar(255),
 ContactName varchar(255),
 Address varchar(255),
 City varchar(255),
 Country varchar(255),
 primary key(customer_id)
 );
 
select * from Customerss;

Insert into Customerss(customer_id ,CustomerName ,ContactName , Address , City, Country )
Values
(21,'Benneth','Ben','123 main street','Cape-Town','South Africa'),
(22,'Thommas','Tom','4547 lang street','Kimberley','South Africa'),
(23,'Lyle','Lyle','32 paan street','Johannesburg', 'Cuba'),
(24,'Lauren-Lee','Lauren','45 long street','Bloemfontein','South Africa'),
(5 ,'Hope','Hopey','78 green street','Pretoria','USA'),
(6 ,'Cameron','Cammy', '67 FIfth street','Kimberley','South Africa'),
(7,'Laila','Lay','90 HomeStead street','Pietermaritzburg','Canada'),
(8,'Desire','Des','48 Long street','Welkom' , 'South Africa'),
(9,'Leslie','Les','23 Brookner street','Franschhoek','Paris'),
(10,'Lesego','Sego','49 Landle street','Rustenburg' , 'South Africa'),
(11,'Leon','Lee','9 John Road ','Gqeberha ' , 'South Africa'),
(12,'Michael','Mike','5 Base street','Mbombela' , 'South Africa'),
(13,'Rebaone','Reba','3456 Weaver street','Nelspruit' , 'China'),
(14,'Johnathon','John','50 Market street','Polokwane' , 'South Africa'),
(15,'Jason','JJ','6 hadison  street','Pietermaritzburg' , 'Belgium'),
(16,'Cohan','COkes','5 Deborah street','Port Elizabeth' , 'South Africa'),
(17,'Felicia','Licia','8 Roodepan road','East London' , 'South Africa'),
(18,'Ethan','Ethan','12 New street','Durban' , 'South Africa'),
(19,'ZIah','Ziah','7 Trommel street','Vereeniging' , 'South Africa'),
(20,'Logan','Logan','9876 Wemble street','Newcastle' , 'South Africa');
describe Customerss;
select * from Customerss;
 show tables;
 
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customerss;
DROP TABLE IF EXISTS customerrs;
DROP TABLE IF EXISTS Customerrss;
DROP TABLE IF EXISTS customers;

SELECT 
    Orders.order_id,
    Customerss.CustomerName,
    Orders.Amount,
    Orders.status
FROM Orders
JOIN Customerss
    ON Orders.customer_id = Customerss.customer_id;

SELECT 
    Customerss.CustomerName,
    SUM(Orders.Amount) AS TotalSales
FROM Orders
JOIN Customerss
    ON Orders.customer_id = Customerss.customer_id
GROUP BY Customerss.CustomerName;

SELECT 
    Customerss.CustomerName,
    SUM(Orders.Amount) AS TotalSales
FROM Orders
JOIN Customerss
    ON Orders.customer_id = Customerss.customer_id
GROUP BY Customerss.CustomerName
HAVING TotalSales > 200;

CREATE VIEW CustomerOrdersSummary AS
SELECT 
    Customerss.customer_id,
    Customerss.CustomerName,
    COUNT(Orders.order_id) AS TotalOrders,
    SUM(Orders.Amount) AS TotalAmount
FROM Orders
JOIN Customerss
    ON Orders.customer_id = Customerss.customer_id
GROUP BY Customerss.customer_id, Customerss.CustomerName;

SELECT * FROM CustomerOrdersSummary;








