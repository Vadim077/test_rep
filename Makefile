.PHONY: help install test run dev stop clean

# Цель по умолчанию
help:
	@echo "Доступные команды:"
	@echo "  make install  - Установить зависимости локально (в виртуальное окружение)"
	@echo "  make test     - Запустить автотесты (через pytest)"
	@echo "  make run      - Запустить весь проект через Docker Compose"
	@echo "  make dev      - Запустить локально без Docker (Backend + Frontend)"
	@echo "  make stop     - Остановить Docker контейнеры"
	@echo "  make clean    - Очистить временные файлы (кэш, __pycache__)"

install:
	cd backend && pip install -r requirements.txt

test:
	cd backend && pytest -v

run:
	docker-compose up --build -d
	@echo "Backend доступен по адресу: http://localhost:8000/docs"
	@echo "Frontend доступен по адресу: http://localhost:3000"

dev:
	@echo "Запускаем Backend на порту 8000 и Frontend на порту 3000..."
	@start "Backend" cmd /c "cd backend && uvicorn main:app --reload"
	@start "Frontend" cmd /c "cd frontend && python -m http.server 3000"
	@echo "Серверы запущены в отдельных окнах!"

stop:
	docker-compose down

clean:
	find . -type d -name "__pycache__" -exec rm -r {} +
	find . -type f -name "*.pyc" -delete
	find . -type d -name ".pytest_cache" -exec rm -r {} +
