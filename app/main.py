from fastapi import FastAPI
from app.backend.db import engine, Base
from app.api import category, product

# Создание таблиц
Base.metadata.create_all(bind=engine)

app = FastAPI(title="FastAPI App")

app.include_router(category.router)
app.include_router(product.router)


@app.get("/")
async def root():
    return {"message": "Welcome to FastAPI App"}
