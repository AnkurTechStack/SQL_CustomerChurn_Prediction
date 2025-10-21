create database customerchurn;
use customerchurn;
select *
from subscriptions;

-- Task 1: Select all Customers
Select *
From customers;
-- Task 2: Select Customer Names
Select Concat(FirstName, ' ', LastName) as Full_Name
From customers;
-- Task 3: Select Customers of Europe Region
Select *
From customers
Where Region='Europe';
-- Task 4: Count total customers
Select Count(CustomerID) as total_customers
From customers;
-- Task 5: Customers with Active status
Select *
From customers
Where Status='Active';
-- Task 6: Count of Active Customers
Select Count(*) as total_active_customers
From customers
Where Status='Active';
-- Task 7: List Customers who have joined after March 1,2020
Select *
From customers
Where str_to_date(JoinDate, '%d-%m-%Y') > '2020-03-01';
-- Task 8: List Active Customers from Europe
Select *
From customers
Where Status='Active' AND Region='Europe';
-- Task 9: Find Customers who joined in 2021
Select *
From customers
Where year(str_to_date(JoinDate,'%d-%m-%Y'))=2021;
-- Task 10: Find Customer By Email- john.doe@example.com
Select *
From customers
Where Email='john.doe@example.com';
-- Task 11: Customers with Email containing-example
Select *
From customers
Where Email LIKE '%example%';
-- Task 12: Select Subscriptions with Annual Plan
Select *
From subscriptions
Where PlanType='Annual';
-- Task 13: Count Annual Subscriptions
Select Count(*) as total_count
From subscriptions
Where PlanType='Annual';
-- Task 14: Average Transaction amount
Select AVG(Amount) as avg_amount
From transactions;
-- Task 15: Find transactions above a certain amount (amount>150)
Select *
From transactions
Where Amount>150;
-- Task 16: List transactions by a specific customer-Alice
Select * 
From customers;
Select *
From transactions;

Select c.FirstName, t.*
From transactions as t
Join Customers as c on t.CustomerID=c.CustomerID
Where c.FirstName='Alice';
-- Task 17: List transactions with Customer Names-Alice, John
Select c.FirstName, t.*
From transactions as t
Right Join Customers as c on t.CustomerID=c.CustomerID
Where c.FirstName='Alice' OR c.FirstName='John';

