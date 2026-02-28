select * from sales;
SELECT YEAR(`Inv Date`), MONTH(`Inv Date`), DAY(`Inv Date`) FROM sales;
SELECT DATE_FORMAT(`Inv Date`, '%Y-%m-%d') FROM sales;
SELECT DATEDIFF('2011-01-29', `Inv Date`) FROM sales;
SELECT ADDDATE(`Inv Date`, INTERVAL 5 DAY) FROM sales; 
SELECT `Product Name`,
CASE
WHEN Quantity >= 3 THEN 'Bulk Order'
 ELSE 'Normal'
END AS Order_Type
FROM sales;
SELECT IF(Quantity > 1, 'Multiple', 'Single') FROM sales;
SELECT `Sales Zone`, SUM(Revenue) FROM sales GROUP BY `Sales Zone`;
SELECT `Product Name`, SUM(Quantity) FROM sales GROUP BY `Product Name` HAVING SUM(Quantity) > 3;
SELECT * FROM  sales WHERE Country = 'Germany' AND Revenue  >  1000 ;
SELECT * FROM sales  WHERE  Quantity = 30 OR Quantity = 50 ; 
SELECT distinct  `Product Name`  FROM  sales ;
SELECT * FROM sales where Revenue > 2000;
