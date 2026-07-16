# Arquitectura Rust — Tradicional

Este proyecto sigue una **arquitectura por capas** (tradicional) con Rust y Axum framework async.

## Estructura de carpetas

```
src/
├── handlers/           # HTTP handlers (controllers) async
├── models/             # Structs de dominio (entidades)
├── services/           # Lógica de negocio async
├── repository/         # Acceso a datos (SQLx queries) async
├── middleware/         # Middleware HTTP (auth, logging, CORS)
├── utils/              # Utilidades (logger, validator, errors)
└── main.rs             # Entry point, setup server

tests/
├── unit/               # Tests unitarios
├── integration/        # Tests de integración async
└── functional/         # Tests funcionales (API E2E)
```

## Capas

1. **Handlers** (HTTP layer): Reciben requests, extraen data, llaman services, devuelven responses
2. **Services**: Lógica de negocio async, orquestación
3. **Repository**: Acceso a base de datos (SQLx), queries async
4. **Models**: Structs con serde (entidades + DTOs)
5. **Middleware**: Tower middleware (logging, tracing, error handling)
6. **Utils**: Helpers compartidos (errors, config)

## Flujo de request

```
HTTP Request → Middleware → Handler → Service → Repository → DB (async)
                                         ↓
HTTP Response ← Handler ← ──────────────┘
```

## Principios

- **Async/await** en toda la stack (Tokio runtime)
- **Type safety** extremo (Result<T, E> en todas partes)
- **Ownership** y borrowing de Rust
- **Error handling** con `thiserror` para custom errors y `anyhow` para propagación
- **Dependency injection** vía `Arc<AppState>` compartido
- **Axum extractors** para validación y parsing

## Convenciones Rust

- Módulos organizados por feature (`mod.rs` como index)
- `Result<T, AppError>` como tipo de retorno estándar
- `async fn` para todas las operaciones I/O
- Traits para abstraer comportamiento
- Lifetime annotations cuando sea necesario
