-- 1. Rows versus distinct shipments 
SELECT 
  COUNT(*)                     AS rows_in_table, 
  COUNT(DISTINCT shipment_id)  AS distinct_shipments, 
  COUNT(*) - COUNT(DISTINCT shipment_id) AS duplicate_rows 
FROM logistics_guided.shipments;