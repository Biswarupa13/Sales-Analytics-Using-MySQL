CREATE DATABASE IF NOT EXISTS sales_analysis;

USE sales_analysis;

SET FOREIGN_KEY_CHECKS = 0;

DROP PROCEDURE IF EXISTS sp_get_total_revenue;
DROP PROCEDURE IF EXISTS sp_get_monthly_sales;
DROP PROCEDURE IF EXISTS sp_get_category_sales;
DROP PROCEDURE IF EXISTS sp_get_top_products;
DROP PROCEDURE IF EXISTS sp_get_customer_orders;
DROP PROCEDURE IF EXISTS sp_get_regional_sales;
DROP PROCEDURE IF EXISTS sp_get_order_status;
DROP PROCEDURE IF EXISTS sp_add_sales_order;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS sp_error_log;

SET FOREIGN_KEY_CHECKS = 1;


CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city          VARCHAR(50)  NOT NULL,
    country       VARCHAR(50)  NOT NULL
) ENGINE = InnoDB;


CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category     VARCHAR(50)  NOT NULL,
    price        DECIMAL(10,2) NOT NULL
) ENGINE = InnoDB;


CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id  INT NOT NULL,
    order_date  DATE NOT NULL,
    quantity    INT NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_orders_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
) ENGINE = InnoDB;


