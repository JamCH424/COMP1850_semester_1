SELECT m.name, m.item_id FROM menu_items m LEFT JOIN order_items o ON m.item_id = o.item_id WHERE o.order_id IS NULL;

SELECT o.order_id, c.customer_id FROM reviews r RIGHT JOIN orders o ON r.order_id = o.order_id LEFT JOIN customers c ON o.customer_id = c.customer_ID WHERE r.review_id IS NULL;

SELECT c.name, c.email FROM customers c LEFT JOIN loyalty_accounts la ON c.customer_id = la.customer_id WHERE la.customer_id IS NULL;