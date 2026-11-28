use sales_management;

# 1.Display all customers who are located in Bangalore.
select * from customers where city='Bangalore';

# 2.Display all products whose buy price is greater than ₹5,000.
select productCode,productName,buyPrice from products where buyPrice>5000;

# 3.List all orders that have been shipped.
select orderNumber,orderDate,shippedDate,status from orders where status="shipped";

# 4.Find the total number of customers in the database.
select count(*) as Total_customers from customers;

# 5.Display the highest credit limit available among all customers.
select max(creditLimit) as Highest_credit_limit from customers;

# 6.Insert a new product into the Products table.
insert into Products 
values('S80_5000',
'Toy Train',
'Trains',
'1:18',
'RailWorks Studio',
'Mini toy train model',
80,
2500,
3500);

# 7.Increase the credit limit of customers from Chennai by ₹20,000.
set SQL_SAFE_UPDATES=0;
update customers
set creditLimit= creditLimit+20000
where city='chennai';

select * from customers; 
set SQL_SAFE_UPDATES=1;

# 8.Update the status of Order Number 30011 to 'Shipped'. 
update orders
set status='shipped'
where orderNumber=30011;

select * from orders; 

# 9.Delete the payment record with check number 'CHK1012'.
set SQL_SAFE_UPDATES=0;
delete from payments where
checkNumber='CHK1012';

set SQL_SAFE_UPDATES=1;

#10.Display all products ordered by their selling price (MSRP) in descending order.
select productCode,productName,MSRP from products order by MSRP desc;



