create database sales_management; 
use sales_management; 

create table productlines(
productLine varchar(50) primary key,
textDescription varchar(50),
htmlDescription varchar(50),
image varchar(50)
); 

create table offices(
officeCode int primary key,
city varchar(50),
phone varchar(20),
addressLine1 varchar(50),
addressLine2 varchar(50),
state varchar(50), 
country varchar(50), 
postalCode int,
territory varchar(50) 
);

create table employees(
employeeNumber int primary key,
lastName varchar(50),
firstName varchar(50),
extension varchar(50),
email varchar(50),
officeCode int,
reportsTo int,
jobTitle varchar(50),
foreign key(officeCode) references offices(officeCode),
foreign key(reportsTo) references employees(employeeNumber)
);

create table Customers(
customerNumber int primary key,
customerName varchar(50),
contactLastName varchar(50),
contactFirstName varchar(50),
phone varchar(20),
addressLine1 varchar(150),
addressLine2 varchar(150),
city varchar(50),
state varchar(50),
postalCode varchar(50),
country varchar(50),
salesRepEmployeeNumber int,
creditLimit int,
foreign key(salesRepEmployeeNumber) references employees (employeeNumber)
);

create table products(
productCode varchar(50) primary key,
productName varchar(70),
productLine varchar(50),
productScale varchar(20),
productVendor varchar(50),
productDescription varchar(70),
quantityInStock int,
buyPrice Decimal(10,2),
MSRP Decimal(10,2),
foreign key (productLine) references productlines(productLine) 
);


create table orders(
orderNumber int primary key,
orderDate date,
requiredDate date,
shippedDate date,
status varchar(50),
comments varchar(50),
customerNumber int,
foreign key (customerNumber) references customers(customerNumber)
);


create table payments(
customerNumber int,
checkNumber varchar(50),
paymentDate date,
amount int,
primary key (customerNumber,checkNumber),
foreign key(customerNumber) references Customers(customerNumber)
); 


create table OrderDetails(
orderNumber int,
productCode varchar(50),
quantityOrdered int,
priceEach int,
orderLineNumber int,
primary key (orderNumber,productCode),
foreign key (orderNumber) references orders(orderNumber),
foreign key (productCode) references products(productCode)
); 

insert into offices 
values
(1,'Chennai','+91-44-12345678','T Nagar',NULL,'Tamil Nadu','India',600017,'APAC'),
(2,'Bangalore','+91-80-87654321','MG Road',NULL,'Karnataka','India',560001,'APAC');

ALTER TABLE offices
MODIFY phone VARCHAR(20);

insert into employees
values
(1002,'Kumar','Arun','x101','arun.kumar@classic.com',1,NULL,'Sales Manager'),
(1056,'Ravi','Suresh','x102','suresh.ravi@classic.com',1,1002,'Sales Rep'),
(1076,'Sharma','Neha','x103','neha.sharma@classic.com',2,1002,'Sales Rep'); 

insert into Customers
values
(2001, 'ABC Traders', 'Rao', 'Vikram', '+91-9876543210','Anna Nagar', NULL, 'Chennai', 'Tamil Nadu', '600040', 'India', 1056, 150000),
(2002, 'XYZ Electronics', 'Patel', 'Amit', '+91-9123456789', 'Indiranagar', NULL, 'Bangalore', 'Karnataka', '560038', 'India', 1076, 200000);

ALTER TABLE Customers
MODIFY phone VARCHAR(20); 

insert into ProductLines
values
('Classic Cars', 'Vintage and classic model cars', NULL, NULL),
('Motorcycles', 'Racing and sports bikes', NULL, NULL); 

insert into Products
values
('S10_1678', '1969 Harley Davidson', 'Motorcycles', '1:10','Min Lin Diecast','Classic Harley Davidson bike model', 100, 4800, 6500),
('S12_1099', '1968 Ford Mustang', 'Classic Cars', '1:12','Autoart Studio', 'Classic Ford Mustang model', 50, 9500, 12000); 

insert into Orders
values
(30001, '2026-01-10', '2026-01-15', '2026-01-13', 'Shipped', 'Delivered on time', 2001),
(30002, '2026-01-12', '2026-01-18', NULL, 'In Process', NULL, 2002); 

insert into OrderDetails
values
(30001, 'S10_1678', 2, 6500, 1),
(30002, 'S12_1099', 1, 12000, 1); 

insert into Payments
values
(2001, 'CHK1001', '2026-01-16', 13000),
(2002, 'CHK1002', '2026-01-17', 12000);


select * from products;
