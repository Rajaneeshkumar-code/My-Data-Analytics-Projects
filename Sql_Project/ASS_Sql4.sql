---  Task 1. Audit and clean the customer data  
     -- Output 1
SELECT COUNT(*) AS customer_rows,
    COUNT(DISTINCT email) AS distinct_emails_as_stored,
    COUNT(DISTINCT LOWER(TRIM(email))
    ) AS distinct_clean_emails,
    COUNT(DISTINCT country) AS country_spellings
FROM `shop_solo.customers`;
---Create cleaned customer view
CREATE OR REPLACE VIEW shop_solo.v_customers_clean AS
WITH base AS( SELECT customer_id, email,
        LOWER(TRIM(email)) AS cleaned_email,
        CASE  WHEN LOWER(TRIM(country)) IN ('india','in') THEN 'India'
            WHEN LOWER(TRIM(country)) IN ('united states','usa','us','u.s.a','u.s.')
                 THEN 'United States'
            WHEN LOWER(TRIM(country)) IN
                 ('united kingdom','uk','u.k.','england','great britain','britain')
                 THEN 'United Kingdom'
            WHEN LOWER(TRIM(country)) IN
                 ('germany','de')
                 THEN 'Germany'
            WHEN LOWER(TRIM(country)) IN
                 ('australia','au')
                 THEN 'Australia'  ELSE 'Unknown'
        END AS country_std,signup_date, acquisition_channel
    FROM shop_solo.customers
),

customer_keys AS
(SELECT  *,  MIN(customer_id) OVER(
            PARTITION BY cleaned_email
        ) AS customer_key
    FROM base
)
SELECT customer_id, customer_key,cleaned_email AS email,
    country_std AS country, signup_date,acquisition_channel
FROM customer_keys;

-- Output 2
--- Unique customers by standardised country
SELECT country,COUNT(DISTINCT customer_key) AS unique_customers
FROM shop_solo.v_customers_clean GROUP BY country
ORDER BY unique_customers DESC;


-- Task 2. Reconcile 2025 revenue to Finance

--  Output 1: Revenue Bridge

WITH revenue_bridge AS (
    -- 1. Gross Sales
    SELECT 1 AS seq, 'Gross Sales' AS step,
        SUM(oi.qty * oi.unit_price) AS amount
    FROM `shop_solo.orders` o  JOIN `shop_solo.order_items` oi
        ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
    UNION ALL
    -- 2. Less Discounts
    SELECT   2, 'Less Discounts', -SUM(oi.qty * oi.discount)
    FROM `shop_solo.orders` o
    JOIN `shop_solo.order_items` oi  ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
    UNION ALL
    -- 3. Less Cancelled Orders (net of discount)
    SELECT   3,'Less Cancelled Orders',
        -SUM(oi.qty * (oi.unit_price - oi.discount))
    FROM `shop_solo.orders`  o
    JOIN `shop_solo.order_items`  oi
        ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
      AND o.status = 'Cancelled'
    UNION ALL
    -- 4. Less Returned Orders (net of discount)
    SELECT  4,'Less Returned Orders',
        -SUM(oi.qty * (oi.unit_price - oi.discount))
    FROM `shop_solo.orders` o
    JOIN `shop_solo.order_items` oi
        ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
      AND o.status = 'Returned'
    UNION ALL
    -- 5. Net Revenue (Completed)
    SELECT  5,'Net Revenue',SUM(oi.qty * (oi.unit_price - oi.discount))
    FROM `shop_solo.orders` o
    JOIN `shop_solo.order_items` oi
        ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
      AND o.status = 'Completed'
)
SELECT step,ROUND(amount, 2) AS amount
FROM revenue_bridge ORDER BY seq;

--  Output 2: Reconciliation


