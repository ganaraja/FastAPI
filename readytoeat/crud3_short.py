from fastapi import Depends, FastAPI, HTTPException, status
from pydantic import BaseModel, Field

app = FastAPI(title="Items API")


class ItemCreate(BaseModel):
    name: str = Field(..., min_length=1)
    price: float = Field(..., gt=0)


class ItemResponse(ItemCreate):
    id: int


items: dict[int, ItemResponse] = {}
next_id = 1


def get_or_404(item_id: int) -> ItemResponse:
    if item_id not in items:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Item not found")
    return items[item_id]


@app.post("/items", response_model=ItemResponse, status_code=status.HTTP_201_CREATED)
async def create_item(item: ItemCreate):
    global next_id
    new_item = ItemResponse(id=next_id, **item.model_dump())
    items[next_id] = new_item
    next_id += 1
    return new_item


@app.get("/items/{item_id}", response_model=ItemResponse)
async def read_item(existing_item: ItemResponse = Depends(get_or_404)):
    return existing_item


@app.put("/items/{item_id}", response_model=ItemResponse)
async def update_item(item: ItemCreate, existing_item: ItemResponse = Depends(get_or_404)):
    updated = ItemResponse(id=existing_item.id, **item.model_dump())
    items[existing_item.id] = updated
    return updated


@app.delete("/items/{item_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_item(existing_item: ItemResponse = Depends(get_or_404)):
    del items[existing_item.id]

# • Automatic Parameter Resolution: FastAPI matches {item_id} in the route path to the item_id: int argument inside get_or_404 automatically—no manual wiring needed.
# • Cleaner Endpoints: read_item, update_item, and delete_item don't even need item_id in their signatures anymore; they just accept the resolved existing_item.
# • Testability: In pytest, you can swap out get_or_404 using app.dependency_overrides[get_or_404] without touching route logic.