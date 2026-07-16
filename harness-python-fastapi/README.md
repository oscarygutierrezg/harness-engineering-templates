# Harness Python FastAPI — Arquitectura Tradicional

Template parametrizable para proyectos FastAPI con arquitectura por capas y async.

## 🚀 Inicio Rápido

### Como template (crear nuevo proyecto)

```bash
# 1. Clonar este repo
git clone https://github.com/tu-org/harness-python-fastapi.git mi-proyecto
cd mi-proyecto

# 2. Ejecutar script de inicialización (parametriza el proyecto)
./template-init.sh

# 3. Crear virtualenv e instalar dependencias
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# 4. Verificar
./init.sh
```

### Como proyecto existente

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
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
│   ├── models/           # Modelos SQLAlchemy async
│   ├── schemas/          # Esquemas Pydantic
│   ├── routers/          # APIRouter FastAPI
│   ├── services/         # Lógica de negocio async
│   ├── dependencies/     # Dependency injection
│   └── utils/            # Utilidades
├── tests/                # Tests
│   ├── unit/             # Tests unitarios
│   ├── integration/      # Tests de integración async
│   └── functional/       # Tests E2E con httpx
├── init.sh               # Script de verificación
├── template-init.sh      # Parametrización del template
└── requirements.txt      # Dependencias Python
```

## 🎯 Features disponibles

Ver [feature_list.json](feature_list.json) para el inventario completo:

1. **fastapi_app_base** - Base de aplicación FastAPI
2. **database_async** - SQLAlchemy async + sessions
3. **crud_endpoints_async** - Endpoints REST async
4. **error_handling_fastapi** - Manejo de errores
5. **dependency_injection** - DI patterns
6. **background_tasks** - Tareas en background

## 🧪 Testing

```bash
pytest tests/ -v
pytest tests/ --cov=src --cov-report=html
```

## 📖 Documentación

- [architecture.md](docs/architecture.md) - Decisiones arquitectónicas
- [conventions.md](docs/conventions.md) - Estándares de código
- [verification.md](docs/verification.md) - Checklist de calidad
- [TEMPLATE.md](TEMPLATE.md) - Uso como template
- **OpenAPI** - http://localhost:8000/docs (Swagger UI)
- **ReDoc** - http://localhost:8000/redoc

## 🤖 Desarrollo Agéntico

Este proyecto usa un sistema de agentes (Leader, Implementer, Reviewer) para desarrollo incremental.

Ver [AGENTS.md](AGENTS.md) y [CLAUDE.md](CLAUDE.md) para detalles.

## 📦 Tecnologías

- **FastAPI 0.109** - Web framework async
- **SQLAlchemy 2.0** - ORM async
- **Pydantic 2.5** - Validación/serialización
- **Pytest + httpx** - Testing async
- **Python 3.9+**

## 📄 Licencia

MIT
