-- ============================================================================
-- GITHUB COPILOT HACKATHON - SAMPLE E-COMMERCE DATABASE
-- ============================================================================
-- This file contains sample data for the GitHub Copilot SQL lab
-- Database: E-commerce platform with customers, products, orders, and analytics
-- ============================================================================

-- Create database (uncomment for fresh setup)
-- CREATE DATABASE copilot_ecommerce;
-- USE copilot_ecommerce;

-- ============================================================================
-- TABLE CREATION
-- ============================================================================

-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    address_line1 VARCHAR(100),
    address_line2 VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) DEFAULT 'USA',
    customer_status ENUM('active', 'inactive', 'suspended') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Product categories table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

-- Products table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category_id INT,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    cost DECIMAL(10, 2),
    stock_quantity INT DEFAULT 0,
    weight DECIMAL(8, 2),
    dimensions VARCHAR(50),
    color VARCHAR(30),
    size VARCHAR(20),
    brand VARCHAR(100),
    status ENUM('active', 'discontinued', 'out_of_stock') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    INDEX idx_category (category_id),
    INDEX idx_price (price),
    INDEX idx_status (status)
);

-- Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending',
    total_amount DECIMAL(12, 2) NOT NULL,
    shipping_amount DECIMAL(8, 2) DEFAULT 0,
    tax_amount DECIMAL(8, 2) DEFAULT 0,
    discount_amount DECIMAL(8, 2) DEFAULT 0,
    payment_method ENUM('credit_card', 'debit_card', 'paypal', 'bank_transfer', 'cash') DEFAULT 'credit_card',
    shipping_address_line1 VARCHAR(100),
    shipping_address_line2 VARCHAR(100),
    shipping_city VARCHAR(50),
    shipping_state VARCHAR(50),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(50),
    tracking_number VARCHAR(100),
    shipped_date TIMESTAMP NULL,
    delivered_date TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    INDEX idx_customer (customer_id),
    INDEX idx_order_date (order_date),
    INDEX idx_status (status)
);

-- Order items table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    total_price DECIMAL(12, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_order (order_id),
    INDEX idx_product (product_id)
);

-- Customer analytics table for advanced queries
CREATE TABLE customer_analytics (
    analytics_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    total_orders INT DEFAULT 0,
    total_spent DECIMAL(12, 2) DEFAULT 0,
    avg_order_value DECIMAL(10, 2) DEFAULT 0,
    last_order_date TIMESTAMP NULL,
    customer_lifetime_value DECIMAL(12, 2) DEFAULT 0,
    recency_score INT DEFAULT 0,
    frequency_score INT DEFAULT 0,
    monetary_score INT DEFAULT 0,
    rfm_segment VARCHAR(20),
    churn_risk_score DECIMAL(3, 2) DEFAULT 0,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    INDEX idx_customer (customer_id)
);

-- ============================================================================
-- SAMPLE DATA INSERTION
-- ============================================================================

-- Insert categories
INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Electronic devices and gadgets'),
('Clothing', 'Apparel and fashion items'),
('Books', 'Books and educational materials'),
('Home & Garden', 'Home improvement and gardening supplies'),
('Sports & Outdoors', 'Sports equipment and outdoor gear'),
('Beauty & Health', 'Beauty products and health supplements'),
('Toys & Games', 'Toys and gaming products'),
('Automotive', 'Car parts and automotive accessories');

-- Insert subcategories
INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Smartphones', 'Mobile phones and accessories', 1),
('Laptops', 'Laptop computers and accessories', 1),
('Mens Clothing', 'Clothing for men', 2),
('Womens Clothing', 'Clothing for women', 2),
('Fiction', 'Fiction books', 3),
('Non-Fiction', 'Non-fiction books', 3);

