-- DB
CREATE DATABASE OlistDB;
GO

USE OlistDB;
GO

-- Customer
CREATE TABLE Customers (
    customer_id NVARCHAR(50) PRIMARY KEY,
    customer_unique_id NVARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city NVARCHAR(100),
    customer_state NVARCHAR(50)  
);

-- Index เพื่อค้นหา customer ได้เร็วขึ้น
CREATE INDEX idx_customers_unique_id ON Customers(customer_unique_id);
CREATE INDEX idx_customers_city ON Customers(customer_city);
GO

-- Seller 
CREATE TABLE Sellers (
    seller_id NVARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix INT  ,
    seller_city NVARCHAR(100)  ,
    seller_state NVARCHAR(50)  \
);

CREATE INDEX idx_sellers_city ON Sellers(seller_city);
GO

-- Product
CREATE TABLE Products (
    product_id NVARCHAR(50) PRIMARY KEY,
    product_category_name NVARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

CREATE INDEX idx_products_category ON Products(product_category_name);
GO

-- Orders
CREATE TABLE Orders (
    order_id NVARCHAR(50) PRIMARY KEY,
    customer_id NVARCHAR(50),
    order_status NVARCHAR(50),
    order_purchase_timestamp DATETIME  ,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME,
    CONSTRAINT fk_orders_customers FOREIGN KEY(customer_id) REFERENCES Customers(customer_id)
);

CREATE INDEX idx_orders_customer_id ON Orders(customer_id);
CREATE INDEX idx_orders_status ON Orders(order_status);
CREATE INDEX idx_orders_purchase_date ON Orders(order_purchase_timestamp);
GO

-- Order Items
CREATE TABLE Order_Items (
    order_item_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id NVARCHAR(50),
    product_id NVARCHAR(50),
    seller_id NVARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    CONSTRAINT fk_order_items_orders FOREIGN KEY(order_id) REFERENCES Orders(order_id),
    CONSTRAINT fk_order_items_products FOREIGN KEY(product_id) REFERENCES Products(product_id),
    CONSTRAINT fk_order_items_sellers FOREIGN KEY(seller_id) REFERENCES Sellers(seller_id)
);

CREATE INDEX idx_order_items_order_id ON Order_Items(order_id);
CREATE INDEX idx_order_items_product_id ON Order_Items(product_id);
GO

-- Payments
CREATE TABLE Payments (
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id NVARCHAR(50),
    payment_sequential INT,
    payment_type NVARCHAR(50),
    payment_installments INT,
    payment_value DECIMAL(10,2),
    CONSTRAINT fk_payments_orders FOREIGN KEY(order_id) REFERENCES Orders(order_id)
);

CREATE INDEX idx_payments_order_id ON Payments(order_id);
CREATE INDEX idx_payments_type ON Payments(payment_type);
GO

-- Review
CREATE TABLE Reviews (
    review_id NVARCHAR(50),
    order_id NVARCHAR(50),
    review_score INT   CHECK(review_score BETWEEN 1 AND 5),
    review_comment_title NVARCHAR(200),
    review_comment_message NVARCHAR(MAX),
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME,
    CONSTRAINT fk_reviews_orders FOREIGN KEY(order_id) REFERENCES Orders(order_id)
);

CREATE INDEX idx_reviews_order_id ON Reviews(order_id);
CREATE INDEX idx_reviews_score ON Reviews(review_score);
GO


BULK INSERT dbo.olist_order_items
FROM 'C:/Users/13est/Documents/Al3est/DA/brazilian-ecommerce/data/raw/olist_order_items.csv'
WITH
(
    FIELDTERMINATOR = ',', 
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    FORMAT = 'CSV',
    TABLOCK
);


SELECT * FROM dbo.olist_order_items;