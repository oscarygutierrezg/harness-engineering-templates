# Harness Python Flask — Arquitectura Tradicional

Template parametrizable para proyectos Flask con arquitectura por capas.

## 🚀 Inicio Rápido

### Como template (crear nuevo proyecto)

```bash
# 1. Clonar este repo
git clone https://github.com/tu-org/harness-python-flask.git mi-proyecto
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
│   ├── models/           # Modelos SQLAlchemy
│   ├── schemas/          # Esquemas Marshmallow
│   ├── routes/           # Blueprints Flask
│   ├── services/         # Lógica de negocio
│   ├── exceptions/       # Excepciones custom
│   └── utils/            # Utilidades
├── tests/                # Tests
│   ├── unit/             # Tests unitarios
│   ├── integration/      # Tests de integración
│   └── functional/       # Tests E2E
├── init.sh               # Script de verificación
├── template-init.sh      # Parametrización del template
└── requirements.txt      # Dependencias Python
```

## 🎯 Features disponibles

Ver [feature_list.json](feature_list.json) para el inventario completo:

1. **flask_app_base** - Base de aplicación Flask
2. **database_setup** - SQLAlchemy + migraciones
3. **crud_endpoints** - Endpoints REST completos
4. **error_handling** - Manejo de errores
5. **validation** - Validación con Marshmallow
6. **logging** - Logging estructurado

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

## 🤖 Desarrollo Agéntico

Este proyecto usa un sistema de agentes (Leader, Implementer, Reviewer) para desarrollo incremental.

Ver [AGENTS.md](AGENTS.md) y [CLAUDE.md](CLAUDE.md) para detalles.

## 📦 Tecnologías

- **Flask 3.0** - Web framework
- **SQLAlchemy** - ORM
- **Marshmallow** - Validación/serialización
- **Pytest** - Testing
- **Python 3.9+**

## 📄 Licencia

MIT
