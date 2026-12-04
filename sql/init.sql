CREATE DATABASE IF NOT EXISTS bookstore
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE bookstore;

DROP TABLE IF EXISTS order_books;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE books (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    price INT UNSIGNED NOT NULL
) ENGINE=InnoDB;

CREATE TABLE orders (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    customer_id INT UNSIGNED NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers (id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_books (
    order_id INT UNSIGNED NOT NULL,
    book_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (order_id, book_id),
    CONSTRAINT fk_order_books_order
        FOREIGN KEY (order_id) REFERENCES orders (id)
        ON DELETE CASCADE,
    CONSTRAINT fk_order_books_book
        FOREIGN KEY (book_id) REFERENCES books (id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO customers (id, name, email) VALUES
    (1, 'Анна', 'anna@example.com'),
    (2, 'Борис', 'boris@example.com'),
    (3, 'Карина', 'karina@example.com'),
    (4, 'Дмитрий', 'dmitry@example.com');

INSERT INTO books (id, title, price) VALUES
    (1, 'Война и мир', 1200),
    (2, '1984', 500),
    (3, 'Мастер и Маргарита', 800),
    (4, 'Гарри Поттер', 900),
    (5, 'Атлант расправил плечи', 1500);

INSERT INTO orders (id, customer_id) VALUES
    (1, 1),
    (2, 1),
    (3, 2),
    (4, 3),
    (5, 2),
    (6, 4);

INSERT INTO order_books (order_id, book_id) VALUES
    (1, 1), (1, 2),
    (2, 3),
    (3, 5), (3, 4),
    (4, 1), (4, 5),
    (5, 3), (5, 4),
    (6, 2);
