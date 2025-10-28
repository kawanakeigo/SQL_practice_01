CREATE OR REPLACE FUNCTION daily_sales_summary(target_date date)
RETURNS TABLE (
	summary_date DATE,
	product_id INTEGER,
	total_quantity_sold INTEGER,
	total_sales_amount INTEGER
)
AS $$
BEGIN
DELETE FROM daily_sales_summary;
INSERT INTO daily_sales_summary(
	summary_date,
	product_id,
	total_quantity_sold,
	total_sales_amount
)

select 
	date(orders.order_datetime) as order_date,
	order_details.product_id,
	SUM(order_details.quantity) AS total_sales_quantity,
    SUM(order_details.quantity * products.price) AS total_sales_amount

FROM orders
JOIN order_details
  ON orders.order_id = order_details.order_id
JOIN products
  ON order_details.product_id = products.product_id
WHERE DATE(orders.order_datetime) = target_date
GROUP BY
    DATE(orders.order_datetime),
    order_details.product_id
ORDER BY
    order_date,
    order_details.product_id;

END;
$$ LANGUAGE plpgsql;

SELECT daily_sales_summary('2025-07-03');