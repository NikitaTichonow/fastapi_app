# 🚀 FastAPI E-Commerce API

Современное REST API для управления категориями и товарами, построенное на **FastAPI** с использованием **SQLAlchemy 2.0**, **Pydantic v2** и **SQLite**.

---

## 📋 Оглавление

- [Возможности](#-возможности)
- [Технологический стек](#-технологический-стек)
- [Структура проекта](#-структура-проекта)
- [Быстрый старт](#-быстрый-старт)
- [API Endpoints](#-api-endpoints)
- [Примеры запросов](#-примеры-запросов)
- [Make команды](#-make-команды)
- [Модели данных](#-модели-данных)
- [Вклад в проект](#-вклад-в-проект)

---

## ✨ Возможности

- 🏷️ **Категории** — древовидная структура с поддержкой вложенности (родительские/дочерние категории)
- 📦 **Товары** — управление ценами, наличием и привязкой к категориям
- 🔗 **Валидация данных** — Pydantic v2 схемы с полной валидацией
- 🗄️ **База данных** — SQLAlchemy 2.0 ORM с SQLite
- 🔧 **Миграции** — Alembic для управления схемой БД
- 📖 **Автодокументация** — Swagger UI и ReDoc из коробки
- 🔄 **Каскадное удаление** — при удалении категории удаляются все связанные товары

---

## 🛠 Технологический стек

| Технология | Версия | Описание |
|------------|--------|----------|
| **Python** | ≥3.10 | Язык программирования |
| **FastAPI** | ≥0.109.0 | Асинхронный веб-фреймворк |
| **SQLAlchemy** | ≥2.0.25 | ORM с поддержкой typed columns |
| **Pydantic** | ≥2.5.0 | Валидация данных через type hints |
| **Alembic** | ≥1.13.0 | Миграции базы данных |
| **Uvicorn** | ≥0.27.0 | ASGI сервер |

---

## 📁 Структура проекта

```
fastapi_app/
├── app/
│   ├── api/              # API роутеры (endpoints)
│   │   ├── category.py   # Эндпоинты категорий
│   │   └── product.py    # Эндпоинты товаров
│   ├── backend/          # Конфигурация БД
│   │   ├── db.py         # Инициализация SQLAlchemy
│   │   └── dependencies.py # Зависимости (get_db)
│   ├── crud/             # Операции с данными (Create, Read, Update, Delete)
│   │   ├── category.py
│   │   └── product.py
│   ├── models/           # SQLAlchemy модели
│   │   ├── category.py
│   │   └── product.py
│   ├── schemas/          # Pydantic схемы для валидации
│   │   ├── category.py
│   │   └── product.py
│   ├── main.py           # Точка входа приложения
│   └── __init__.py
├── alembic/              # Миграции Alembic
│   ├── versions/         # Файлы миграций
│   └── env.py
├── .venv/                # Виртуальное окружение
├── requirements.txt      # Зависимости проекта
├── requirements-dev.txt  # Зависимости для разработки
├── pyproject.toml        # Конфигурация проекта (isort, black)
├── Makefile              # Команды для разработки
├── alembic.ini           # Конфигурация Alembic
└── README.md
```

---

## 🏁 Быстрый старт

### Требования

- Python 3.10+
- pip
- make (опционально, для Windows можно использовать команды напрямую)

### Установка

```bash
# Клонирование репозитория
git clone <repository-url>
cd fastapi_app

# Создание виртуального окружения
python -m venv .venv

# Активация виртуального окружения
# Windows
.venv\Scripts\activate
# Linux/Mac
source .venv/bin/activate

# Установка зависимостей
pip install -r requirements.txt
```

### Инициализация базы данных

```bash
# Создание всех таблиц в БД
python -c "from app.backend.db import engine, Base; Base.metadata.create_all(bind=engine)"

# Или через make
make db-init
```

### Запуск приложения

```bash
# Режим разработки (с автоперезагрузкой)
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Или через make
make dev

# Production режим
uvicorn app.main:app --host 0.0.0.0 --port 8000

# Или через make
make run
```

### Документация API

После запуска откройте в браузере:

- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc
- **Главная страница**: http://localhost:8000

---

## 🌐 API Endpoints

### Категории

| Метод | Endpoint | Описание | Статус |
|-------|----------|----------|--------|
| `GET` | `/categories/` | Получить все категории | `200 OK` |
| `POST` | `/categories/` | Создать категорию | `201 Created` |
| `GET` | `/categories/{id}` | Получить категорию по ID | `200 OK` / `404 Not Found` |
| `PATCH` | `/categories/{id}` | Обновить категорию | `200 OK` / `404 Not Found` |
| `DELETE` | `/categories/{id}` | Удалить категорию | `200 OK` |

### Товары

| Метод | Endpoint | Описание | Статус |
|-------|----------|----------|--------|
| `GET` | `/products/` | Получить все товары | `200 OK` |
| `POST` | `/products/` | Создать товар | `201 Created` |
| `GET` | `/products/{id}` | Получить товар по ID | `200 OK` / `404 Not Found` |
| `PATCH` | `/products/{id}` | Обновить товар | `200 OK` / `400 Bad Request` / `404 Not Found` |
| `DELETE` | `/products/{id}` | Удалить товар | `200 OK` |

---

## 📝 Примеры запросов

### Создание категории

```bash
curl -X POST "http://localhost:8000/categories/" \
  -H "Content-Type: application/json" \
  -d '{"name": "Электроника", "slug": "electronics", "is_active": true}'
```

### Создание подкатегории

```bash
curl -X POST "http://localhost:8000/categories/" \
  -H "Content-Type: application/json" \
  -d '{"name": "Смартфоны", "slug": "smartphones", "parent_id": 1, "is_active": true}'
```

### Создание товара

```bash
curl -X POST "http://localhost:8000/products/" \
  -H "Content-Type: application/json" \
  -d '{"name": "iPhone 15", "slug": "iphone-15", "price": 999.99, "in_stock": true, "category_id": 2}'
```

### Получение всех товаров

```bash
curl "http://localhost:8000/products/"
```

### Обновление товара (частичное)

```bash
curl -X PATCH "http://localhost:8000/products/1" \
  -H "Content-Type: application/json" \
  -d '{"price": 899.99}'
```

### Удаление категории

```bash
curl -X DELETE "http://localhost:8000/categories/1"
```

---

## 🎯 Make команды

| Команда | Описание |
|---------|----------|
| `make install` | Установка зависимостей из `requirements.txt` |
| `make run` | Запуск приложения в production режиме |
| `make dev` | Запуск в режиме разработки (autoreload) |
| `make clean` | Очистка кэша и временных файлов (`__pycache__`, `*.pyc`) |
| `make db-init` | Инициализация базы данных (создание таблиц) |
| `make migrate` | Применение всех миграций Alembic |
| `make migrate-gen MSG="name"` | Создание новой миграции (укажите сообщение) |
| `make help` | Показать все доступные команды |

> **Для Windows без make:** Используйте команды напрямую или установите [GNU Make для Windows](https://gnuwin32.sourceforge.net/packages/make.htm). Альтернативно можно использовать PowerShell или CMD с прямым вызовом команд из Makefile.

---

## 📊 Модели данных

### Category

```python
class Category(Base):
    __tablename__ = "categories"

    id: Mapped[int]              # Первичный ключ
    name: Mapped[str]            # Название (2-100 символов, не nullable)
    slug: Mapped[str]            # Уникальный slug (индексируется)
    is_active: Mapped[bool]      # Статус активности (default=True)
    parent_id: Mapped[int | None] # ID родительской категории (nullable)
    
    # Отношения
    parent: Mapped[Category]     # Родительская категория
    children: Mapped[list[Category]]  # Дочерние категории (каскадное удаление)
    products: Mapped[list[Product]]   # Связанные товары (каскадное удаление)
```

### Product

```python
class Product(Base):
    __tablename__ = "products"

    id: Mapped[int]           # Первичный ключ
    name: Mapped[str]         # Название (не nullable)
    slug: Mapped[str]         # Уникальный slug (индексируется)
    is_active: Mapped[bool]   # Статус активности (default=True)
    price: Mapped[float]      # Цена (не nullable)
    in_stock: Mapped[bool]    # Наличие на складе (default=True)
    
    # Внешний ключ
    category_id: Mapped[int]  # ID категории (CASCADE delete/update)
    category: Mapped[Category] # Связанная категория
```

---

## 🔧 Работа с миграциями

### Создание новой миграции

```bash
# Автоматическая генерация на основе изменений моделей
make migrate-gen MSG="add_new_column_to_products"

# Или вручную
alembic revision --autogenerate -m "add_new_column_to_products"
```

### Применение миграций

```bash
# Применить все ожидающие миграции
make migrate

# Или вручную
alembic upgrade head
```

### Откат миграций

```bash
# Откат на одну миграцию назад
alembic downgrade -1

# Откат к определённой ревизии
alembic downgrade <revision_id>
```

---

**Made with ❤️ using FastAPI + SQLAlchemy 2.0 + Pydantic v2**