WITH revenue_bridge AS (SELECT 1 AS seq,
        SUM(oi.qty * oi.unit_price) AS amount
    FROM `shop_solo.orders` o  JOIN `shop_solo.order_items` oi
        ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
    UNION ALL
    SELECT  2, -SUM(oi.qty * oi.discount)
    FROM `shop_solo.orders` o
    JOIN `shop_solo.order_items` oi  ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
    UNION ALL
    SELECT   3, -SUM(oi.qty * (oi.unit_price - oi.discount) )
    FROM `shop_solo.orders` o
    JOIN `shop_solo.order_items` oi
        ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
      AND o.status = 'Cancelled'
    UNION ALL
    SELECT  4, -SUM(oi.qty * (oi.unit_price - oi.discount))
    FROM `shop_solo.orders` o
    JOIN `shop_solo.order_items` oi
        ON o.order_id = oi.order_id
    WHERE EXTRACT(YEAR FROM o.order_date) = 2025
      AND o.status = 'Returned'
),

bridge_total AS (
 SELECT ROUND(SUM(amount), 2) AS bridge_total FROM revenue_bridge
)
SELECT  bridge_total.bridge_total, 12296235.10 AS finance_total,
     ROUND( bridge_total.bridge_total - 12296235.10,2) AS difference
FROM bridge_total;

---   Task 3. Monthly revenue with MoM and YoY growth 
WITH monthly_revenue AS(SELECT DATE_TRUNC(o.order_date, MONTH) AS month,
        ROUND( SUM(oi.qty * (oi.unit_price - oi.discount)),2) AS net_revenue
    FROM `shop_solo.orders` o JOIN `shop_solo.order_items` oi
        ON o.order_id = oi.order_id
    WHERE o.status = 'Completed' AND o.order_date >= '2024-01-01'
      AND o.order_date < '2026-01-01' GROUP BY 1
)
SELECT month,net_revenue,
    ROUND(SAFE_DIVIDE(net_revenue -
            LAG(net_revenue) OVER (ORDER BY month),
            LAG(net_revenue) OVER (ORDER BY month)
        ) * 100,1) AS mom_pct,
    ROUND(SAFE_DIVIDE(net_revenue -LAG(net_revenue,12) OVER (ORDER BY month),
            LAG(net_revenue,12) OVER (ORDER BY month)) * 100,1) AS yoy_pct
FROM monthly_revenue
ORDER BY month;

-- Task 4. Top 3 products in each category 
WITH product_revenue AS
(SELECT p.category,p.product_name, ROUND(SUM(oi.qty * (oi.unit_price - oi.discount)
            ),2) AS net_revenue
    FROM `shop_solo.orders` o  JOIN `shop_solo.order_items` oi
        ON o.order_id = oi.order_id
    JOIN `shop_solo.products` p ON oi.product_id = p.product_id
    WHERE o.status = 'Completed'
      AND EXTRACT(YEAR FROM o.order_date) = 2025
    GROUP BY p.category, p.product_name
),
category_totals AS( SELECT  category,SUM(net_revenue) AS category_revenue
    FROM product_revenue GROUP BY category
),
ranked_products AS ( SELECT pr.category,pr.product_name,pr.net_revenue,ct.category_revenue,
        ROW_NUMBER() OVER (PARTITION BY pr.category   ORDER BY pr.net_revenue DESC,
        pr.product_name ASC) AS product_rank
    FROM product_revenue pr JOIN category_totals ct
        ON pr.category = ct.category
)
SELECT category,product_rank,product_name,ROUND(net_revenue,2) AS net_revenue,
    ROUND(100 * SAFE_DIVIDE(net_revenue,category_revenue),1) AS pct_of_category
FROM ranked_products WHERE product_rank <= 3
ORDER BY category,product_rank;

