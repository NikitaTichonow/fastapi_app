.PHONY: install run dev clean db-init

# Установка зависимостей
install:
	pip install -r requirements.txt

# Запуск приложения (production)
run:
	uvicorn app.main:app --host 0.0.0.0 --port 8000

# Запуск в режиме разработки (autoreload)
dev:
	uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Очистка кэша и временных файлов
clean:
	del /s /q __pycache__
	del /s /q *.pyc
	del /s /q .pytest_cache
	del /s /q .mypy_cache

# Инициализация базы данных
db-init:
	python -c "from app.backend.db import engine, Base; Base.metadata.create_all(bind=engine)"

# Запуск миграций Alembic
migrate:
	alembic upgrade head

# Создание новой миграции
migrate-gen:
	alembic revision --autogenerate -m "$(MSG)"

# Помощь
help:
	@echo "Доступные команды:"
	@echo "  make install     - Установка зависимостей"
	@echo "  make run         - Запуск приложения (production)"
	@echo "  make dev         - Запуск в режиме разработки"
	@echo "  make clean       - Очистка кэша"
	@echo "  make db-init     - Инициализация БД"
	@echo "  make migrate     - Применение миграций"
	@echo "  make migrate-gen - Создание миграции (make migrate-gen MSG='name')"