-- Insert sample customers
INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, address_line1, city, state, postal_code, registration_date) VALUES
('John', 'Smith', 'john.smith@email.com', '+1-555-0101', '1985-03-15', '123 Main St', 'New York', 'NY', '10001', '2023-01-15 10:30:00'),
('Sarah', 'Johnson', 'sarah.johnson@email.com', '+1-555-0102', '1990-07-22', '456 Oak Ave', 'Los Angeles', 'CA', '90210', '2023-01-20 14:45:00'),
('Michael', 'Brown', 'michael.brown@email.com', '+1-555-0103', '1988-11-08', '789 Pine St', 'Chicago', 'IL', '60601', '2023-02-01 09:15:00'),
('Emily', 'Davis', 'emily.davis@email.com', '+1-555-0104', '1992-05-14', '321 Elm St', 'Houston', 'TX', '77001', '2023-02-10 16:20:00'),
('David', 'Wilson', 'david.wilson@email.com', '+1-555-0105', '1987-09-30', '654 Maple Dr', 'Phoenix', 'AZ', '85001', '2023-02-15 11:00:00'),
('Lisa', 'Taylor', 'lisa.taylor@email.com', '+1-555-0106', '1991-12-03', '987 Cedar Ln', 'Philadelphia', 'PA', '19101', '2023-03-01 13:30:00'),
('James', 'Anderson', 'james.anderson@email.com', '+1-555-0107', '1989-04-18', '147 Birch Rd', 'San Antonio', 'TX', '78201', '2023-03-05 10:45:00'),
('Jennifer', 'Thomas', 'jennifer.thomas@email.com', '+1-555-0108', '1993-08-25', '258 Spruce St', 'San Diego', 'CA', '92101', '2023-03-10 15:15:00'),
('Robert', 'Jackson', 'robert.jackson@email.com', '+1-555-0109', '1986-01-12', '369 Willow Ave', 'Dallas', 'TX', '75201', '2023-03-15 12:00:00'),
('Amanda', 'White', 'amanda.white@email.com', '+1-555-0110', '1994-06-07', '741 Ash St', 'San Jose', 'CA', '95101', '2023-03-20 14:30:00');

-- Insert sample products
INSERT INTO products (product_name, description, category_id, sku, price, cost, stock_quantity, brand, color, size) VALUES
('iPhone 14 Pro', 'Latest iPhone with Pro camera system', 9, 'APL-IP14P-128', 999.99, 750.00, 50, 'Apple', 'Space Black', '128GB'),
('Samsung Galaxy S23', 'Flagship Android smartphone', 9, 'SAM-GS23-256', 849.99, 650.00, 75, 'Samsung', 'Phantom Black', '256GB'),
('MacBook Air M2', 'Ultra-thin laptop with M2 chip', 10, 'APL-MBA-M2', 1199.99, 900.00, 25, 'Apple', 'Silver', '13-inch'),
('Dell XPS 13', 'Premium ultrabook laptop', 10, 'DEL-XPS13-512', 1099.99, 800.00, 30, 'Dell', 'Platinum Silver', '13-inch'),
('Nike Air Max 270', 'Comfortable running shoes', 11, 'NIK-AM270-10', 130.00, 65.00, 100, 'Nike', 'Black/White', '10'),
('Adidas Ultraboost 22', 'Performance running shoes', 11, 'ADI-UB22-95', 180.00, 90.00, 80, 'Adidas', 'Core Black', '9.5'),
('Levis 501 Jeans', 'Classic straight-fit jeans', 11, 'LEV-501-32W', 89.99, 45.00, 200, 'Levis', 'Dark Blue', '32W x 32L'),
('North Face Jacket', 'Waterproof outdoor jacket', 12, 'TNF-WPJ-L', 199.99, 100.00, 60, 'The North Face', 'Black', 'Large'),
('Kindle Paperwhite', 'E-reader with backlight', 1, 'AMZ-KPW-8GB', 139.99, 70.00, 150, 'Amazon', 'Black', '8GB'),
('AirPods Pro 2', 'Wireless earbuds with noise cancellation', 9, 'APL-APP2-NC', 249.99, 150.00, 120, 'Apple', 'White', 'One Size');

