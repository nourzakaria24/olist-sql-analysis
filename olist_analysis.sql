-- Q1: Which states have the most customers?
SELECT TOP 10 customer_state, COUNT(*) AS customers_count
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY customers_count DESC;

-- Q2: What are the top 3 product categories by revenue?
SELECT order_status, COUNT(*) AS orders_count
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY orders_count DESC;

-- Q3: What are the top 10 best-selling products?
SELECT TOP 10 product_id, COUNT(*) AS times_sold
FROM olist_order_items_dataset
GROUP BY product_id
ORDER BY times_sold DESC;

-- Q4: What is the total revenue?
SELECT SUM(CAST(price AS DECIMAL(10,2))) AS total_revenue
FROM olist_order_items_dataset;

--Q5: What are the top 10 product categories by items sold?
SELECT TOP 10 
    p.product_category_name,
    COUNT(*) AS items_sold
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY items_sold DESC;

--Q6: What are the top 10 states by revenue?
SELECT TOP 10 
    c.customer_state,
    SUM(CAST(oi.price AS DECIMAL(10,2))) AS revenue
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id
INNER JOIN olist_order_items_dataset AS oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC;

--Q7: What are the top 3 product categories by revenue?
WITH category_revenue AS (
    SELECT 
        p.product_category_name,
        SUM(CAST(oi.price AS DECIMAL(10,2))) AS revenue
    FROM olist_order_items_dataset AS oi
    INNER JOIN olist_products_dataset AS p
        ON oi.product_id = p.product_id
    GROUP BY p.product_category_name
)
SELECT TOP 3 product_category_name, revenue
FROM category_revenue
ORDER BY revenue DESC;

--Q8: How do states rank by revenue?
WITH state_revenue AS (
    SELECT 
        c.customer_state,
        SUM(CAST(oi.price AS DECIMAL(10,2))) AS revenue
    FROM olist_customers_dataset AS c
    INNER JOIN olist_orders_dataset AS o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_items_dataset AS oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_state
)
SELECT 
    customer_state,
    revenue,
    RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM state_revenue;


--Q9: What are the top 3 best-selling products in each category?
WITH product_sales AS (
    SELECT 
        p.product_category_name,
        oi.product_id,
        COUNT(*) AS times_sold
    FROM olist_order_items_dataset AS oi
    INNER JOIN olist_products_dataset AS p
        ON oi.product_id = p.product_id
    GROUP BY p.product_category_name, oi.product_id
),
ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY product_category_name 
            ORDER BY times_sold DESC
        ) AS rn
    FROM product_sales
)
SELECT product_category_name, product_id, times_sold, rn
FROM ranked
WHERE rn <= 3
ORDER BY product_category_name, rn;

--Q10: What is the monthly revenue trend?
SELECT 
    FORMAT(CAST(o.order_purchase_timestamp AS DATETIME), 'yyyy-MM') AS order_month,
    SUM(CAST(oi.price AS DECIMAL(10,2))) AS revenue
FROM olist_orders_dataset AS o
INNER JOIN olist_order_items_dataset AS oi
    ON o.order_id = oi.order_id
GROUP BY FORMAT(CAST(o.order_purchase_timestamp AS DATETIME), 'yyyy-MM')
ORDER BY order_month;

--Q11: How does revenue change compared to the previous month?
WITH monthly AS (
    SELECT 
        FORMAT(CAST(o.order_purchase_timestamp AS DATETIME), 'yyyy-MM') AS order_month,
        SUM(CAST(oi.price AS DECIMAL(10,2))) AS revenue
    FROM olist_orders_dataset AS o
    INNER JOIN olist_order_items_dataset AS oi
        ON o.order_id = oi.order_id
    GROUP BY FORMAT(CAST(o.order_purchase_timestamp AS DATETIME), 'yyyy-MM')
)
SELECT 
    order_month,
    revenue,
    LAG(revenue) OVER (ORDER BY order_month) AS previous_month,
    revenue - LAG(revenue) OVER (ORDER BY order_month) AS change
FROM monthly
ORDER BY order_month;
