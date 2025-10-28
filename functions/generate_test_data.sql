CREATE OR REPLACE FUNCTION generate_test_data(
    start_date DATE,
    end_date DATE,
    num_records INTEGER
)
RETURNS void AS $$
DECLARE
    i INTEGER;
    test_date TIMESTAMP;
    test_order_id INTEGER;
    test_product INTEGER;
    test_quantity INTEGER;
BEGIN
    FOR i IN 1..num_records LOOP
        test_date := start_date
            + (random() * (end_date - start_date)) * INTERVAL '1 day'
            + (random() * INTERVAL '24 hours');

        INSERT INTO orders (order_datetime)
        VALUES (test_date)
        RETURNING order_id INTO test_order_id;

        SELECT product_id
        INTO test_product
        FROM products
        ORDER BY random()
        LIMIT 1;

        test_quantity := floor(random() * 10 + 1);

        INSERT INTO order_details (order_id, product_id, quantity)
        VALUES (test_order_id, test_product, test_quantity);
    END LOOP;
END;
$$ LANGUAGE plpgsql;
