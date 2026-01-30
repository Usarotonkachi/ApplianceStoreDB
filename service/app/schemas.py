from pydantic import BaseModel, Field


class AddItemToOrderRequest(BaseModel):
    order_id: int
    nomenclature_id: int
    quantity: int = Field(..., gt=0)


class OrderItemResponse(BaseModel):
    order_id: int
    nomenclature_id: int
    quantity: int

    class Config:
        from_attributes = True


class ErrorResponse(BaseModel):
    detail: str
