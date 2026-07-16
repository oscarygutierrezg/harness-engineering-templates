# Arquitectura Flask — Tradicional

Este proyecto sigue una **arquitectura por capas** (tradicional) con Flask.

## Estructura de carpetas

```
src/
├── __init__.py
├── app.py              # Application factory
├── config.py           # Configuraciones por entorno
├── models/             # Modelos SQLAlchemy (entidades)
├── schemas/            # Esquemas Marshmallow (validación/serialización)
├── routes/             # Blueprints y endpoints HTTP
├── services/           # Lógica de negocio
├── exceptions/         # Excepciones personalizadas
└── utils/              # Utilidades comunes (helpers, decoradores)

tests/
├── unit/               # Tests unitarios (servicios, modelos)
├── integration/        # Tests de integración (DB, servicios externos)
└── functional/         # Tests funcionales (API E2E)
```

## Capas

1. **Routes** (blueprints): Definición de endpoints HTTP, manejo de request/response
2. **Schemas**: Validación de datos con Marshmallow
3. **Services**: Lógica de negocio, orquestación
4. **Models**: Entidades persistibles (SQLAlchemy)
5. **Utils**: Helpers y utilidades transversales

## Flujo de request

```
HTTP Request → Blueprint → Schema (validación) → Service → Model → DB
                                                      ↓
HTTP Response ← Schema (serialización) ← ─────────────┘
```

## Principios

- **Factory pattern** para crear la app (permite múltiples entornos)
- **Blueprints** para modularizar rutas
- **Separation of concerns** (ruta ≠ lógica de negocio)
- **Configuración por entorno** (dev, test, prod)
