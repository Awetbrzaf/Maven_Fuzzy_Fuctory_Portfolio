select * from products;
select * from orders;
select * from order_item_refunds;
select * from order_items;
select * from website_pageviews;
select * from website_sessions;



select 
    count(*) as total_orders,
    count(distinct order_id) as unique_orders,
    count(*) - count(DISTINCT order_id) AS duplicate_orders
from orders;

select 
    count(*) as total_website_sessions,
    count(distinct website_session_id) as unique_sessions,
    count(*) - count(DISTINCT website_session_id) AS duplicate_sessions
from website_sessions;

select 
    count(*) as total_website_pageviews,
    count(distinct website_pageview_id) as unique_pageviews,
    count(*) - count(DISTINCT website_pageview_id) AS duplicate_pageviews
from website_pageviews;

select 
    count(*) as total_order_items,
    count(distinct order_item_id) as unique_order_items,
    count(*) - count(DISTINCT order_item_id) AS duplicate_order_items
from order_items;

select 
    count(*) as total_order_item_refunds,
    count(distinct order_item_refund_id) as unique_order_item_refunds,
    count(*) - count(DISTINCT order_item_refund_id) AS duplicate_order_item_refunds
from order_item_refunds;

SELECT
  key AS column_name,
  COUNT(*) AS total_rows,
  COUNT(*) FILTER (WHERE value IS NULL)                                          AS real_nulls,
  COUNT(*) FILTER (WHERE TRIM(value) = '')                                       AS empty_text,
  COUNT(*) FILTER (WHERE UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS text_null,
  COUNT(*) FILTER (WHERE value IS NULL
                      OR TRIM(value) = ''
                      OR UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS total_missing
FROM orders t,
     jsonb_each_text(to_jsonb(t))
GROUP BY key
ORDER BY key;

SELECT
  key AS column_name,
  COUNT(*) AS total_rows,
  COUNT(*) FILTER (WHERE value IS NULL)                                          AS real_nulls,
  COUNT(*) FILTER (WHERE TRIM(value) = '')                                       AS empty_text,
  COUNT(*) FILTER (WHERE UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS text_null,
  COUNT(*) FILTER (WHERE value IS NULL
                      OR TRIM(value) = ''
                      OR UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS total_missing
FROM order_items t,
     jsonb_each_text(to_jsonb(t))
GROUP BY key
ORDER BY key;

SELECT
  key AS column_name,
  COUNT(*) AS total_rows,
  COUNT(*) FILTER (WHERE value IS NULL)                                          AS real_nulls,
  COUNT(*) FILTER (WHERE TRIM(value) = '')                                       AS empty_text,
  COUNT(*) FILTER (WHERE UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS text_null,
  COUNT(*) FILTER (WHERE value IS NULL
                      OR TRIM(value) = ''
                      OR UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS total_missing
FROM website_pageviews t,
     jsonb_each_text(to_jsonb(t))
GROUP BY key
ORDER BY key;

SELECT
  key AS column_name,
  COUNT(*)                                                         AS total_rows,
  COUNT(*) FILTER (WHERE value IS NULL)                            AS real_nulls,
  COUNT(*) FILTER (WHERE TRIM(value) = '')                         AS empty_text,
  COUNT(*) FILTER (WHERE UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS text_null
FROM website_sessions t,
     jsonb_each_text(to_jsonb(t))
GROUP BY key
ORDER BY key;

SELECT
  key AS column_name,
  COUNT(*) AS total_rows,
  COUNT(*) FILTER (WHERE value IS NULL)                                          AS real_nulls,
  COUNT(*) FILTER (WHERE TRIM(value) = '')                                       AS empty_text,
  COUNT(*) FILTER (WHERE UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS text_null,
  COUNT(*) FILTER (WHERE value IS NULL
                      OR TRIM(value) = ''
                      OR UPPER(TRIM(value)) IN ('NULL','NA','N/A','NAN','NONE')) AS total_missing
FROM order_item_refunds t,
     jsonb_each_text(to_jsonb(t))
GROUP BY key
ORDER BY key;

select sum(price_usd) as total_revenue from orders;
select count(distinct order_id) AS total_orders from orders;
SELECT ROUND(AVG(price_usd), 2) AS avg_order_value FROM orders;
SELECT
  SUM(price_usd - cogs_usd) AS gross_profit
FROM orders;
SELECT
  EXTRACT(YEAR FROM created_at) AS year,
  SUM(price_usd)                AS revenue
FROM orders
GROUP BY 1
ORDER BY 1;


SELECT
  TO_CHAR(created_at, 'YYYY-"Q"Q') AS quarter,
  SUM(price_usd)                   AS revenue
FROM orders
GROUP BY 1
ORDER BY 1; 


WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', created_at)::date AS sales_month,
         COUNT(DISTINCT order_id)              AS orders,
        SUM(price_usd) AS total_revenue
    FROM orders
    GROUP BY DATE_TRUNC('month', created_at)
)

SELECT *
FROM monthly_revenue
ORDER BY sales_month;


select
    ws.utm_source As utm_source,
  count(DISTINCT o.order_id) As Total_Sales,
  sum(o.price_usd) As Total_Revenue
  from  orders o
Left JOIN website_sessions ws
  on o.website_session_id = ws.website_session_id
group by 1
order by 3 desc;

SELECT
    p.product_name,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.price_usd), 2) AS total_item_revenue
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_items_sold DESC;


SELECT
    o.order_id,
    o.created_at,
    ws.utm_source,
    ws.utm_campaign,
    ws.device_type,
    p.product_name,
    oi.product_id,
    oi.price_usd AS item_revenue
FROM orders AS o

INNER JOIN website_sessions AS ws
    ON o.website_session_id = ws.website_session_id

INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id

INNER JOIN products AS p
    ON oi.product_id = p.product_id;


SELECT
    ws.website_session_id,
    ws.user_id,
    ws.utm_source,
    COUNT(DISTINCT wp.website_pageview_id) AS total_pageviews,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM website_sessions AS ws

LEFT JOIN website_pageviews AS wp
    ON ws.website_session_id = wp.website_session_id

LEFT JOIN orders AS o
    ON ws.website_session_id = o.website_session_id

GROUP BY
    ws.website_session_id,
    ws.user_id,
    ws.utm_source

ORDER BY total_pageviews DESC;

SELECT
    p.product_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.price_usd), 2) AS item_revenue,
    ROUND(SUM(r.refund_amount_usd), 2) AS total_refunds
FROM orders AS o

INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id

INNER JOIN products AS p
    ON oi.product_id = p.product_id

LEFT JOIN order_item_refunds AS r
    ON oi.order_item_id = r.order_item_id

GROUP BY p.product_name
ORDER BY item_revenue DESC;

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT ws.website_session_id) AS total_sessions,

    ROUND(
        COUNT(DISTINCT o.order_id)::NUMERIC
        / NULLIF(COUNT(DISTINCT ws.website_session_id), 0)
        * 100, 2
    ) AS conversion_rate
FROM website_sessions AS ws
LEFT JOIN orders AS o
    ON ws.website_session_id = o.website_session_id;


SELECT
    COUNT(DISTINCT oi.order_item_id) AS total_items,
    COUNT(DISTINCT r.order_item_refund_id) AS refunded_items,

    ROUND(
        COUNT(DISTINCT r.order_item_refund_id)::NUMERIC
        / NULLIF(COUNT(DISTINCT oi.order_item_id), 0)
        * 100, 2 
    ) AS refund_rate
FROM order_items AS oi
LEFT JOIN order_item_refunds AS r
    ON oi.order_item_id = r.order_item_id;

SELECT
    ROUND(SUM(price_usd), 2) AS total_revenue,
    ROUND(SUM(cogs_usd), 2) AS total_cogs,

    ROUND(
        (SUM(price_usd) - SUM(cogs_usd))
        / NULLIF(SUM(price_usd), 0) * 100, 2
    ) AS gross_profit_margin
FROM orders;



WITH customer_orders AS (
    SELECT
        user_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY user_id
)
SELECT
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE total_orders > 1
        )::NUMERIC / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS repeat_purchase_rate
FROM customer_orders;

SELECT
    order_id,
    price_usd
FROM orders
WHERE price_usd > (
    SELECT AVG(price_usd)
    FROM orders
);




SELECT
    DATE(created_at) AS order_date,
    SUM(price_usd) AS daily_revenue,
    SUM(SUM(price_usd)) OVER(
        ORDER BY DATE(created_at)
    ) AS cumulative_revenue
FROM orders
GROUP BY DATE(created_at)
ORDER BY order_date;

SELECT
    CASE
        WHEN is_repeat_session = 0 THEN 'New Visitors'
        WHEN is_repeat_session = 1 THEN 'Returning Visitors'
    END AS visitor_type,
    COUNT(DISTINCT user_id) AS visitors
FROM website_sessions
GROUP BY is_repeat_session;