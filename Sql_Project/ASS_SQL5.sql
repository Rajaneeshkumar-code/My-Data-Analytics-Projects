--Task 1. Stockout streaks (gaps and islands)
 WITH zero_stock AS (SELECT wh_id, product_id, snapshot_date,
        ROW_NUMBER() OVER (PARTITION BY wh_id, product_id  ORDER BY snapshot_date) AS rn
    FROM `supply_stretch.inventory_daily`
    WHERE on_hand = 0
),
islands AS ( SELECT wh_id,product_id,snapshot_date,
        DATE_SUB(snapshot_date, INTERVAL rn DAY) AS grp FROM zero_stock
),
streaks AS ( SELECT wh_id,product_id,MIN(snapshot_date) AS streak_start,
        MAX(snapshot_date) AS streak_end, COUNT(*) AS days_out
    FROM islands  GROUP BY wh_id, product_id, grp
)
SELECT wh_id, product_id, streak_start, streak_end, days_out FROM streaks ORDER BY
    days_out DESC,wh_id ASC,product_id ASC,streak_start ASC LIMIT 10;

--Task 2. Days of cover and reorder alerts

WITH sales_14d AS (SELECT wh_id, product_id, ROUND(SUM(units_sold) / 14.0, 1) AS avg_daily_sales
    FROM `supply_stretch.sales_daily`  WHERE sale_date BETWEEN '2025-10-15' AND '2025-10-28'
    GROUP BY wh_id, product_id),
stock_on_28oct AS ( SELECT wh_id, product_id,on_hand  FROM `supply_stretch.inventory_daily`
    WHERE snapshot_date = '2025-10-28'),
cover_calc AS (SELECT  s.wh_id, s.product_id,p.product_name, st.on_hand, s.avg_daily_sales,
        ROUND(st.on_hand / NULLIF(s.avg_daily_sales, 0), 1) AS days_of_cover,p.lead_time_days  FROM sales_14d s
    JOIN stock_on_28oct st ON s.wh_id = st.wh_id AND s.product_id = st.product_id
    JOIN `supply_stretch.products` p ON s.product_id = p.product_id
)
SELECT wh_id, product_name,on_hand, avg_daily_sales,days_of_cover,lead_time_days,
    ROUND(lead_time_days - days_of_cover, 1) AS shortfall_days FROM cover_calc WHERE days_of_cover < lead_time_days
ORDER BY  shortfall_days DESC, wh_id,product_name LIMIT 15;

-- Task 3. Supplier on-time-in-full scorecard

WITH po_metrics AS (SELECT   supplier_id,COUNTIF(received_date IS NOT NULL) AS received_orders,
        COUNTIF(received_date IS NULL) AS open_orders,
        COUNTIF(received_date IS NOT NULL AND received_date <= promised_date) AS on_time_orders,
        COUNTIF(received_date IS NOT NULL AND qty_received >= qty_ordered) AS in_full_orders,
        COUNTIF( received_date IS NOT NULL AND received_date <= promised_date AND qty_received >= qty_ordered) AS otif_orders,
        AVG(CASE WHEN received_date > promised_date  THEN DATE_DIFF(received_date, promised_date, DAY)
            END ) AS avg_days_late
    FROM `supply_stretch.purchase_orders`
    GROUP BY supplier_id
),
supplier_scorecard AS (SELECT s.supplier_id,s.supplier_name,
        p.received_orders,p.open_orders,ROUND(100.0 * p.on_time_orders / NULLIF(p.received_orders, 0),1) AS on_time_pct,
        ROUND(100.0 * p.in_full_orders / NULLIF(p.received_orders, 0),1) AS in_full_pct,
        ROUND(100.0 * p.otif_orders / NULLIF(p.received_orders, 0),1) AS otif_pct,
        ROUND(p.avg_days_late, 1) AS avg_days_late FROM po_metrics p JOIN `supply_stretch.suppliers` s  ON p.supplier_id = s.supplier_id
)
SELECT
    supplier_name, received_orders, open_orders, on_time_pct,in_full_pct, otif_pct, avg_days_late,
    NTILE(4) OVER (ORDER BY otif_pct DESC, supplier_id) AS quartile
