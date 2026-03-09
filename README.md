# 🚀 FastAPI E-Commerce App

Современное REST API приложение для управления категориями и товарами, построенное на **FastAPI** с использованием **SQLAlchemy** и **SQLite**.

---

## 📋 Оглавление

- [Возможности](#-возможности)
- [Технологический стек](#-технологический-стек)
- [Структура проекта](#-структура-проекта)
- [Быстрый старт](#-быстрый-старт)
- [API Endpoints](#-api-endpoints)
- [Make команды](#-make-команды)
- [Модели данных](#-модели-данных)

---

## ✨ Возможности

- 🏷️ **Категории** — древовидная структура с поддержкой вложенности
- 📦 **Товары** — управление ценами, наличием и привязкой к категориям
- 🔗 **Валидация данных** — Pydantic схемы с кастомными валидаторами
- 🗄️ **База данных** — SQLAlchemy ORM с SQLite
- 🔧 **Миграции** — Alembic для управления схемой БД
- 📖 **Автодокументация** — Swagger UI и ReDoc из коробки

---

## 🛠 Технологический стек

| Технология | Версия | Описание |
|------------|--------|----------|
| **FastAPI** | ≥0.109.0 | Веб-фреймворк |
| **SQLAlchemy** | ≥2.0.25 | ORM |
| **Pydantic** | ≥2.5.0 | Валидация данных |
| **Alembic** | ≥1.13.0 | Миграции БД |
| **Uvicorn** | ≥0.27.0 | ASGI сервер |

---

## 📁 Структура проекта

```
fastapi_app/
├── app/
│   ├── api/              # API роутеры
│   │   ├── category.py   # Эндпоинты категорий
│   │   └── product.py    # Эндпоинты товаров
│   ├── backend/          # Конфигурация БД
│   │   └── db.py
│   ├── crud/             # Операции с данными
│   │   ├── category.py
│   │   └── product.py
│   ├── models/           # SQLAlchemy модели
│   │   ├── category.py
│   │   └── product.py
│   ├── schemas/          # Pydantic схемы
│   │   ├── category.py
│   │   └── product.py
│   └── main.py           # Точка входа
├── alembic/              # Миграции Alembic
├── requirements.txt      # Зависимости
├── Makefile              # Команды для разработки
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

### Запуск приложения

```bash
# Режим разработки (с автоперезагрузкой)
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Production режим
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

### Документация API

После запуска откройте в браузере:

- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

---

## 🌐 API Endpoints

### Категории

| Метод | Endpoint | Описание |
|-------|----------|----------|
| `GET` | `/categories/` | Получить все категории |
| `GET` | `/categories/{id}` | Получить категорию по ID |
| `POST` | `/categories/` | Создать категорию |
| `PATCH` | `/categories/{id}` | Обновить категорию |
| `DELETE` | `/categories/{id}` | Удалить категорию |
| `GET` | `/categories/tree/` | Получить дерево категорий с товарами |

### Товары

| Метод | Endpoint | Описание |
|-------|----------|----------|
| `GET` | `/products/` | Получить все товары |
| `GET` | `/products/{id}` | Получить товар по ID |
| `POST` | `/products/` | Создать товар |
| `PATCH` | `/products/{id}` | Обновить товар |
| `DELETE` | `/products/{id}` | Удалить товар |

---

## 🎯 Make команды

| Команда | Описание |
|---------|----------|
| `make install` | Установка зависимостей |
| `make run` | Запуск в production режиме |
| `make dev` | Запуск в режиме разработки (autoreload) |
| `make clean` | Очистка кэша и временных файлов |
| `make db-init` | Инициализация базы данных |
| `make migrate` | Применение миграций |
| `make migrate-gen MSG="name"` | Создание новой миграции |
| `make help` | Показать все доступные команды |

> **Для Windows без make:** Используйте команды напрямую из Makefile или установите [GNU Make для Windows](https://gnuwin32.sourceforge.net/packages/make.htm).

---

## 📊 Модели данных

### Category

```python
class Category:
    id: int              # Первичный ключ
    name: str            # Название (2-100 символов)
    slug: str            # Уникальный slug
    is_active: bool      # Статус активности
    parent_id: int|null  # ID родительской категории
    products: List       # Связанные товары
    children: List       # Дочерние категории
```

### Product

```python
class Product:
    id: int           # Первичный ключ
    name: str         # Название (2-100 символов)
    slug: str         # Уникальный slug (индексируется)
    is_active: bool   # Статус активности
    price: float      # Цена
    in_stock: bool    # Наличие на складе
    category_id: int  # ID категории (внешний ключ)
```

---

## 📝 Лицензия


---

## 🤝 Вклад в проект

1. Fork репозиторий
2. Создайте ветку (`git checkout -b feature/AmazingFeature`)
3. Закоммитьте изменения (`git commit -m 'Add some AmazingFeature'`)
4. Отправьте в ветку (`git push origin feature/AmazingFeature`)
5. Откройте Pull Request

---

**Made with ❤️ using FastAPI**
