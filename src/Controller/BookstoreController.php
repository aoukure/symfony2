<?php

namespace App\Controller;

use Doctrine\DBAL\Connection;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class BookstoreController extends AbstractController
{
    public function __construct(
        private readonly Connection $connection,
    ) {
    }

    #[Route('/', name: 'store_index')]
    public function index(): Response
    {
        $customers = $this->connection->fetchAllAssociative(<<<'SQL'
            SELECT
                c.name,
                c.email,
                COUNT(o.id) AS orders_count
            FROM customers c
            LEFT JOIN orders o ON o.customer_id = c.id
            GROUP BY c.id, c.name, c.email
            ORDER BY c.id
        SQL);

        $orders = $this->connection->fetchAllAssociative(<<<'SQL'
            SELECT
                o.id,
                c.name AS customer,
                GROUP_CONCAT(b.title ORDER BY b.id SEPARATOR ', ') AS titles,
                COALESCE(SUM(b.price), 0) AS total
            FROM orders o
            INNER JOIN customers c ON c.id = o.customer_id
            LEFT JOIN order_books ob ON ob.order_id = o.id
            LEFT JOIN books b ON b.id = ob.book_id
            GROUP BY o.id, c.name
            ORDER BY o.id
        SQL);

        $topCustomers = $this->connection->fetchAllAssociative(<<<'SQL'
            SELECT
                c.name,
                COALESCE(SUM(b.price), 0) AS total
            FROM customers c
            LEFT JOIN orders o ON o.customer_id = c.id
            LEFT JOIN order_books ob ON ob.order_id = o.id
            LEFT JOIN books b ON b.id = ob.book_id
            GROUP BY c.id, c.name
            ORDER BY total DESC
            LIMIT 3
        SQL);

        $averageOrder = (float) $this->connection->fetchOne(<<<'SQL'
            SELECT AVG(order_total)
            FROM (
                SELECT
                    o.id,
                    COALESCE(SUM(b.price), 0) AS order_total
                FROM orders o
                LEFT JOIN order_books ob ON ob.order_id = o.id
                LEFT JOIN books b ON b.id = ob.book_id
                GROUP BY o.id
            ) AS order_totals
        SQL);

        $mostExpensiveBook = $this->connection->fetchAssociative(<<<'SQL'
            SELECT title, price
            FROM books
            ORDER BY price DESC
            LIMIT 1
        SQL);

        return $this->render('store/index.html.twig', [
            'customers' => $customers,
            'orders' => $orders,
            'topCustomers' => $topCustomers,
            'averageOrder' => $averageOrder,
            'mostExpensiveBook' => $mostExpensiveBook,
        ]);
    }
}
