SELECT 
    c.category_name,
    COUNT(p.product_id) AS unique_items,
    SUM(i.current_quantity) AS total_stock_on_hand,
    SUM(i.current_quantity * p.unit_price) AS category_valuation
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN inventory i ON p.product_id = i.product_id
GROUP BY c.category_name
ORDER BY category_valuation DESC;