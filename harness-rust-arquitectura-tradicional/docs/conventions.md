# Convenciones de código — Rust

## Estilo

- **rustfmt**: Formateo automático (siempre ejecutar)
- **clippy**: Linter oficial de Rust (nivel pedantic)
- **Rust API Guidelines**: Guía oficial de diseño
- **Line length**: 100 caracteres (default rustfmt)

## Nomenclatura

- **Archivos/módulos**: `snake_case.rs`
- **Structs/Enums/Traits**: `PascalCase`
- **Funciones/variables**: `snake_case`
- **Constantes**: `UPPER_SNAKE_CASE`
- **Lifetimes**: `'a`, `'b` (lowercase)

## Organización de imports

```rust
// Standard library
use std::sync::Arc;

// External crates
use axum::{Router, routing::get};
use sqlx::PgPool;
use serde::{Deserialize, Serialize};

// Local modules
use crate::models::Item;
use crate::services::ItemService;
```

## Manejo de errores

- Usar `Result<T, E>` en todas las funciones fallibles
- Custom error type con `thiserror`:
  ```rust
  #[derive(thiserror::Error, Debug)]
  pub enum AppError {
      #[error("Not found: {0}")]
      NotFound(String),
      // ...
  }
  ```
- Propagar errores con `?` operator
- `anyhow::Result` para funciones de alto nivel
- Implementar `IntoResponse` para errores HTTP

## Async

- **Siempre** usar `async fn` para I/O (DB, HTTP, archivos)
- `.await` después de futures
- `tokio::spawn` para tasks concurrentes
- `Arc<T>` para compartir estado entre tasks

## Testing

- Tests en módulos inline: `#[cfg(test)] mod tests { ... }`
- Tests de integración en `tests/`
- Mocks con traits y structs mock
- `#[tokio::test]` para tests async
- Coverage con `cargo tarpaulin`

## Serialización

- `#[derive(Serialize, Deserialize)]` para DTOs
- `#[serde(rename_all = "camelCase")]` para JSON
- Validación con `validator` crate

## Ownership

- Preferir borrowing (`&T`) sobre owned (`T`) cuando sea posible
- `Clone` solo cuando sea necesario
- `Arc` para compartir ownership entre threads
- Lifetimes explícitos cuando el compilador lo requiera

## Configuración

- Usar `dotenvy` para `.env`
- Struct de config con validación
- No hardcodear secrets

## Commits

- Formato: `tipo: descripción breve`
- Tipos: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`
- Ejemplo: `feat: add async item creation endpoint`
