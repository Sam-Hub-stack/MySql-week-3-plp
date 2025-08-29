USE salesdb;

-- Query to show the total payment amount for each payment date from payments table sorting the results by payment date in descending order showing the top 5 latest payment dates.
SELECT paymentDate, SUM(amount) as total_amount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

-- Query to find the average credit limit of each customer from customers table displaying the customer name, country, and the average credit limit grouping the results by customer name and country.
SELECT customerName, country, AVG(creditLimit) as average_credit_limit
FROM customers
GROUP BY customerNAME, country;

-- Query to find the total price of products ordered from orderdetails table displaying the product code, quantity ordered, and the total price for each product grouping the results by product code and quantity ordered.
SELECT productCode, quantityOrdered,
	SUM(quantityOrdered * priceEach) as total_price
FROM orderdetails
GROUP BY productCode, quantityOrdered;

-- Query to find the highest payment amount for each check number from payments table displaying the check number and the highest amount paid for that check number grouping the results by check number.
SELECT checkNumber, MAX(amount) as highest_amount
FROM payments
GROUP BY checkNumber;