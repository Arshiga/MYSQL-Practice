use bankingdb;

SELECT AVG(Amount)
FROM Transactions;

select * from transactions 
where amount >
(
select avg(amount)
from transactions);

SELECT Account_ID, Account_Type,Balance,CustomerID
FROM Accounts
WHERE Balance >
(
SELECT AVG(Balance)
FROM Accounts
)
ORDER BY Balance DESC;

SELECT Account_ID, Account_Type,Balance,CustomerID
FROM Accounts
WHERE Account_ID IN
(
SELECT Account_ID
FROM Transactions
WHERE TransactionType = 'Deposit'
);

SELECT Account_ID,Account_Type,Balance,CustomerID
FROM Accounts
WHERE Balance =
(
SELECT MAX(Balance)
FROM Accounts
);