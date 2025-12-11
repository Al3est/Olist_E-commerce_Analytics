CREATE INDEX idx_geo_zip ON olist_geolocation(geolocation_zip_code_prefix);
CREATE INDEX idx_customer_zip ON olist_customers(customer_zip_code_prefix);
CREATE INDEX idx_seller_zip ON olist_sellers(seller_zip_code_prefix);

-- Seller with location
DROP TABLE IF EXISTS temp_seller_with_location;
CREATE TEMP TABLE temp_seller_with_location AS
SELECT DISTINCT ON (s.seller_id) s.seller_id, g.geolocation_lat as seller_geolocation_lat, g.geolocation_lng as seller_geolocation_lng, g.geolocation_state as seller_geolocation_state
FROM olist_sellers s
LEFT JOIN olist_geolocation g ON s.seller_zip_code_prefix=g.geolocation_zip_code_prefix;
CREATE INDEX idx_temp_seller_id ON temp_seller_with_location(seller_id);


-- Customer with location
DROP TABLE IF EXISTS customers_with_location;
CREATE TEMP TABLE customers_with_location AS
SELECT DISTINCT ON (c.customer_id) c.customer_id, g.geolocation_lat as customer_geolocation_lat, g.geolocation_lng as customer_geolocation_lng, g.geolocation_state as customer_geolocation_state
FROM olist_customers c
LEFT JOIN olist_geolocation g ON c.customer_zip_code_prefix=g.geolocation_zip_code_prefix;
CREATE INDEX idx_temp_customer_id ON customers_with_location(customer_id);

-- Product with english column
CREATE TEMP TABLE product_with_eng_category AS
SELECT p.product_id, p.product_photos_qty, p.product_weight_g, t.product_category_name_english
FROM olist_products p
LEFT JOIN product_category_name_translation t USING(product_category_name);

-- Review
CREATE TEMP TABLE temp_product_review AS
SELECT r.review_id, r.order_id, r.review_score, r.review_creation_date, r.review_answer_timestamp
FROM olist_order_reviews r;

CREATE TEMP TABLE orders_without_location AS
SELECT *
FROM olist_orders
LEFT JOIN olist_order_items USING(order_id)
LEFT JOIN temp_product_review USING(order_id)
LEFT JOIN olist_order_payments USING(order_id)
LEFT JOIN product_with_eng_category USING(product_id);
CREATE INDEX idx_temp_customer_id_without_location ON orders_without_location(customer_id);
CREATE INDEX idx_temp_seller_id_without_location ON orders_without_location(seller_id);

CREATE TABLE olist_full_table AS
SELECT *
FROM orders_without_location
LEFT JOIN customers_with_location USING(customer_id)
LEFT JOIN temp_seller_with_location USING(seller_id);