FROM supplier_scorecard ORDER BY otif_pct DESC,supplier_id;

-- Task 4. Bill of materials explosion with a recursive CTE

     -- Output 1: Raw Parts Required for One Smart Controller

WITH RECURSIVE bom_explosion AS (
    -- Level 1: Direct children of Smart Controller (part_id = 1)
    SELECT b.child_part_id AS part_id,CAST(b.qty_per AS NUMERIC) AS total_qty FROM `supply_stretch.bom` b
    WHERE b.parent_part_id = 1   UNION ALL

    -- Lower levels: multiply quantities down the BOM tree
    SELECT  b.child_part_id AS part_id, e.total_qty * b.qty_per AS total_qty
    FROM bom_explosion e JOIN `supply_stretch.bom` b
        ON e.part_id = b.parent_part_id
),

raw_parts AS (SELECT p.part_name,SUM(e.total_qty) AS total_qty_per_controller,p.unit_cost
    FROM bom_explosion e  JOIN `supply_stretch.parts` p  ON e.part_id = p.part_id
    WHERE p.is_raw = 1  GROUP BY    p.part_name,  p.unit_cost
)

SELECT   part_name, total_qty_per_controller,unit_cost,
    ROUND(total_qty_per_controller * unit_cost, 2) AS material_cost
FROM raw_parts ORDER BY material_cost DESC, part_name;

--- Output 2: Total Material Cost of One Smart Controller

WITH RECURSIVE bom_explosion AS (SELECT  b.child_part_id AS part_id,
        CAST(b.qty_per AS NUMERIC) AS total_qty FROM `supply_stretch.bom` b  WHERE b.parent_part_id = 1   UNION ALL
    SELECT  b.child_part_id AS part_id, e.total_qty * b.qty_per AS total_qty
    FROM bom_explosion e JOIN `supply_stretch.bom` b  ON e.part_id = b.parent_part_id
),

raw_parts AS (SELECT e.part_id, SUM(e.total_qty) AS total_qty_per_controller,
        p.unit_cost FROM bom_explosion e  JOIN `supply_stretch.parts` p  ON e.part_id = p.part_id
    WHERE p.is_raw = 1    GROUP BY e.part_id, p.unit_cost
)

SELECT  ROUND( SUM(total_qty_per_controller * unit_cost),2) AS total_material_cost
FROM raw_parts;

-- Task 5. Cost-aware querying in BigQuery

      -- Step 1: Create the Optimized Table
            CREATE OR REPLACE TABLE `supply_stretch.inventory_daily_opt`  PARTITION BY snapshot_date CLUSTER BY wh_id, product_id
        AS      ELECT * FROM `supply_stretch.inventory_daily`;

     -- Step 2: Check Bytes Processed for Original Table
        SELECT *
            FROM `supply_stretch.inventory_daily`
            WHERE snapshot_date = '2025-10-28';

    -- Step 3: Check Bytes Processed for Optimized Table

    SELECT
    wh_id,
    product_id,
    on_hand
FROM `supply_stretch.inventory_daily_opt`
WHERE snapshot_date = '2025-10-28';

--- Three-Sentence Explanation

/*  The query against inventory_daily_opt processes fewer bytes because the table is partitioned by snapshot_date, allowing BigQuery to read only the partition for 28 October 2025 rather than scanning the entire table. Selecting only wh_id, product_id, and on_hand also reduces the amount of column data that must be read compared with SELECT *. On a table containing billions of rows, I would always partition by the most common date filter, cluster by frequently filtered or joined columns, and avoid selecting unnecessary columns to minimize query cost and improve performance.
  */