--- Task 5. Customer cohort retention
WITH customer_orders AS (SELECT DISTINCT vc.customer_key,
        DATE_TRUNC(o.order_date, MONTH) AS order_month
    FROM `shop_solo.orders` o JOIN `shop_solo.v_customers_clean` vc
        ON o.customer_id = vc.customer_id
    WHERE o.status = 'Completed'
),
cohorts AS (SELECT customer_key,MIN(order_month) AS cohort_month
    FROM customer_orders GROUP BY customer_key
),
customer_activity AS (SELECT c.customer_key, c.cohort_month,co.order_month,
        DATE_DIFF(co.order_month, c.cohort_month, MONTH) AS months_after
    FROM cohorts c JOIN customer_orders co
        ON c.customer_key = co.customer_key
),
cohort_sizes AS (SELECT cohort_month,COUNT(*) AS cohort_size FROM cohorts
    WHERE cohort_month BETWEEN '2024-01-01' AND '2024-06-01' GROUP BY cohort_month
),
retention_counts AS (SELECT cohort_month,
        COUNT(DISTINCT IF(months_after = 1, customer_key, NULL)) AS m1_customers,
        COUNT(DISTINCT IF(months_after = 2, customer_key, NULL)) AS m2_customers,
        COUNT(DISTINCT IF(months_after = 3, customer_key, NULL)) AS m3_customers,
        COUNT(DISTINCT IF(months_after = 6, customer_key, NULL)) AS m6_customers
    FROM customer_activity WHERE cohort_month BETWEEN '2024-01-01' AND '2024-06-01'
    GROUP BY cohort_month
)
SELECT cs.cohort_month,cs.cohort_size,ROUND(
        100 * SAFE_DIVIDE(rc.m1_customers, cs.cohort_size),1) AS m1,
    ROUND(00 * SAFE_DIVIDE(rc.m2_customers, cs.cohort_size),1) AS m2,
    ROUND(100 * SAFE_DIVIDE(rc.m3_customers, cs.cohort_size),1) AS m3,
    ROUND(100 * SAFE_DIVIDE(rc.m6_customers, cs.cohort_size),1) AS m6
FROM cohort_sizes cs LEFT JOIN retention_counts rc
    ON cs.cohort_month = rc.cohort_month ORDER BY cs.cohort_month;
--- Task 6. 
WITH session_flags AS (SELECT ws.medium,ws.device,ws.session_id,
        MAX(CASE WHEN fe.event_type = 'add_to_cart' THEN 1 ELSE 0 END) AS has_cart,
        MAX(CASE WHEN fe.event_type = 'checkout' THEN 1 ELSE 0 END) AS has_checkout,
        MAX(CASE WHEN fe.event_type = 'purchase' THEN 1 ELSE 0 END) AS has_purchase
    FROM `shop_solo.web_sessions` ws LEFT JOIN `shop_solo.funnel_events` fe
        ON ws.session_id = fe.session_id
    GROUP BY ws.medium, ws.device,ws.session_id
)
SELECT medium, device,COUNT(*) AS sessions,
    ROUND(100 * SAFE_DIVIDE(SUM(has_cart),COUNT(*)),
        2) AS cart_rate_pct,
    ROUND(100 * SAFE_DIVIDE(SUM(has_checkout),SUM(has_cart)),2) AS checkout_of_cart_pct,
    ROUND(100 * SAFE_DIVIDE(SUM(has_purchase),SUM(has_checkout)),2) AS purchase_of_checkout_pct,
    ROUND(100 * SAFE_DIVIDE(SUM(has_purchase),COUNT(*)),2) AS overall_conversion_pct
FROM session_flags GROUP BY medium, device HAVING COUNT(*) >= 100
ORDER BY overall_conversion_pct DESC,sessions DESC;
---  After executing the query:
/* 1. Find the lowest percentage stage among:
          cart_rate_pct
          checkout_of_cart_pct
          purchase_of_checkout_pct

 2. The first row of the result (highest overall_conversion_pct) is the best medium-device combination.
 */

