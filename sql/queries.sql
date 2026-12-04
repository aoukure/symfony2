-- 1. Список людей и сколько раз каждый покупал
SELECT
    c.id,
    c.name,
    c.email,
    COUNT(o.id) AS orders_count
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.name, c.email
ORDER BY c.id;

-- 2. Каждый заказ и его сумма
SELECT
    o.id,
    c.name AS customer,
    GROUP_CONCAT(b.title ORDER BY b.id SEPARATOR ', ') AS titles,
    COALESCE(SUM(b.price), 0) AS total
FROM orders o
JOIN customers c ON c.id = o.customer_id
LEFT JOIN order_books ob ON ob.order_id = o.id
LEFT JOIN books b ON b.id = ob.book_id
GROUP BY o.id, c.name
ORDER BY o.id;

-- 3. Три самых «жирных» клиента
SELECT
    c.name,
    COALESCE(SUM(b.price), 0) AS total
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
LEFT JOIN order_books ob ON ob.order_id = o.id
LEFT JOIN books b ON b.id = ob.book_id
GROUP BY c.id, c.name
ORDER BY total DESC
LIMIT 3;

-- 4. Средняя сумма заказа
SELECT AVG(order_total) AS average_order
FROM (
    SELECT
        o.id,
        COALESCE(SUM(b.price), 0) AS order_total
    FROM orders o
    LEFT JOIN order_books ob ON ob.order_id = o.id
    LEFT JOIN books b ON b.id = ob.book_id
    GROUP BY o.id
) AS order_totals;

-- 5. Самая дорогая книга
SELECT title, price
FROM books
ORDER BY price DESC
LIMIT 1;
