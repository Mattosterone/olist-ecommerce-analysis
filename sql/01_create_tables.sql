CREATE TABLE customers (
	customer_id text PRIMARY KEY,
	customer_unique_id text, 
	customer_zip_code_prefix int,
	customer_city text,
	customer_state text
);

CREATE TABLE sellers (
	seller_id text PRIMARY KEY,
	seller_zip_code_prefix int,
	seller_city text,
	seller_state text
);

CREATE TABLE products (
	product_id text PRIMARY KEY,
	product_category_name text,
	product_name_lenght int,
	product_description_lenght int,
	product_photos_qty int,
	product_weight_g int,
	product_length_cm int,
	product_height_cm int,
	product_width_cm int
);

CREATE TABLE orders (
	order_id text PRIMARY KEY,
	customer_id text,
	order_status text,
	order_purchase_timestamp timestamp,
	order_approved_at timestamp,
	order_delivered_carrier_date timestamp,
	order_delivered_customer_date timestamp,
	order_estimated_delivery_date timestamp
);

CREATE TABLE order_items (
	order_id text,
	order_item_id int,
	product_id text,
	seller_id text,
	shipping_limiting_date timestamp,
	price numeric(10,2),
	freight_value numeric(10,2)
);

CREATE TABLE order_payment (
	order_id text,
	payment_sequential int,
	payment_type text,
	payment_installments int,
	payment_value numeric(10,2)
);

CREATE TABLE order_review (
	review_id text,
	order_id text,
	review_score int,
	review_comment_title text,
	review_comment_message text,
	review_creation_date timestamp,
	review_answer_timestamp timestamp
);

CREATE TABLE geolocation (
	geolocation_zip_code_prefix int,
	geolocation_lat double precision,
	geolocation_lng double precision,
 	geolocation_city text,
	geolocation_state text
);

CREATE TABLE product_category_name_translation (
	product_category_name text,
	product_category_name_english text
);


-- Fix some points
-- Incorrect data types for zip
ALTER TABLE customers
ALTER COLUMN customer_zip_code_prefix TYPE text
USING LPAD(customer_zip_code_prefix::text, 5, '0');

ALTER TABLE geolocation
ALTER COLUMN geolocation_zip_code_prefix TYPE text
USING LPAD(geolocation_zip_code_prefix::text, 5, '0');

ALTER TABLE sellers
ALTER COLUMN seller_zip_code_prefix TYPE text
USING LPAD(seller_zip_code_prefix::text, 5, '0');

-- wrong name for shipping_limit_date
ALTER TABLE order_items
RENAME COLUMN shipping_limiting_date TO shipping_limit_date;