-- Insert sample orders (last 12 months)
INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_amount, tax_amount, payment_method, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country) VALUES
(1, '2024-01-15 10:30:00', 'delivered', 1149.98, 9.99, 92.00, 'credit_card', '123 Main St', 'New York', 'NY', '10001', 'USA'),
(2, '2024-01-22 14:45:00', 'delivered', 849.99, 0.00, 68.00, 'credit_card', '456 Oak Ave', 'Los Angeles', 'CA', '90210', 'USA'),
(3, '2024-02-05 09:15:00', 'delivered', 319.99, 15.99, 25.60, 'paypal', '789 Pine St', 'Chicago', 'IL', '60601', 'USA'),
(4, '2024-02-18 16:20:00', 'delivered', 1199.99, 0.00, 96.00, 'credit_card', '321 Elm St', 'Houston', 'TX', '77001', 'USA'),
(5, '2024-03-02 11:00:00', 'delivered', 179.98, 12.99, 14.40, 'debit_card', '654 Maple Dr', 'Phoenix', 'AZ', '85001', 'USA'),
(6, '2024-03-15 13:30:00', 'shipped', 1349.98, 0.00, 108.00, 'credit_card', '987 Cedar Ln', 'Philadelphia', 'PA', '19101', 'USA'),
(7, '2024-04-01 10:45:00', 'delivered', 89.99, 8.99, 7.20, 'paypal', '147 Birch Rd', 'San Antonio', 'TX', '78201', 'USA'),
(8, '2024-04-20 15:15:00', 'delivered', 999.99, 0.00, 80.00, 'credit_card', '258 Spruce St', 'San Diego', 'CA', '92101', 'USA'),
(9, '2024-05-10 12:00:00', 'processing', 449.98, 15.99, 36.00, 'credit_card', '369 Willow Ave', 'Dallas', 'TX', '75201', 'USA'),
(10, '2024-05-25 14:30:00', 'delivered', 139.99, 9.99, 11.20, 'paypal', '741 Ash St', 'San Jose', 'CA', '95101', 'USA'),
(1, '2024-06-15 11:20:00', 'delivered', 249.99, 0.00, 20.00, 'credit_card', '123 Main St', 'New York', 'NY', '10001', 'USA'),
(2, '2024-07-08 16:45:00', 'delivered', 1099.99, 0.00, 88.00, 'credit_card', '456 Oak Ave', 'Los Angeles', 'CA', '90210', 'USA'),
(3, '2024-08-12 09:30:00', 'delivered', 199.99, 12.99, 16.00, 'debit_card', '789 Pine St', 'Chicago', 'IL', '60601', 'USA'),
(4, '2024-09-05 13:15:00', 'shipped', 180.00, 9.99, 14.40, 'paypal', '321 Elm St', 'Houston', 'TX', '77001', 'USA'),
(5, '2024-10-01 10:00:00', 'pending', 999.99, 0.00, 80.00, 'credit_card', '654 Maple Dr', 'Phoenix', 'AZ', '85001', 'USA');

-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price) VALUES
-- Order 1: iPhone + AirPods
(1, 1, 1, 999.99, 999.99),
(1, 10, 1, 149.99, 149.99),
-- Order 2: Samsung Galaxy
(2, 2, 1, 849.99, 849.99),
-- Order 3: Shoes + Jeans
(3, 5, 1, 130.00, 130.00),
(3, 7, 2, 89.99, 179.98),
-- Order 4: MacBook
(4, 3, 1, 1199.99, 1199.99),
-- Order 5: Shoes
(5, 6, 1, 180.00, 180.00),
-- Order 6: MacBook + AirPods
(6, 3, 1, 1199.99, 1199.99),
(6, 10, 1, 149.99, 149.99),
-- Order 7: Jeans
(7, 7, 1, 89.99, 89.99),
-- Order 8: iPhone
(8, 1, 1, 999.99, 999.99),
-- Order 9: AirPods + Kindle
(9, 10, 1, 249.99, 249.99),
(9, 9, 1, 139.99, 139.99),
(9, 8, 1, 199.99, 199.99),
-- Order 10: Kindle
(10, 9, 1, 139.99, 139.99),
-- Order 11: AirPods Pro
(11, 10, 1, 249.99, 249.99),
-- Order 12: Dell Laptop
(12, 4, 1, 1099.99, 1099.99),
-- Order 13: North Face Jacket
(13, 8, 1, 199.99, 199.99),
-- Order 14: Adidas Shoes
(14, 6, 1, 180.00, 180.00),
-- Order 15: iPhone
(15, 1, 1, 999.99, 999.99);

