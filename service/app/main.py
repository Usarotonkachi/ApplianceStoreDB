from fastapi import FastAPI, Depends, HTTPException
from sqlalchemy.orm import Session

from app.config import settings
from app.database import get_db
from app.models import Order, OrderItem, Nomenclature
from app.schemas import AddItemToOrderRequest, OrderItemResponse, ErrorResponse

app = FastAPI(title=settings.app_name, version="1.0.0")


@app.post(
    "/orders/items",
    response_model=OrderItemResponse,
    responses={
        404: {"model": ErrorResponse, "description": "Заказ или номенклатура не найдены"},
        409: {"model": ErrorResponse, "description": "Товара нет в наличии"},
    },
)
def add_item_to_order(body: AddItemToOrderRequest, db: Session = Depends(get_db)):
    """Добавить/увеличить позицию в заказе. Нет на складе — 409."""
    order = db.query(Order).filter(Order.id == body.order_id).first()
    if not order:
        raise HTTPException(status_code=404, detail="Заказ не найден")

    nomenclature = db.query(Nomenclature).filter(Nomenclature.id == body.nomenclature_id).first()
    if not nomenclature:
        raise HTTPException(status_code=404, detail="Номенклатура не найдена")

    existing_item = (
        db.query(OrderItem)
        .filter(OrderItem.order_id == body.order_id, OrderItem.nomenclature_id == body.nomenclature_id)
        .first()
    )
    new_quantity = (existing_item.quantity if existing_item else 0) + body.quantity

    if nomenclature.quantity < new_quantity:
        raise HTTPException(
            status_code=409,
            detail=f"Товара нет в наличии. Доступно: {nomenclature.quantity}, запрошено в заказе: {new_quantity}",
        )

    if existing_item:
        existing_item.quantity = new_quantity
        db.commit()
        db.refresh(existing_item)
        return existing_item
    else:
        item = OrderItem(
            order_id=body.order_id,
            nomenclature_id=body.nomenclature_id,
            quantity=body.quantity,
        )
        db.add(item)
        db.commit()
        db.refresh(item)
        return item


@app.get("/health")
def health():
    return {"status": "ok"}
