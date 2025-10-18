from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

class Item(BaseModel):
    name: str
    description: Optional[str] = None
    value: float

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns a confirmation with a generated ID
    """
    # Generate a random ID for the new item
    item_id = str(uuid.uuid4())
    
    # Here you would normally save to a database
    # For this example, we'll just return the data with the generated ID
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "value": item.value,
        "message": "Item created successfully"
    }

# Additional endpoint to test the API
@app.get("/")
async def root():
    return {"message": "FastAPI POST endpoint is running!"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)