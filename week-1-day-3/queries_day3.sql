CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    region VARCHAR(50),
    category VARCHAR(50),
    product VARCHAR(100),
    amount DECIMAL(10,2),
    quantity INT,
    sale_date DATE
);



INSERT INTO Sales VALUES
(1, 'North', 'Electronics', 'Laptop', 50000, 2, '2026-01-10'),
(2, 'South', 'Furniture', 'Chair', 5000, 5, '2026-01-15'),
(3, 'East', 'Electronics', 'Mobile', 20000, 3, '2026-02-05'),
(4, 'West', 'Clothing', 'Shirt', 2000, 10, '2026-02-12'),
(5, 'North', 'Furniture', 'Table', 10000, 2, '2026-03-08'),
(6, 'South', 'Electronics', 'Laptop', 45000, 1, '2026-03-15'),
(7, 'East', 'Clothing', 'Shoes', 3000, 4, '2026-04-10'),
(8, 'West', 'Furniture', 'Sofa', 25000, 1, '2026-04-20'),
(9, 'North', 'Electronics', 'Mobile', 15000, 2, '2026-05-05'),
(10, 'South', 'Clothing', 'Shirt', 2500, 6, '2026-05-18');



SELECT COUNT(*) AS total_sales
FROM Sales;



SELECT SUM(amount) AS total_revenue
FROM Sales;



SELECT AVG(amount) AS average_sales
FROM Sales;



SELECT MAX(amount) AS highest_sale
FROM Sales;



SELECT MIN(amount) AS lowest_sale
FROM Sales;



SELECT SUM(quantity) AS total_quantity
FROM Sales;



SELECT COUNT(DISTINCT region) AS total_regions
FROM Sales;



SELECT AVG(quantity) AS average_quantity
FROM Sales;



SELECT
    region,
    COUNT(*) AS total_sales,
    SUM(amount) AS total_revenue
FROM Sales
GROUP BY region;



SELECT
    category,
    COUNT(*) AS total_sales,
    SUM(amount) AS total_revenue
FROM Sales
GROUP BY category;



SELECT
    MONTH(sale_date) AS sale_month,
    SUM(amount) AS monthly_revenue,
    COUNT(*) AS total_sales
FROM Sales
GROUP BY MONTH(sale_date)
ORDER BY sale_month;


SELECT
    region,
    SUM(amount) AS total_revenue
FROM Sales
GROUP BY region
HAVING SUM(amount) > 30000;



SELECT
    sale_id,
    region,
    amount,
    SUM(amount) OVER (
        ORDER BY sale_date, sale_id
    ) AS running_total
FROM Sales
ORDER BY sale_date, sale_id;
