use sales_management; 

#Task1
#Problem_1:The finance department wants to know the total amount of money received from all customers and the average payment received per transaction. 
#Also display the highest and lowest payment ever received.

select sum(amount) as total_payment,
avg(amount) as average_payment,
max(amount) as max_payment,
min(amount) as min_payment
from payments;

#**********************************************************************************************************************
#Problem_2:Find the total inventory available in the warehouse. Also display the average, maximum, and minimum stock available for products.

select sum(quantityInStock) as Total_stock,
avg(quantityInStock) as Average_stock,
max(quantityInStock) as Max_stock,
min(quantityInStock) as Min_stock
from products; 

#****************************************************************************************************************************
#Problem 3: Find the total credit limit offered to customers. Also display the highest, lowest, and average credit limit. 

select
sum(creditLimit) as Total_credit,
avg(creditLimit) as Avg_credit_limit,
max(creditLimit) as Max_credit_limit,
min(creditLimit) as Lowest_credit_limit
from customers;

#******************************************************************************************************************************
#Task2
#Problem_4:Calculate the total payment received during the year 2026. 

select sum(amount) as TotalPayments
from payments
where date(paymentDate)>'2026-05-01'; 

#********************************************************************************************************************************

#Problem_5:Find the average MSRP of products whose buy price is greater than 4000. 

select avg(MSRP) as AverageMSRP
from products
where buyPrice>4000; 

#********************************************************************************************************************************

#Problem_6:Find the total credit limit of customers located in the Rajastahn.

select sum(creditLimit) as Total_credit_limit,state
from customers
where state='Rajasthan';

#*********************************************************************************************************************************

#Task3
#Problem_7:Management wants to know how many customers are available in each state. Display only those states having more than 2 customers. 
#Sort the result from highest to lowest customer count. 

select state,count(*) as Total_count from customers 
group by state 
having count(*)>1
order by Total_count desc; 

#*************************************************************************************************************************************************

#Problem_8:Find the average buy price of products in every product line. Display the product lines in descending order of average buy price.
select avg(buyPrice) as Average_price,productLine from products
group by productLine
order by Average_price desc;

#*********************************************************************************************************************************

#Problem_9: Find the total quantity of products ordered for each order. Display only orders where the total quantity ordered is greater than 2.
select sum(quantityOrdered) as Total_quantity,orderNumber from
OrderDetails
group by orderNumber
having Total_quantity >2
order by Total_quantity desc; 

#*********************************************************************************************************************************

#Task 4
#Problem_10:Display all customers whose credit limit is greater than the average credit limit of all customers.

select customerName,creditLimit from customers
where creditLimit >(
select avg(creditLimit) from 
customers
); 

#***************************************************************************************************************************
