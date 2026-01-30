-- Тестовые данные (после 01_schema.sql)

INSERT INTO categories (id, name, parent_id) VALUES
(1, 'Бытовая техника', NULL),
(2, 'Компьютеры', NULL),
(3, 'Стиральные машины', 1),
(4, 'Холодильники', 1),
(5, 'однокамерные', 4),
(6, 'двухкамерные', 4),
(7, 'Ноутбуки', 2),
(8, '17"', 7),
(9, '19"', 7);

SELECT setval('categories_id_seq', (SELECT MAX(id) FROM categories));

INSERT INTO clients (id, name, address) VALUES
(1, 'ООО Рога и копыта', 'г. Москва, ул. Примерная, 1');

SELECT setval('clients_id_seq', (SELECT MAX(id) FROM clients));

INSERT INTO nomenclature (id, name, quantity, price, category_id) VALUES
(1, 'Ноутбук 17"', 10, 50000.00, 8),
(2, 'Холодильник двухкамерный', 3, 45000.00, 6);

SELECT setval('nomenclature_id_seq', (SELECT MAX(id) FROM nomenclature));

INSERT INTO orders (id, client_id) VALUES (1, 1);
SELECT setval('orders_id_seq', (SELECT MAX(id) FROM orders));
