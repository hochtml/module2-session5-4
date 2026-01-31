CREATE TABLE customers (
customer_id INT AUTO_INCREMENT PRIMARY KEY,
customer_name VARCHAR (100) NOT NULL
);
CREATE TABLE orders (
order_id INT AUTO_INCREMENT PRIMARY KEY,
order_date DATE NOT NULL,
customer_id INT,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
order_items_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
product_name VARCHAR (100) NOT NULL,
quantity INT NOT NULL,
price DECIMAL (10,2) NOT NULL
);
-- Viết các câu lệnh SQL để:
-- Hiển thị , mã đơn hàng, ngày đặt hàng, tên khách hàng
SELECT o.order_id , o.order_date , c.customer_name FROM orders AS o
INNER JOIN customers AS c
ON o.customer_id = c.customer_id;

-- Hiển thị: danh sách sản phẩm trong mỗi đơn hàng
SELECT oi.product_name , o.order_id FROM order_items AS oi
INNER JOIN orders AS o
ON oi.order_id = o.order_id;

-- Tính: tổng tiền của mỗi đơn hàng
-- Hiển thị: các đơn hàng có tổng tiền lớn hơn 10.000.000
SELECT 
order_id, SUM(quantity * price) AS total_amount
FROM order_items
GROUP BY order_id
HAVING SUM(quantity * price) > 10000000;