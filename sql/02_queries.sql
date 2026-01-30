-- 2.1 Сумма товаров по клиентам
SELECT
    c.name AS "Наименование клиента",
    COALESCE(SUM(oi.quantity * n.price), 0) AS "Сумма"
FROM clients c
LEFT JOIN orders o ON o.client_id = c.id
LEFT JOIN order_items oi ON oi.order_id = o.id
LEFT JOIN nomenclature n ON n.id = oi.nomenclature_id
GROUP BY c.id, c.name
ORDER BY "Сумма" DESC;

-- 2.2 Дочерние категории первого уровня (количество по каждой категории)
SELECT
    parent.id,
    parent.name AS "Категория",
    COUNT(child.id) AS "Кол-во дочерних (1-й уровень)"
FROM categories parent
LEFT JOIN categories child ON child.parent_id = parent.id
GROUP BY parent.id, parent.name
ORDER BY parent.id;

-- 2.3.1 View: топ-5 товаров за последний месяц (по штукам), категория 1-го уровня
DROP VIEW IF EXISTS v_top5_products_last_month;

CREATE VIEW v_top5_products_last_month AS
WITH RECURSIVE
category_root AS (
    SELECT id, id AS root_id, name AS root_name
    FROM categories
    WHERE parent_id IS NULL
    UNION ALL
    SELECT c.id, cr.root_id, cr.root_name
    FROM categories c
    JOIN category_root cr ON c.parent_id = cr.id
),
last_month_orders AS (
    SELECT id
    FROM orders
    WHERE created_at >= date_trunc('month', CURRENT_DATE - INTERVAL '1 month')
      AND created_at < date_trunc('month', CURRENT_DATE)
),
sales AS (
    SELECT
        oi.nomenclature_id,
        SUM(oi.quantity) AS total_qty
    FROM order_items oi
    JOIN last_month_orders lmo ON lmo.id = oi.order_id
    GROUP BY oi.nomenclature_id
)
SELECT
    n.name AS "Наименование товара",
    COALESCE(cr.root_name, 'Без категории') AS "Категория 1-го уровня",
    s.total_qty AS "Общее количество проданных штук"
FROM sales s
JOIN nomenclature n ON n.id = s.nomenclature_id
LEFT JOIN category_root cr ON cr.id = n.category_id
ORDER BY s.total_qty DESC
LIMIT 5;
