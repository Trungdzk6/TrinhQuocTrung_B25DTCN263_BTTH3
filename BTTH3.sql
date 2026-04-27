SELECT 
    SUM(total_amount) AS TotalRevenue
FROM Orders
WHERE status = 'completed';

SELECT 
    c.category_name AS CategoryName, 
    COUNT(p.product_id) AS TotalProducts, 
    AVG(p.price) AS AveragePrice
FROM Categories c
LEFT JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_name;

SELECT 
    c.customer_name AS CustomerName, 
    SUM(o.total_amount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY c.customer_name
HAVING SUM(o.total_amount) > 500000;

SELECT 
    product_name AS ProductName, 
    price AS Price
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);