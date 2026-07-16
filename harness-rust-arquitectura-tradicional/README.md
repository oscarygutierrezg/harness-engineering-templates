# Harness Rust — Arquitectura Tradicional

Template parametrizable para proyectos Rust con Axum framework y arquitectura por capas async.

## 🚀 Inicio Rápido

### Como template (crear nuevo proyecto)

```bash
# 1. Clonar este repo
git clone https://github.com/tu-org/harness-rust-arquitectura-tradicional.git mi-proyecto
cd mi-proyecto

# 2. Ejecutar script de inicialización (parametriza el proyecto)
./template-init.sh

# 3. Build y verificar
cargo build
./init.sh
```

### Como proyecto existente

```bash
cargo build
./init.sh
```

## 📁 Estructura

```
├── .claude/              # Configuración agéntica
├── AGENTS.md             # Roles de agentes
├── CHECKPOINTS.md        # Checkpoints de progreso
├── feature_list.json     # Inventario de features
├── progress/             # Estado de desarrollo
├── docs/                 # Documentación técnica
├── src/                  # Código fuente
│   ├── handlers/         # HTTP handlers (controllers)
│   ├── models/           # Modelos SQLx (entidades)
│   ├── services/         # Lógica de negocio async
│   ├── repository/       # Capa de datos async
│   ├── middleware/       # Middleware HTTP
│   └── utils/            # Utilidades
├── tests/                # Tests
│   ├── unit/             # Tests unitarios
│   ├── integration/      # Tests de integración async
│   └── functional/       # Tests E2E
├── src/main.rs           # Entry point
├── init.sh               # Script de verificación
├── template-init.sh      # Parametrización del template
└── Cargo.toml            # Dependencias Rust
```

## 🎯 Features disponibles

Ver [feature_list.json](feature_list.json) para el inventario completo:

1. **axum_app_base** - Aplicación base con Axum
2. **database_async** - SQLx async + PostgreSQL
3. **crud_endpoints_async** - Endpoints REST async
4. **error_handling** - Manejo de errores con thiserror
5. **validation** - Validación con serde + validator
6. **logging** - Logging con tracing

## 🧪 Testing

```bash
cargo test
cargo test -- --nocapture
cargo tarpaulin  # cobertura (requiere tarpaulin)
```

## 📖 Documentación

- [architecture.md](docs/architecture.md) - Decisiones arquitectónicas
- [conventions.md](docs/conventions.md) - Estándares de código
- [verification.md](docs/verification.md) - Checklist de calidad
- [TEMPLATE.md](TEMPLATE.md) - Uso como template

## 🤖 Desarrollo Agéntico

Este proyecto usa un sistema de agentes (Leader, Implementer, Reviewer) para desarrollo incremental.

Ver [AGENTS.md](AGENTS.md) y [CLAUDE.md](CLAUDE.md) para detalles.

## 📦 Tecnologías

- **Rust 2021 Edition** - Lenguaje
- **Axum 0.7** - Web framework async
- **SQLx 0.7** - ORM async
- **Tracing** - Logging estructurado
- **Serde** - Serialización
- **Tokio** - Runtime async

## 📄 Licencia

MIT
