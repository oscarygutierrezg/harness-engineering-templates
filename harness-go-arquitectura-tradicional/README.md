# Harness Go — Arquitectura Tradicional

Template parametrizable para proyectos Go con Gin framework y arquitectura por capas.

## 🚀 Inicio Rápido

### Como template (crear nuevo proyecto)

```bash
# 1. Clonar este repo
git clone https://github.com/tu-org/harness-go-arquitectura-tradicional.git mi-proyecto
cd mi-proyecto

# 2. Ejecutar script de inicialización (parametriza el proyecto)
./template-init.sh

# 3. Inicializar módulo Go e instalar dependencias
go mod download

# 4. Verificar
./init.sh
```

### Como proyecto existente

```bash
go mod download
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
│   ├── models/           # Modelos GORM (entidades)
│   ├── services/         # Lógica de negocio
│   ├── repository/       # Capa de datos
│   ├── middleware/       # Middleware HTTP
│   └── utils/            # Utilidades
├── tests/                # Tests
│   ├── unit/             # Tests unitarios
│   ├── integration/      # Tests de integración
│   └── functional/       # Tests E2E
├── main.go               # Entry point
├── init.sh               # Script de verificación
├── template-init.sh      # Parametrización del template
└── go.mod                # Dependencias Go
```

## 🎯 Features disponibles

Ver [feature_list.json](feature_list.json) para el inventario completo:

1. **gin_app_base** - Aplicación base con Gin
2. **database_setup** - GORM + PostgreSQL
3. **crud_endpoints** - Endpoints REST completos
4. **error_handling** - Manejo de errores centralizado
5. **validation** - Validación de requests
6. **logging** - Logging estructurado con zerolog

## 🧪 Testing

```bash
go test ./tests/... -v
go test ./tests/... -cover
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

- **Go 1.21** - Lenguaje
- **Gin** - Web framework
- **GORM** - ORM
- **Zerolog** - Logging estructurado
- **Validator** - Validación de datos

## 📄 Licencia

MIT
