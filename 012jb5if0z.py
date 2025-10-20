from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

# Define a request model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    value: int

# POST endpoint
@app.post("/items/")
async def create_item(item: Item):
    """
    Accepts a POST request with item data and returns a confirmation with generated ID
    """
    # Generate a random ID for the new item
    item_id = str(uuid.uuid4())
    
    # Here you would typically save to a database
    # For this example, we'll just return the data with the generated ID
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "value": item.value,
        "message": "Item created successfully"
    }

# Health check endpoint
@app.get("/")
def read_root():
    return {"status": "FastAPI server is running", "endpoints": ["/items/ (POST)"]}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)