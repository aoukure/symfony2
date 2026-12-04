# Книжный магазин (Symfony + MySQL)

Все пять отчётов получаются SQL-запросами к таблицам MySQL.

## Подключение

В `.env`:
```
DATABASE_URL="mysql://root:root@127.0.0.1:3306/bookstore?serverVersion=8.0&charset=utf8mb4"
```

## База

Схема и тестовые данные: `sql/init.sql` (дубль — `sql/schema.sql`).
Список готовых запросов: `sql/queries.sql`.

Импорт:
```bash
mysql -u root -proot < sql/init.sql
```

## Запуск

```bash
php -S localhost:8000 -t public
```

Открыть `http://localhost:8000/`.