-- Update customer analytics (this would normally be done via triggers or scheduled jobs)
INSERT INTO customer_analytics (customer_id, total_orders, total_spent, avg_order_value, last_order_date, recency_score, frequency_score, monetary_score) VALUES
(1, 3, 1399.97, 466.66, '2024-06-15 11:20:00', 5, 4, 5),
(2, 2, 1949.98, 974.99, '2024-07-08 16:45:00', 4, 3, 5),
(3, 2, 519.98, 259.99, '2024-08-12 09:30:00', 3, 3, 2),
(4, 2, 1379.99, 689.995, '2024-09-05 13:15:00', 2, 3, 5),
(5, 2, 1179.98, 589.99, '2024-10-01 10:00:00', 1, 3, 4),
(6, 1, 1349.98, 1349.98, '2024-03-15 13:30:00', 5, 1, 5),
(7, 1, 89.99, 89.99, '2024-04-01 10:45:00', 5, 1, 1),
(8, 1, 999.99, 999.99, '2024-04-20 15:15:00', 5, 1, 4),
(9, 1, 449.98, 449.98, '2024-05-10 12:00:00', 4, 1, 2),
(10, 1, 139.99, 139.99, '2024-05-25 14:30:00', 4, 1, 1);

-- ============================================================================
-- INDEXES FOR PERFORMANCE (Additional to those created with tables)
-- ============================================================================

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_registration_date ON customers(registration_date);
CREATE INDEX idx_products_price_range ON products(price, category_id);
CREATE INDEX idx_orders_date_status ON orders(order_date, status);
CREATE INDEX idx_order_items_product_date ON order_items(product_id, order_id);

-- ============================================================================
-- VIEWS FOR COMMON QUERIES
-- ============================================================================

-- Customer summary view
CREATE VIEW customer_summary AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.registration_date,
    ca.total_orders,
    ca.total_spent,
    ca.avg_order_value,
    ca.last_order_date,
    DATEDIFF(CURDATE(), ca.last_order_date) as days_since_last_order
FROM customers c
LEFT JOIN customer_analytics ca ON c.customer_id = ca.customer_id;

-- Product performance view
CREATE VIEW product_performance AS
SELECT 
    p.product_id,
    p.product_name,
    p.category_id,
    c.category_name,
    p.price,
    p.stock_quantity,
    COUNT(oi.order_item_id) as times_ordered,
    SUM(oi.quantity) as total_quantity_sold,
    SUM(oi.total_price) as total_revenue
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category_id, c.category_name, p.price, p.stock_quantity;

-- Monthly sales summary view
CREATE VIEW monthly_sales AS
SELECT 
    YEAR(o.order_date) as order_year,
    MONTH(o.order_date) as order_month,
    COUNT(o.order_id) as total_orders,
    SUM(o.total_amount) as total_revenue,
    AVG(o.total_amount) as avg_order_value,
    COUNT(DISTINCT o.customer_id) as unique_customers
FROM orders o
WHERE o.status IN ('delivered', 'shipped')
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY order_year DESC, order_month DESC;

-- ============================================================================
-- SAMPLE QUERIES FOR TESTING COPILOT
-- ============================================================================

/*
-- These are example queries you can use to test GitHub Copilot suggestions:

-- 1. Find top customers by revenue
SELECT * FROM customer_summary ORDER BY total_spent DESC LIMIT 10;

-- 2. Product performance analysis
SELECT * FROM product_performance ORDER BY total_revenue DESC;

-- 3. Monthly trend analysis
SELECT * FROM monthly_sales;

-- 4. Customer segmentation
SELECT 
    CASE 
        WHEN total_spent >= 1000 THEN 'High Value'
        WHEN total_spent >= 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END as customer_segment,
    COUNT(*) as customer_count,
    AVG(total_spent) as avg_spent
FROM customer_summary
GROUP BY customer_segment;

-- 5. Product category analysis
SELECT 
    c.category_name,
    COUNT(p.product_id) as product_count,
    AVG(p.price) as avg_price,
    SUM(pp.total_revenue) as category_revenue
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
LEFT JOIN product_performance pp ON p.product_id = pp.product_id
GROUP BY c.category_id, c.category_name;
*/

-- ============================================================================
-- END OF SAMPLE DATA
-- ============================================================================
