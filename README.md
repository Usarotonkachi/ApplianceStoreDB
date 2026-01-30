# Тестовое задание

## Структура

```
├── docs/
│   ├── 01_schema.md
│   ├── 02_optimization.md
│   ├── 03_api.md
│   └── VERIFY.md
├── sql/
│   ├── 01_schema.sql
│   ├── 02_queries.sql
│   └── 03_seed.sql
├── service/
├── scripts/check_api.sh
├── docker-compose.yml
└── README.md
```

**Схема БД:** categories (дерево через parent_id), nomenclature, clients, orders, order_items. Описание и DDL — [docs/01_schema.md](docs/01_schema.md), [sql/01_schema.sql](sql/01_schema.sql).

**SQL:** запросы 2.1, 2.2, view топ-5 за месяц — [sql/02_queries.sql](sql/02_queries.sql). Разбор оптимизации 2.3.2 — [docs/02_optimization.md](docs/02_optimization.md).

**API:** POST `/orders/items` (order_id, nomenclature_id, quantity). Уже есть в заказе — плюсуем quantity; нет на складе — 409. Стек: Python, FastAPI, SQLAlchemy, PostgreSQL. [docs/03_api.md](docs/03_api.md).

## Запуск

```bash
docker compose up -d --build
```

БД: localhost:5432, логин/пароль postgres/postgres, БД test_itguru. API: http://localhost:8000, сваггер: http://localhost:8000/docs.

Локально без Docker: поднять Postgres, накатить 01_schema.sql, в `service/` скопировать .env.example в .env, прописать DATABASE_URL, затем `pip install -r requirements.txt` и `uvicorn app.main:app --reload --port 8000`.

Проверка: [docs/VERIFY.md](docs/VERIFY.md) или `./scripts/check_api.sh`.
