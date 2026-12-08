-- MySQL 8.0.16+ / 대상 스키마를 선택한 세션에서 실행합니다.

CREATE TABLE customers (
    customer_id INT UNSIGNED NOT NULL PRIMARY KEY
) ENGINE = InnoDB DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin;

CREATE TABLE products (
    stock_code VARCHAR(20) NOT NULL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL
) ENGINE = InnoDB DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin;

CREATE TABLE orders (
    invoice_no VARCHAR(20) NOT NULL PRIMARY KEY,
    invoice_date DATETIME NOT NULL,
    customer_id INT UNSIGNED NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
) ENGINE = InnoDB DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin;

CREATE TABLE order_items (
    order_item_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    invoice_no VARCHAR(20) NOT NULL,
    stock_code VARCHAR(20) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,4) NOT NULL,
    FOREIGN KEY (invoice_no) REFERENCES orders (invoice_no),
    FOREIGN KEY (stock_code) REFERENCES products (stock_code),
    CHECK (quantity > 0),
    CHECK (unit_price > 0)
) ENGINE = InnoDB DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin;

START TRANSACTION;

INSERT INTO customers (customer_id) VALUES
    (17850);

INSERT INTO products (stock_code, product_name) VALUES
    ('22633', 'HAND WARMER UNION JACK'),
    ('22632', 'HAND WARMER RED POLKA DOT');

INSERT INTO orders (invoice_no, invoice_date, customer_id) VALUES
    ('536366', '2010-12-01 08:28:00', 17850),
    ('536372', '2010-12-01 09:01:00', 17850);

-- CSV 9~10행과 49~50행의 순서대로 삽입합니다. 헤더는 1행입니다.
INSERT INTO order_items (invoice_no, stock_code, quantity, unit_price) VALUES
    ('536366', '22633', 6, 1.85),
    ('536366', '22632', 6, 1.85),
    ('536372', '22632', 6, 1.85),
    ('536372', '22633', 6, 1.85);

COMMIT;

SELECT
    o.invoice_no,
    o.invoice_date,
    o.customer_id,
    COUNT(*) AS detail_count,
    SUM(oi.quantity * oi.unit_price) AS total_gbp
FROM orders AS o
JOIN order_items AS oi ON oi.invoice_no = o.invoice_no
GROUP BY o.invoice_no, o.invoice_date, o.customer_id
ORDER BY o.invoice_no;