-- Task 18: Find the most recent transactions
SELECT *
FROM transactions
ORDER BY STR_TO_DATE(TransactionDate, '%d-%m-%Y') DESC;
-- Task 19: Find Churn reasons
Select Distinct Reason
From churn;
-- Task 20: Count customers who churned
Select Count(*) as customer_churn
From churn;
-- Task 21: Find Customers who churned due to price
Select *
From churn
Where Reason LIKE '%Price%';
-- Task 22: Join Customers and Subscriptions
Select *
From customers as c 
Join subscriptions as s on c.CustomerID=s.CustomerID;
-- Task 23: Find Active Customers with Annual Subscriptions
Select *
From customers as c 
Join subscriptions as s on c.CustomerID=s.CustomerID
Where c.Status='Active' AND s.PlanType='Annual';
-- Task 24: Calculate Total Revenue
Select Sum(Amount) as total_rev
From transactions;
-- Task 25: List Customers who have not churned
Select cu.*
From customers as cu
Left Join churn as ch on cu.CustomerID=ch.CustomerID
Where ch.ChurnID IS NULL;
-- Task 26: Find Customers and their total spend
Select c.CustomerID as CustomerID, c.FirstName as FirstName, SUM(t.Amount) as total_spend
From customers as c
Join transactions as t on c.CustomerID=t.CustomerID
Group By c.CustomerID, c.FirstName
Order By c.FirstName Asc;
-- Task 27: Find Subscriptions expiring in 2022
Select *
From subscriptions
Where YEAR(str_to_date(EndDate, '%d-%m-%Y'))=2022;
-- Task 28: Transactions not of type 'Renewal'
Select *
From transactions
Where TransactionType !='Renewal';
-- Task 29: Purchase should be 1 time
Select CustomerID, Count(*) as total_purchase
From transactions
Where TransactionType='Purchase'
Group By CustomerID
Having Count(*)=1;
-- Task 30: Find Churned Customers with Transactions
Select *
From transactions as t
Join churn as ch on t.CustomerID=ch.CustomerID
Join customers as cu on t.CustomerID=cu.CustomerID;
-- Task 31: Find the earliest Join Date
Select Min(str_to_date(JoinDate, '%d-%m-%Y')) as earliest_join_date
From customers;
-- Task 32: Find Subscriptions that ended in January 2023
Select *
From subscriptions
Where Month(str_to_date(EndDate, '%d-%m-%Y'))=1 and Year(str_to_date(EndDate, '%d-%m-%Y'))=2023;
-- Task 33: Retrieve all customers who have not made any transactions
Select c.*
From customers as c
Left Join transactions as t on c.CustomerID=t.CustomerID
Where t.TransactionID IS NULL;
-- Task 34: Find customers with no Subscriptions
Select c.*
From customers as c
Left Join subscriptions as s on c.CustomerID=s.CustomerID
Where s.SubscriptionID IS NULL;
-- Task 35: Calculate the Average transaction amount per customer
Select c.CustomerID as CustomerID, c.FirstName as FirstName, AVG(t.Amount) as avg_trans_amt
From customers as c
Join transactions as t on c.CustomerID=t.CustomerID
Group By c.CustomerID, c.FirstName
Order By c.FirstName Asc;
-- Task 36: Find the top 3 regions with the most customers
Select Region, Count(*) as customer_count
From customers
Group By Region
Order By Count(*) Desc
Limit 3;
-- Task 37: Find Customers with multiple subscriptions
Select CustomerID, Count(*) as sub_count
From subscriptions
Group By CustomerID
Having Count(*)>1;
-- Task 38: Find transactions made in the last 6 months
Select *
From transactions
Where Month(str_to_date(TransactionDate, '%d-%m-%Y')) Between 6 and 12;
-- Task 39: Identify Customers who Churned after having an Annual Plan
Select *
From churn as c
Join subscriptions as s on c.CustomerID=s.CustomerID
Where s.PlanType='Annual';
-- Task 40: Calculate the total revenue by Region 
Select c.Region, SUM(t.Amount) as total_revenue
From customers as c
Join transactions as t on c.CustomerID=t.CustomerID
Group By c.Region;
-- Task 41: Find the most common churn reason
Select Reason, Count(*) as reason_count
From churn
Group By Reason
Order By Count(*);
-- Task 42: Find customers with no transactions
Select c.*
From customers as c
Left Join transactions as t on c.CustomerID=t.CustomerID
Where t.TransactionID IS NULL;
-- Task 43: Calculate the total revenue from Active VS Inactive Customers
Select Status, SUM(Amount)
From customers as c
Join transactions as t on c.CustomerID=t.CustomerID
Group By Status;
-- Task 44: Find the longest serving customer
With Tbl0 as (
Select c.FirstName, c.LastName, s.StartDate, s.EndDate,
MAX(datediff(str_to_date(s.EndDate, '%d-%m-%Y'), 
str_to_date(s.StartDate,'%d-%m-%Y'))) OVER() as m
From customers as c
Join subscriptions as s on c.CustomerID=s.CustomerID
)
Select FirstName, LastName 
From Tbl0
Where datediff(str_to_date(EndDate, '%d-%m-%Y'), 
str_to_date(StartDate,'%d-%m-%Y'))=m;
-- Task 45: Calculate the average churn time
With Tbl0 as (
Select c1.CustomerID, datediff(str_to_date(c2.ChurnDate,'%d-%m-%Y'), 
str_to_date(c1.JoinDate,'%d-%m-%Y' )) as d
From customers as c1
Join churn as c2 on c1.CustomerID=c2.CustomerID
)
Select AVG(d) as avg_churn_time
From Tbl0;
-- Task 46: Find Customers who renewed their subscription
Select CustomerID, Count(*) as renewal_count
From transactions
Where TransactionType='Purchase'
Group By CustomerID
Having Count(*)>1;
-- Task 47: Rank regions by revenue per customer
With Tbl0 as (
Select c.Region, SUM(t.Amount) as total_rev, Count(Distinct t.CustomerID) as customer_count,
SUM(t.Amount) *1.0/Count(Distinct t.CustomerID) as revenue_per_customer
From transactions as t 
Left Join customers as c on t.CustomerID=c.CustomerID
Group By c.Region
)
Select Region, total_rev, customer_count, revenue_per_customer,
dense_rank() OVER (Order By revenue_per_customer Desc) as region_rank
From Tbl0
Order By region_rank Asc;
-- Task 48: Find the most profitable customers
With Tbl0 as (
Select c.CustomerID, c.FirstName, c.LastName, t.Amount, 
Max(t.Amount) OVER () as max_revenue
From customers as c
Join transactions as t on c.CustomerID=t.CustomerID )
Select *
From Tbl0
Where Amount=max_revenue;
-- Task 49: Find Customers with the same Last Name
Select c1.FirstName, c2.FirstName, c1.LastName
From customers as c1
Join customers as c2 on c1.LastName=c2.LastName AND c1.CustomerID<c2.CustomerID;
-- Task 50: Identify regions with High Churn rates
Select (Select Count(*)
From customers as c1 
Join churn as c2 on c1.CustomerID=c2.CustomerID)*1.0/
(Select Count(*) From customers) as churn_rate;-- need to show churn rate as per region
-- Task 51: Calculate revenue growth over time
Select *, SUM(Amount) OVER (Order By TransactionDate Rows Between unbounded preceding AND current row)
as got
From transactions;
-- Task 52: Identify High spending Customers who churned
Select c1.FirstName, c1.LastName, SUM(t.Amount) as amount
From customers as c1
Join churn as c2 on c1.CustomerID=c2.CustomerID
Join transactions as t on c1.CustomerID=t.CustomerID
Group By c1.FirstName, c1.LastName
Order By amount Desc;
-- Task 53: Identify Customers who have churned but had no transactions in the last 6 months before churning
Select CustomerID
From churn as c
Where c.CustomerID NOT IN (Select Distinct t.CustomerID
From transactions as t 
Join churn as ch on t.CustomerID=ch.CustomerID
Where str_to_date(t.TransactionDate,'%d-%m-%Y') Between 
date_sub(str_to_date(ch.ChurnDate, '%d-%m-%Y'), INTERVAL 6 MONTH) AND 
str_to_date(ch.ChurnDate, '%d-%m-%Y')
);












