CREATE OR REPLACE VIEW inventory_status_summary AS
SELECT 
    p.product_name,
    c.category_name,
    i.current_quantity,
    CASE 
        WHEN i.current_quantity = 0 THEN 'CRITICAL: OUT OF STOCK'
        WHEN i.current_quantity <= p.reorder_level THEN 'WARNING: LOW STOCK'
        ELSE 'HEALTHY'
    END AS inventory_health,
    TO_CHAR(i.last_counted, 'DD-Mon-YYYY HH24:MI') AS last_update
FROM products p
JOIN categories c USING (category_id)
JOIN inventory i USING (product_id);

-- To see your final dashboard:
SELECT * FROM inventory_status_summary;