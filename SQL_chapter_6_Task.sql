use sales_management; 

#RANK() Display customer rank according to their credit limit (highest credit limit gets Rank 1).

select customerNumber,customerName,
creditLimit, rank() over(order by creditLimit desc) as Credit_Limit_By_Rank
from Customers;

#DENSE RANK() Display customer rank according to their credit limit

select customerNumber,customerName,
creditLimit, dense_rank() over(order by creditLimit desc) as Credit_Limit_By_Rank
from Customers; 

#SUM() OVER() Calculate the running total of payments based on payment date.

select customerNumber,paymentDate,amount,
sum(amount) over(order by paymentDate) as Running_Total
from payments; 

#AVG() OVER() Display each customer's credit limit along with the average credit limit of customers from the same city.

select customerName,creditLimit,city,
avg(creditLimit) over(partition by city) as Average_Credit_limit
from Customers; 

#COUNT() OVER() Display each customer along with the total number of customers in the same city.

select customerName,city,
count(*) over(partition by city) as No_of_customers
from Customers;

#LAG() Display the previous  amount for each payment.

select customerNumber,
paymentDate,amount,
lag(amount) over(order by paymentDate) as Previous_Payment
from Payments; 

#Lead() Display the next payment amount for each payment.

select customerNumber,
paymentDate,amount,
lead(amount) over(order by paymentDate) as Next_Payment
from Payments;  

#Task 2 – Stored Procedures
#Problem Statement: Display all customers.

Delimiter $$
Create procedure get_all_customers()
begin
select * 
from customers;
end $$

Delimiter ; 

call get_all_customers() 

#Problem Statement:Display all orders for a particular customer. 
Delimiter $$
create procedure get_customer_order(in cust_id int)
Begin
select * from orders where
customerNumber =cust_id;
End $$
Delimiter ; 

call get_customer_order(2001); 

#Problem Statement: Display products belonging to a product line whose buy price is greater than or equal to a specified amount.
Delimiter $$
create Procedure get_Product_Details(in p_line varchar(50),
in min_price Decimal(10,2)
)
Begin
select productName,productLine,buyPrice from Products
where productLine=p_line and
buyPrice >=min_price;
End $$
Delimiter ; 

call get_Product_Details('Vintage Cars',3000);