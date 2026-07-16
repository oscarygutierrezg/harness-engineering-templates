# Arquitectura Go — Tradicional

Este proyecto sigue una **arquitectura por capas** (tradicional) con Go y Gin framework.

## Estructura de carpetas

```
src/
├── handlers/           # HTTP handlers (controllers)
├── models/             # Modelos GORM (entidades de DB)
├── services/           # Lógica de negocio
├── repository/         # Acceso a datos (GORM queries)
├── middleware/         # Middleware HTTP (auth, logging, CORS)
└── utils/              # Utilidades (logger, validator, errors)

tests/
├── unit/               # Tests unitarios (services, utils)
├── integration/        # Tests de integración (DB, repository)
└── functional/         # Tests funcionales (API E2E con httptest)

main.go                 # Entry point, setup server
```

## Capas

1. **Handlers** (HTTP layer): Reciben requests, validan, llaman services, devuelven responses
2. **Services**: Lógica de negocio, orquestación entre repositories
3. **Repository**: Acceso a base de datos (GORM), queries
4. **Models**: Structs GORM (entidades persistibles)
5. **Middleware**: Interceptores HTTP (logging, auth, error handling)
6. **Utils**: Helpers compartidos

## Flujo de request

```
HTTP Request → Middleware → Handler → Service → Repository → DB
                                         ↓
HTTP Response ← Handler ← ──────────────┘
```

## Principios

- **Dependency injection** manual (constructores)
- **Interfaces** para desacoplar capas (ej: `ItemRepository` interface)
- **Error handling** con errores tipados y middleware
- **Context propagation** para timeouts y cancelación
- **Gin router** para routing y middleware HTTP

## Convenciones Go

- Un paquete por capa (handlers, services, repository)
- Interfaces definidas en el consumidor
- Error handling explícito (no panic)
- Context como primer parámetro en funciones I/O