-- Task 7.  Marketing efficiency: CAC and 90-day return by channel 
WITH customer_map AS (SELECT customer_id, customer_key,acquisition_channel,signup_date
    FROM `shop_solo.v_customers_clean`
),
channel_spend AS (SELECT channel,SUM(spend) AS spend
    FROM `shop_solo.marketing_spend` GROUP BY channel
),
new_customers AS (SELECT acquisition_channel AS channel,
        COUNT(*) AS new_customers FROM customer_map
    WHERE customer_id = customer_key GROUP BY acquisition_channel
),
revenue_90d AS (SELECT cm.acquisition_channel AS channel,
        SUM(oi.qty * (oi.unit_price - oi.discount)) AS revenue_90d
    FROM customer_map cm JOIN customer_map cm2
        ON cm.customer_key = cm2.customer_key
    JOIN `shop_solo.orders` o  ON cm2.customer_id = o.customer_id
    JOIN `shop_solo.order_items` oi ON o.order_id = oi.order_id
    WHERE cm.customer_id = cm.customer_key
      AND o.status = 'Completed' AND o.order_date >= cm.signup_date
      AND o.order_date <= DATE_ADD(cm.signup_date, INTERVAL 90 DAY)
    GROUP BY cm.acquisition_channel
)
SELECT nc.channel, nc.new_customers,ROUND(cs.spend,0) AS spend,
    ROUND(SAFE_DIVIDE(cs.spend, nc.new_customers),0) AS cac,
    ROUND(r.revenue_90d,0) AS revenue_90d,
    ROUND(SAFE_DIVIDE(r.revenue_90d, cs.spend),2) AS roas_90d
FROM new_customers nc LEFT JOIN channel_spend cs
    ON nc.channel = cs.channel LEFT JOIN revenue_90d r ON nc.channel = r.channel
ORDER BY  CASE WHEN cs.spend IS NULL THEN 1 ELSE 0 END,    roas_90d DESC;

---- Task 8. RFM customer segments and the executive summary 
WITH customer_metrics AS (SELECT  vc.customer_key,DATE_DIFF(DATE '2025-12-31',
 MAX(o.order_date),DAY ) AS recency,COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.qty * (oi.unit_price - oi.discount)) AS monetary
    FROM `shop_solo.v_customers_clean` vc
    JOIN `shop_solo.orders` o   ON vc.customer_id = o.customer_id
    JOIN `shop_solo.order_items` oi ON o.order_id = oi.order_id
    WHERE o.status = 'Completed'  GROUP BY vc.customer_key
),

rfm_scores AS (SELECT customer_key,recency, frequency,monetary,
        5 - NTILE(4) OVER (ORDER BY recency ASC, customer_key) AS r_score,
        NTILE(4) OVER (ORDER BY frequency ASC, customer_key) AS f_score,
        NTILE(4) OVER (ORDER BY monetary ASC, customer_key) AS m_score
    FROM customer_metrics
),

customer_segments AS (SELECT customer_key, monetary,
        CASE WHEN r_score >= 3  AND f_score >= 3 AND m_score >= 3  THEN 'Champions'
            WHEN r_score >= 3 AND f_score >= 2 THEN 'Loyal'
            WHEN r_score <= 2 AND f_score >= 3 THEN 'At Risk'
            WHEN r_score = 1 AND f_score = 1  THEN 'Lost'
            ELSE 'Others' END AS segment FROM rfm_scores
 ),
segment_summary AS (SELECT segment,COUNT(*) AS customers,SUM(monetary) AS revenue
    FROM customer_segments GROUP BY segment
)
SELECT segment,customers,ROUND(100 * SAFE_DIVIDE( customers,SUM(customers) 
OVER ()),1) AS pct_customers,ROUND(revenue, 0) AS revenue,
    ROUND(100 * SAFE_DIVIDE(revenue,SUM(revenue) OVER ()),1) AS pct_revenue
FROM segment_summary ORDER BY revenue DESC;

---Executive Summary

/* 
Our net revenue has increased from 8,506,951 in 2024 to 12,296,235 in 2025, representing a growth of 45%. Email marketing is performing better than influencer campaigns,
 and the 342 customers in our 'Champions' segment generate 42.3% of the total revenue. 
*/









