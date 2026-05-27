# AI Language Trainer

Профессиональный веб-тренажер английского языка, построенный на стеке технологий **NVIDIA AI** (Llama 3.3, Riva Magpie-TTS, Flux.1). 

Проект спроектирован с учетом стандартов Open Source: модульная архитектура, покрытие тестами (pytest), полная контейнеризация (Docker) и автоматизация сборки (Makefile).

## 🌟 Ключевые возможности
- **Immersive Environment**: ИИ генерирует визуальный фон (Flux.1) и отыгрывает роль.
- **High-Fidelity Audio**: gRPC-интеграция NVIDIA Riva для естественного голоса без задержек.
- **Smart Learning Tools**: Размытие текста (Blur Mode), умные подсказки (Smart Hints), мгновенный перевод и анализ грамматики.
- **Zero-Config Frontend**: Чистый Vanilla JS и Tailwind CSS. Не требует `node_modules`.

---

## 📁 Структура проекта (Clean Architecture)

Проект строго разделен на независимые модули:

```mermaid
graph TD
    subgraph Client [Frontend - Vanilla JS]
        HTML[index.html: Структура и UI]
        CSS[style.css: Дизайн и Tailwind]
        JS[script.js: Бизнес-логика]
    end

    subgraph Server [Backend - FastAPI]
        Main[main.py: API Роуты]
        Storage[(storage.py: In-Memory БД)]
        Services[services.py: Вызовы NVIDIA]
        Tests[tests/: Автотесты pytest]
        Main --> Storage
        Main --> Services
    end

    subgraph Cloud [NVIDIA AI Cloud]
        LLM[Llama 3.3: Текст]
        TTS[Magpie-TTS: Голос]
    end

    JS -- HTTP POST --> Main
    Services -- REST / gRPC --> LLM
    Services --> TTS
```

---

## 🚀 Быстрый старт (Docker)

Проект полностью контейнеризован. Вам не нужно устанавливать Python на ваш компьютер.
Убедитесь, что у вас установлен **Docker** и **Docker Compose**.

1. Создайте файл `backend/.env` и добавьте ключи:
```env
NVIDIA_API_KEY=ваш_ключ
RIVA_API_KEY=опционально_другой_ключ_для_голоса
FLUX_API_KEY=опционально_другой_ключ_для_картинок
```

2. Запустите проект одной командой:
```bash
make run
```
* Backend API будет доступно по адресу: http://localhost:8000/docs
* Frontend интерфейс будет доступен по адресу: http://localhost:3000

Для остановки контейнеров используйте `make stop`.

---

## 🛠 Разработка и Тестирование (Локально)

Если вы хотите запустить проект без Docker для разработки:

```bash
# Установка зависимостей
make install

# Запуск автотестов
make test
```

## 🔄 Как работает система (Sequence)

Ниже представлена диаграмма взаимодействия компонентов во время отправки голосового сообщения:

```mermaid
sequenceDiagram
    autonumber
    actor User as Пользователь
    participant JS as Frontend (script.js)
    participant API as Backend (main.py)
    participant Svc as Backend (services.py)
    participant NV as NVIDIA Cloud

    User->>JS: Отправляет сообщение
    JS->>API: POST /api/chat/message
    API->>Svc: call_llm(prompt, history)
    Svc->>NV: Llama 3.3
    NV-->>Svc: JSON (Ответ + Разбор ошибок)
    API->>Svc: generate_speech(reply)
    Svc->>NV: Magpie-TTS (gRPC)
    NV-->>API: Аудио в формате WAV
    API-->>JS: Возвращает данные на экран
    JS->>User: Отображает текст и играет звук
```
