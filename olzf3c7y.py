from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uvicorn
import random
import string

app = FastAPI()

# Define a request model for the POST endpoint
class PostRequest(BaseModel):
    name: str
    email: str
    message: Optional[str] = None

# Define a response model
class PostResponse(BaseModel):
    id: str
    message: str
    received_data: PostRequest

@app.post("/data", response_model=PostResponse)
async def handle_post_request(request: PostRequest):
    """
    POST endpoint that accepts JSON data and returns a response with a random ID
    """
    # Generate a random ID for the response
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    
    response_data = PostResponse(
        id=random_id,
        message="Data received successfully",
        received_data=request
    )
    
    return response_data

# For testing purposes, run the server when this file is executed directly
if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)