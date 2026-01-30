# Проверка

## Поднять окружение

```bash
docker compose up -d --build
docker compose ps   # db и api в running
```

## API

Health: `curl -s http://localhost:8000/health` → `{"status":"ok"}`

Добавить товар (заказ 1, номенклатура 1, 2 шт):

```bash
curl -s -X POST http://localhost:8000/orders/items \
  -H "Content-Type: application/json" \
  -d '{"order_id": 1, "nomenclature_id": 1, "quantity": 2}'
```

Ответ 200, в теле quantity: 2. Повторно отправить с quantity: 3 — в ответе quantity: 5 (суммируется).

Нет в наличии: номенклатура 1 имеет остаток 10, в заказе уже 5. Запросить ещё 10 — ответ 409.

404: order_id=999 или nomenclature_id=999 — «Заказ не найден» / «Номенклатура не найдена».

Можно гонять запросы из http://localhost:8000/docs.

Скрипт: `./scripts/check_api.sh` — прогоняет основные кейсы.

## SQL

Подключение: host localhost, port 5432, db test_itguru, user/postgres, password postgres. Запросы из sql/02_queries.sql выполнить в psql или DBeaver.

View топ-5 создаётся в 02_queries.sql. После выполнения смотреть: `SELECT * FROM v_top5_products_last_month;`

## Остановка

`docker compose down`. С удалением данных: `docker compose down -v`.
