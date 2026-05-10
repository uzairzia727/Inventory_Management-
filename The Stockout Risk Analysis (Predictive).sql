SELECT 
    p.product_name,
    i.current_quantity,
    p.reorder_level,
    (p.reorder_level * 2 - i.current_quantity) AS units_to_order,
    ((p.reorder_level * 2 - i.current_quantity) * p.unit_price) AS estimated_cost
FROM products p
JOIN inventory i ON p.product_id = i.product_id
WHERE i.current_quantity <= p.reorder_level
ORDER BY estimated_cost DESC;