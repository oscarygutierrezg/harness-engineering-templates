# Arquitectura FastAPI — Tradicional

Este proyecto sigue una **arquitectura por capas** (tradicional) con FastAPI.

## Estructura de carpetas

```
src/
├── __init__.py
├── main.py             # Aplicación FastAPI
├── config.py           # Configuraciones (Pydantic Settings)
├── models/             # Modelos SQLAlchemy async (entidades)
├── schemas/            # Esquemas Pydantic (validación + serialización)
├── routers/            # APIRouter (endpoints HTTP)
├── services/           # Lógica de negocio async
├── dependencies/       # Dependency injection (DB sessions, auth, etc.)
└── utils/              # Utilidades comunes (helpers, decoradores)

tests/
├── unit/               # Tests unitarios (servicios, modelos)
├── integration/        # Tests de integración (DB async, servicios externos)
└── functional/         # Tests funcionales (API E2E con httpx)
```

## Capas

1. **Routers** (APIRouter): Definición de endpoints HTTP, manejo de request/response
2. **Schemas** (Pydantic): Validación automática + serialización
3. **Services**: Lógica de negocio, orquestación
4. **Models**: Entidades persistibles (SQLAlchemy async)
5. **Dependencies**: Dependency injection (DB sessions, auth, etc.)

## Flujo de request

```
HTTP Request → Router → Schema (auto-validación) → Service → Model → DB (async)
                                                        ↓
HTTP Response ← Schema (auto-serialización) ← ──────────┘
```

## Principios

- **Dependency injection** nativo de FastAPI (`Depends()`)
- **Async/await** para operaciones IO (DB, HTTP)
- **Type hints obligatorios** (FastAPI los usa para validación)
- **OpenAPI automático** (Swagger UI + ReDoc)
- **Pydantic** para validación y configuración

## Ventajas vs Flask

- Validación automática con type hints
- Async nativo
- Documentación OpenAPI automática
- Mejor rendimiento en operaciones async
