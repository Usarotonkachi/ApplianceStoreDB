# API: добавление товара в заказ

**POST** `/orders/items`

Body (JSON): `order_id`, `nomenclature_id`, `quantity` (int > 0).

Поведение: если такой позиции в заказе ещё нет — создаётся с указанным quantity. Если уже есть — quantity суммируется. Если на складе не хватает (итоговое количество по заказу больше nomenclature.quantity) — ответ 409 с текстом «Товара нет в наличии. Доступно: N, запрошено в заказе: M».

Коды: 200 — ок, 404 — заказ или номенклатура не найдены, 409 — нет в наличии, 422 — не прошла валидация (например quantity ≤ 0).

Пример:

```bash
curl -X POST http://localhost:8000/orders/items \
  -H "Content-Type: application/json" \
  -d '{"order_id": 1, "nomenclature_id": 1, "quantity": 2}'
```

Документация после старта: http://localhost:8000/docs, http://localhost:8000/redoc.
