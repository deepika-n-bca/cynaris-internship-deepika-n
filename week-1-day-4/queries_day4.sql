SELECT
    id,
    product,
    region,
    amount
FROM sales
WHERE amount > (
    SELECT AVG(amount)
    FROM sales
);



WITH regional_product_sales AS (
    SELECT
        region,
        product,
        SUM(amount) AS total_sales
    FROM sales
    GROUP BY region, product
)

SELECT
    r1.region,
    r1.product,
    r1.total_sales
FROM regional_product_sales r1
WHERE r1.total_sales = (
    SELECT MAX(r2.total_sales)
    FROM regional_product_sales r2
    WHERE r2.region = r1.region
)
ORDER BY r1.region;



SELECT
    region,
    SUM(amount) AS total_sales
FROM sales
GROUP BY region
HAVING SUM(amount) > (
    SELECT AVG(region_total)
    FROM (
        SELECT SUM(amount) AS region_total
        FROM sales
        GROUP BY region
    ) AS regional_totals
);




WITH regional_totals AS (
    SELECT
        region,
        SUM(amount) AS total_sales
    FROM sales
    GROUP BY region
)

SELECT
    region,
    total_sales
FROM regional_totals
WHERE total_sales > (
    SELECT AVG(total_sales)
    FROM regional_totals
);




WITH monthly_sales AS (
    SELECT
        region,
        strftime('%Y-%m', sale_date) AS sales_month,
        SUM(amount) AS monthly_total
    FROM sales
    GROUP BY region, strftime('%Y-%m', sale_date)
),

region_average AS (
    SELECT
        region,
        AVG(monthly_total) AS average_monthly_sales
    FROM monthly_sales
    GROUP BY region
)

SELECT
    m.region,
    m.sales_month,
    m.monthly_total,
    r.average_monthly_sales
FROM monthly_sales m
JOIN region_average r
    ON m.region = r.region
WHERE m.monthly_total > r.average_monthly_sales
ORDER BY m.region, m.sales_month;