CREATE TABLE sp_error_log (
    error_id      INT AUTO_INCREMENT PRIMARY KEY,
    proc_name     VARCHAR(100) NOT NULL,
    customer_id   INT NULL,
    product_id    INT NULL,
    error_code    INT NOT NULL,
    error_message VARCHAR(500) NOT NULL,
    logged_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;

INSERT INTO customers
    (customer_id, customer_name, city, country)
VALUES
    (1, 'Rahul Sharma', 'Bangalore', 'India'),
    (2, 'Priya Das', 'Kolkata', 'India'),
    (3, 'Amit Kumar', 'Delhi', 'India'),
    (4, 'Sneha Patel', 'Mumbai', 'India'),
    (5, 'Rohit Verma', 'Hyderabad', 'India'),
    (6, 'Ananya Roy', 'Bangalore', 'India'),
    (7, 'Karan Singh', 'Pune', 'India'),
    (8, 'Neha Gupta', 'Chennai', 'India'),
    (9, 'Arjun Mehta', 'Delhi', 'India'),
    (10, 'Pooja Nair', 'Kochi', 'India');


INSERT INTO products
    (product_id, product_name, category, price)
VALUES
    (101, 'Laptop', 'Electronics', 55000.00),
    (102, 'Mobile Phone', 'Electronics', 20000.00),
    (103, 'Headphones', 'Electronics', 2500.00),
    (104, 'Office Chair', 'Furniture', 8000.00),
    (105, 'Study Table', 'Furniture', 12000.00),
    (106, 'Running Shoes', 'Fashion', 3000.00),
    (107, 'T-Shirt', 'Fashion', 1000.00),
    (108, 'Washing Machine', 'Home Appliances', 25000.00),
    (109, 'Refrigerator', 'Home Appliances', 35000.00),
    (110, 'Backpack', 'Accessories', 1500.00);


INSERT INTO orders
    (order_id, customer_id, product_id, order_date, quantity, total_amount)
VALUES
    (1001, 1, 101, '2026-01-05', 1, 55000.00),
    (1002, 2, 102, '2026-01-10', 2, 40000.00),
    (1003, 3, 103, '2026-01-15', 3, 7500.00),
    (1004, 4, 104, '2026-01-20', 1, 8000.00),
    (1005, 5, 105, '2026-02-02', 1, 12000.00),
    (1006, 6, 106, '2026-02-08', 2, 6000.00),
    (1007, 7, 107, '2026-02-12', 5, 5000.00),
    (1008, 8, 108, '2026-02-18', 1, 25000.00),
    (1009, 9, 109, '2026-03-03', 1, 35000.00),
    (1010, 10, 110, '2026-03-09', 2, 3000.00),
    (1011, 1, 102, '2026-03-15', 1, 20000.00),
    (1012, 2, 101, '2026-03-20', 1, 55000.00),
    (1013, 3, 104, '2026-04-04', 2, 16000.00),
    (1014, 4, 105, '2026-04-10', 1, 12000.00),
    (1015, 5, 106, '2026-04-16', 3, 9000.00),
    (1016, 6, 103, '2026-05-01', 4, 10000.00),
    (1017, 7, 108, '2026-05-08', 1, 25000.00),
    (1018, 8, 109, '2026-05-14', 2, 70000.00),
    (1019, 9, 107, '2026-06-02', 3, 3000.00),
    (1020, 10, 110, '2026-06-10', 4, 6000.00);
    
    DELIMITER //

CREATE PROCEDURE sp_get_total_revenue (
    OUT p_total_revenue DECIMAL(12,2)
)
BEGIN
    SELECT COALESCE(SUM(total_amount), 0.00)
    INTO p_total_revenue
    FROM orders;
END //

DELIMITER ;

SET @revenue = 0.00;

CALL sp_get_total_revenue(@revenue);

SELECT @revenue AS Total_Revenue;

DELIMITER //

CREATE PROCEDURE sp_get_monthly_sales (
    IN p_year INT
)
BEGIN
    IF p_year IS NULL OR p_year < 2000 OR p_year > 2100 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid year. Enter a year between 2000 and 2100.';
    END IF;

    SELECT
        MONTH(order_date) AS Month_Number,
        MONTHNAME(order_date) AS Month_Name,
        COUNT(order_id) AS Total_Orders,
        SUM(total_amount) AS Monthly_Revenue
    FROM orders
    WHERE YEAR(order_date) = p_year
    GROUP BY
        MONTH(order_date),
        MONTHNAME(order_date)
    ORDER BY Month_Number;
END //

DELIMITER ;

CALL sp_get_monthly_sales(2026);

DELIMITER //

CREATE PROCEDURE sp_get_category_sales()
BEGIN
    SELECT
        p.category,
        COUNT(o.order_id) AS Total_Orders,
        SUM(o.quantity) AS Total_Quantity_Sold,
        SUM(o.total_amount) AS Category_Revenue
    FROM products p
    INNER JOIN orders o
        ON p.product_id = o.product_id
    GROUP BY p.category
    ORDER BY Category_Revenue DESC;
END //

DELIMITER ;

CALL sp_get_category_sales();

DELIMITER //

CREATE PROCEDURE sp_get_top_products (
    IN p_limit INT
)
BEGIN
    IF p_limit IS NULL OR p_limit < 1 OR p_limit > 10 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Enter a product limit between 1 and 10.';
    END IF;

    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(o.quantity) AS Units_Sold,
        SUM(o.total_amount) AS Total_Revenue
    FROM products p
    INNER JOIN orders o
        ON p.product_id = o.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
    ORDER BY Total_Revenue DESC
    LIMIT p_limit;
END //

DELIMITER ;
CALL sp_get_top_products(5);

DELIMITER //

CREATE PROCEDURE sp_get_customer_orders (
    IN p_customer_id INT
)
BEGIN
    DECLARE v_customer_count INT DEFAULT 0;

    IF p_customer_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Customer ID cannot be NULL.';
    END IF;

    SELECT COUNT(*)
    INTO v_customer_count
    FROM customers
    WHERE customer_id = p_customer_id;

    IF v_customer_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Customer ID does not exist.';
    END IF;

    SELECT
        c.customer_id,
        c.customer_name,
        o.order_id,
        p.product_name,
        o.order_date,
        o.quantity,
        o.total_amount
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    INNER JOIN products p
        ON o.product_id = p.product_id
    WHERE c.customer_id = p_customer_id
    ORDER BY o.order_date;
END //

DELIMITER ;

CALL sp_get_customer_orders(1);


DELIMITER //

CREATE PROCEDURE sp_get_regional_sales (
    IN p_city VARCHAR(50)
)
BEGIN
    IF p_city IS NULL OR TRIM(p_city) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'City name cannot be empty.';
    END IF;

    SELECT
        c.city,
        COUNT(o.order_id) AS Total_Orders,
        SUM(o.total_amount) AS Total_Revenue
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE LOWER(c.city) = LOWER(TRIM(p_city))
    GROUP BY c.city;
END //

DELIMITER ;

CALL sp_get_regional_sales('Bangalore');

DELIMITER //

CREATE PROCEDURE sp_get_order_status()
BEGIN
    SELECT
        order_id,
        order_date,
        total_amount,

        CASE
            WHEN total_amount >= 25000 THEN 'High Value'
            WHEN total_amount >= 10000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS Order_Status

    FROM orders
    ORDER BY total_amount DESC;
END //

DELIMITER ;

CALL sp_get_order_status();

ALTER TABLE orders
MODIFY order_id INT NOT NULL AUTO_INCREMENT;

DELIMITER //

DROP PROCEDURE IF EXISTS sp_add_sales_order //

CREATE PROCEDURE sp_add_sales_order (
    IN  p_customer_id  INT,
    IN  p_product_id   INT,
    IN  p_order_date   DATE,
    IN  p_quantity     INT,
    OUT p_order_id     INT,
    OUT p_total_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_customer_count INT DEFAULT 0;
    DECLARE v_product_count  INT DEFAULT 0;
    DECLARE v_product_price  DECIMAL(10,2) DEFAULT 0.00;

    DECLARE v_error_code INT DEFAULT 0;
    DECLARE v_error_message VARCHAR(500) DEFAULT '';

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_error_code = MYSQL_ERRNO,
            v_error_message = MESSAGE_TEXT;

        ROLLBACK;

        SET p_order_id = NULL;
        SET p_total_amount = 0.00;

        INSERT INTO sp_error_log
            (proc_name, customer_id, product_id, error_code, error_message)
        VALUES
            (
                'sp_add_sales_order',
                p_customer_id,
                p_product_id,
                v_error_code,
                v_error_message
            );

        RESIGNAL;
    END;

    SET p_order_id = NULL;
    SET p_total_amount = 0.00;

    START TRANSACTION;

    IF p_customer_id IS NULL OR p_product_id IS NULL
       OR p_order_date IS NULL OR p_quantity IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'All order details are required.';
    END IF;

    IF p_quantity < 1 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Quantity must be at least 1.';
    END IF;

    SELECT COUNT(*)
    INTO v_customer_count
    FROM customers
    WHERE customer_id = p_customer_id;

    IF v_customer_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid customer ID.';
    END IF;

    SELECT COUNT(*)
    INTO v_product_count
    FROM products
    WHERE product_id = p_product_id;

    IF v_product_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid product ID.';
    END IF;

    SELECT price
    INTO v_product_price
    FROM products
    WHERE product_id = p_product_id;

    SET p_total_amount = ROUND(v_product_price * p_quantity, 2);

    INSERT INTO orders
        (customer_id, product_id, order_date, quantity, total_amount)
    VALUES
        (
            p_customer_id,
            p_product_id,
            p_order_date,
            p_quantity,
            p_total_amount
        );

    SET p_order_id = LAST_INSERT_ID();

    COMMIT;
END //

DELIMITER ;

SET @new_order_id = NULL;
SET @new_total = 0.00;

CALL sp_add_sales_order(
    1,
    103,
    '2026-07-01',
    2,
    @new_order_id,
    @new_total
);

SELECT
    @new_order_id AS New_Order_ID,
    @new_total AS New_Order_Amount;
    
    
SET @new_order_id = NULL;
SET @new_total = 0.00;

CALL sp_add_sales_order(
    999,
    103,
    '2026-07-02',
    2,
    @new_order_id,
    @new_total
);

SELECT *
FROM sp_error_log
ORDER BY logged_at DESC;
    
SHOW PROCEDURE STATUS
WHERE Db = 'sales_analysis';   
    
SELECT
    COUNT(order_id) AS Total_Orders,
    SUM(quantity) AS Total_Quantity,
    SUM(total_amount) AS Total_Revenue,
    AVG(total_amount) AS Average_Order_Value,
    MAX(total_amount) AS Highest_Order,
    MIN(total_amount) AS Lowest_Order
FROM orders;





