
select * from customers;
select firstname, lastname, email from customers;
select * from accounts;
select * from accounts where account_type= 'saving';
select * from accounts where balance> 25000;

select * from Transactions;
select * from Transactions where Amount between 5000 and 20000;

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,103);

SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';

select * from customers ORDER BY FIRSTNAME ASC;
select * from ACCOUNTS ORDER BY BALANCE DESC;
SELECT DISTINCT ACCOUNT_TYPE FROM ACCOUNTS;

SELECT * FROM Accounts ORDER BY Balance DESC LIMIT 3;
SELECT * FROM Transactions LIMIT 5 OFFSET 2;
SELECT * FROM CUSTOMERS WHERE PHONE IS NULL;
SELECT * FROM CUSTOMERS WHERE EMAIL IS NOT NULL;

use bankingdb;
SELECT Account_ID,
       Balance,
       CASE Balance
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;


use hr;
use bankingbd;
use bankingdb;
select * from customers where firstname like"a%";
select * from customers where email like "%gmail%";
select * from customers where lastname like "kar%";
select * from accounts where account_type in ('saving','current');
select * from transactions where transactiontype in ('deposit','withdrawal');
select * from customers where customerid in(101,102,103);
select * from customers order by lastname asc;
select * from accounts order by balance desc;
select * from transactions order by transactiondate desc;
select * from accounts order by balance desc limit 5;
select * from customers limit 3;
select * from transactions limit 5 offset 3;
select * from accounts where account_type ='saving' order by balance desc;
select * from customers where firstname like "a%" limit 1;
select * from transactions where transactiontype in ('deposit','withdrawal') order by transactiondate desc;
select * from transactions order by amount desc limit 3;
select * from customers limit 4;
select * from accounts limit 3 offset 2;
