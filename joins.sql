use hr;
select * from employees;
show tables;
select * from departments;

-- use hr; fetch employee name and department name:
-- joins:

/*

to fetch data from more than one table
types of joins:
1.INNER JOINS
2.LEFT JOINS
3.RIGHT JOINS
4.FULL JOINS
5.SELF JOIN


SYNTAX:
SELECT 
FROM TABLE1
JOIN TYPE
TABLE2
ON
TABLE1.COMMON_COL=TABLE2.COMMON_COL;
*/

-- INNER JOIN

 SELECT E.EMPLOYEE_ID,E.FIRST_NAME,D.DEPARTMENT_NAME
 FROM EMPLOYEES E
 INNER JOIN DEPARTMENTS D
 ON
 E.DEPARTMENT_ID=D.DEPARTMENT_ID;
 
 -- LEFT JOIN
 
SELECT E.EMPLOYEE_ID,E.FIRST_NAME,D.DEPARTMENT_NAME
FROM EMPLOYEES E
LEFT JOIN DEPARTMENTS D
ON
E.DEPARTMENT_ID=D.DEPARTMENT_ID;

-- RIGHT JOIN
 
SELECT E.EMPLOYEE_ID,E.FIRST_NAME,D.DEPARTMENT_NAME
FROM EMPLOYEES E
RIGHT JOIN DEPARTMENTS D
ON
E.DEPARTMENT_ID=D.DEPARTMENT_ID; 

-- FULL JOIN

SELECT E.EMPLOYEE_ID,E.FIRST_NAME,D.DEPARTMENT_NAME
FROM EMPLOYEES E
LEFT JOIN DEPARTMENTS D
ON
E.DEPARTMENT_ID=D.DEPARTMENT_ID
UNION
SELECT E.EMPLOYEE_ID,E.FIRST_NAME,D.DEPARTMENT_NAME
FROM EMPLOYEES E
RIGHT JOIN DEPARTMENTS D
ON
E.DEPARTMENT_ID=D.DEPARTMENT_ID; 

-- FETCH EMPLOYEES ALONG WITH THEIR MANAGERS:(SELF JOIN- USING THE SAME TABLE FOR JOINING)

SELECT E.EMPLOYEE_ID,E.FIRST_NAME , M.FIRST_NAME AS MANAGER_NAME
FROM EMPLOYEES E
INNER JOIN EMPLOYEES M
ON
M.EMPLOYEE_ID=E.MANAGER_ID;

-- fetch employee work in 'seattle'
select * from locations;

SELECT E.EMPLOYEE_ID,
       E.FIRST_NAME,
       E.LAST_NAME,
       L.CITY
FROM EMPLOYEES E
INNER JOIN DEPARTMENTS D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
INNER JOIN LOCATIONS L
ON D.LOCATION_ID = L.LOCATION_ID
WHERE L.CITY = 'Seattle';

-- exercise
use bankingdb;
select * from accounts;
select * from transactions;

-- inner joins
SELECT
    a.Account_ID, a.Account_Type, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.ACCOUNT_ID = a.ACCOUNT_ID;

-- left joins
SELECT
    a.Account_ID, a.Account_Type, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
LEFT JOIN Transactions t
ON a.Account_ID = a.Account_ID;

select  a.account_id,a.account_type,a.balance,t.transactionid,t.transactiondate,t.transactiontype,t.amount
from accounts a
inner join transactions t
on a.account_id=a.account_id
where 
t.transactiontype='deposit';

SELECT
    a.Account_ID, a.Account_Type, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.Account_ID = a.Account_ID
WHERE a.Balance > 30000
ORDER BY a.Balance DESC;




