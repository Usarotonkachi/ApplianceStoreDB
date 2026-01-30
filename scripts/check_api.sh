#!/usr/bin/env bash
# check_api.sh — прогон POST /orders/items (нужен docker compose up -d)

set -e
BASE="${BASE_URL:-http://localhost:8000}"

echo "1. health"
curl -s "$BASE/health"
echo ""

echo "2. add 2 pcs"
curl -s -X POST "$BASE/orders/items" -H "Content-Type: application/json" \
  -d '{"order_id": 1, "nomenclature_id": 1, "quantity": 2}'
echo ""

echo "3. add 3 more (same item)"
curl -s -X POST "$BASE/orders/items" -H "Content-Type: application/json" \
  -d '{"order_id": 1, "nomenclature_id": 1, "quantity": 3}'
echo ""

echo "4. expect 409 (out of stock)"
curl -s -w " [%{http_code}]" -X POST "$BASE/orders/items" -H "Content-Type: application/json" \
  -d '{"order_id": 1, "nomenclature_id": 1, "quantity": 10}'
echo ""

echo "5. expect 404 (order not found)"
curl -s -w " [%{http_code}]" -X POST "$BASE/orders/items" -H "Content-Type: application/json" \
  -d '{"order_id": 999, "nomenclature_id": 1, "quantity": 1}'
echo ""
