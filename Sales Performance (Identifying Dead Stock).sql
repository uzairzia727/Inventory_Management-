SELECT p.product_name, p.sku, c.category_name
FROM products p
JOIN categories c USING (category_id)
LEFT JOIN stock_ledger sl ON p.product_id = sl.product_id AND sl.direction = 'OUT'
WHERE sl.ledger_id IS NULL;