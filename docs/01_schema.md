# Схема БД

## Таблицы

**categories** — дерево категорий, любая вложенность. Модель adjacency list: у каждой записи parent_id (NULL у корня).

- id, name, parent_id (FK → categories.id)

**nomenclature** — товары: name, quantity (остаток), price, category_id (FK → categories).

**clients** — id, name, address.

**orders** — id, client_id (FK → clients), created_at.

**order_items** — позиции заказа: order_id, nomenclature_id, quantity. UNIQUE(order_id, nomenclature_id), чтобы при повторном добавлении того же товара обновлять quantity, а не плодить строки.

DDL: `sql/01_schema.sql`.

## Связи (схематично)

```
categories (parent_id → self)
    ↑ category_id
nomenclature —— order_items ←—— orders ——→ clients
                  order_id
```
