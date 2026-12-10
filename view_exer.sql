-- VIEWS
use hr;

create view dept_salary_summary as
select department_id,
count(*) as employee_count,
sum(salary) as total_sal,
avg(salary) as avg_Salary
from employees
where department_id is not null
group by department_id;

-- accessing view:
select * from dept_salary_summary;

-- use the view for salary benchmarking
select e.employee_id,
e.first_name,
e.salary,
d.avg_salary
from employees e
join dept_salary_summary d
on e.department_id = d.department_id
where e.salary>d.avg_salary;

-- identify departments with more than 20 employees

select e.employee_id,
e.first_name,
e.salary,
d.employee_count
from employees e
join dept_salary_summary d
on e.department_id =d.department_id
where  employee_id>20;

-- ----------------------------------------------
-- exercise-----------------------------
-- ---------------------------------------------

use bankingdb;
create view high_balance_accounts as
select
account_id,account_type,balance,customerid
from accounts where balance>30000;

select * from high_balance_accounts;

create or replace view high_balance_accounts as
select
a.account_id,a.account_type,a.balance,a.customerid,
t.transactionid,t.transactiondate,t.transactiontype,t.amount
from accounts a 
inner join transactions t
on a.account_id=t.account_id
where a.balance> 30000;

-- ------------------------------------------------------------------------------------
DESC Transactions;
ALTER TABLE Transactions
ADD COLUMN Account_ID INT;
select * from transactions;


SET SQL_SAFE_UPDATES=0;
UPDATE Transactions
SET Account_ID = 201
WHERE TransactionID = 301;
UPDATE Transactions
SET Account_ID = 202
WHERE TransactionID = 302;
UPDATE Transactions
SET Account_ID = 203
WHERE TransactionID = 303;
UPDATE Transactions
SET Account_ID = 204
WHERE TransactionID = 304;
UPDATE Transactions
SET Account_ID = 205
WHERE TransactionID = 305;

ALTER TABLE Transactions
ADD CONSTRAINT fk_transaction_account
FOREIGN KEY (Account_ID)
REFERENCES Accounts(Account_ID);

SHOW CREATE TABLE Accounts;
SELECT ACCOUNT_ID, COUNT(*)
FROM Accounts
GROUP BY ACCOUNT_ID
HAVING COUNT(*) > 1;

SELECT *
FROM Accounts
WHERE ACCOUNT_ID IS NULL;

ALTER TABLE Accounts
ADD PRIMARY KEY (ACCOUNT_ID);

ALTER TABLE Transactions
ADD CONSTRAINT fk_transaction_account
FOREIGN KEY (Account_ID)
REFERENCES Accounts(ACCOUNT_ID);

SELECT TransactionID, Account_ID
FROM Transactions;

SELECT
    t.TransactionID,
    t.Account_ID
FROM Transactions t
LEFT JOIN Accounts a
    ON t.Account_ID = a.ACCOUNT_ID
WHERE a.ACCOUNT_ID IS NULL;

ALTER TABLE Transactions
ADD CONSTRAINT fk_transaction_account
FOREIGN KEY (Account_ID)
REFERENCES Accounts(ACCOUNT_ID);

SELECT * FROM Accounts;
-- -----------------------------------------------------------------------------------------------------
-- -----------------------------------------------------------------------------------------------------


create or replace view high_balance_accounts as
select
a.account_id,a.account_type,a.balance,a.customerid,
t.transactionid,t.transactiondate,t.transactiontype,t.amount
from accounts a 
inner join transactions t
on a.account_id=t.account_id
where a.balance> 30000;

SELECT
    Account_ID,
    Account_Type,
    Balance,
    CustomerID,
    TransactionID,
    TransactionDate,
    TransactionType,
    Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;

