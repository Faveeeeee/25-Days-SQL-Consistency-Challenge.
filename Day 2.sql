-- Apple's Supplier Performance Metrics.
-- Difficulty: Medium
-- Question 1 0f 3: We want to know who our most active suppliers are. Identify the top 5 suppliers based on the total
-- volume of components delivered in October 2024.

-- Table Schema
-- Table 1 : supplier_deliveries
  -- supplier_id : INTEGER
  -- delivery_date : DATE
  -- component_count : INTEGER
  -- manufacturing_region : VARCHAR
  
-- Table 2 : suppliers
  -- supplier_id : INTEGER
  -- supplier_name : VARCHAR

-- Question 1 Solution
SELECT supplier_name, SUM(component_count) AS total_volume
FROM supplier_deliveries
JOIN suppliers ON supplier_deliveries.supplier_id = suppliers.supplier_id
WHERE delivery_date LIKE '2024-10%'
GROUP BY supplier_name
ORDER BY total_volume DESC
LIMIT 5

