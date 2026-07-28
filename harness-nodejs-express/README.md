# Harness Node.js/Express — Arquitectura Tradicional

Template parametrizable para proyectos Node.js con Express, PostgreSQL y Knex.js, con arquitectura por capas.

## 🚀 Inicio Rápido

### Como template (crear nuevo proyecto)

```bash
# 1. Clonar este repo
git clone https://github.com/tu-org/harness-nodejs-express.git mi-proyecto
cd mi-proyecto

# 2. Ejecutar script de inicialización (parametriza el proyecto)
./template-init.sh

# 3. Instalar dependencias
npm install

# 4. Levantar PostgreSQL (local o vía Docker)
docker run --name pg-dev -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:15-alpine

# 5. Ejecutar migraciones
npm run migrate

# 6. Verificar
./init.sh
```

### Como proyecto existente

```bash
npm install
npm run migrate
./init.sh
```

## 📁 Estructura

```
├── .claude/              # Configuración agéntica
├── AGENTS.md             # Roles de agentes
├── CHECKPOINTS.md         # Checkpoints de progreso
├── feature_list.json     # Inventario de features
├── progress/              # Estado de desarrollo
├── docs/                  # Documentación técnica
├── knexfile.js            # Configuración de Knex por entorno
├── migrations/             # Migraciones de esquema (Knex)
├── seeds/                  # Datos semilla (Knex)
├── src/                     # Código fuente
│   ├── config/             # Configuración (DB, logger)
│   ├── models/              # Acceso a datos (Knex Query Builder)
│   ├── schemas/              # Esquemas de validación (Joi)
│   ├── routes/                # Routers de Express
│   ├── controllers/            # Controladores HTTP
│   ├── services/                # Lógica de negocio
│   ├── middlewares/               # Middlewares (errores, validación, logging)
│   └── utils/                      # Utilidades (errores custom, helpers)
├── tests/                # Tests
│   ├── unit/              # Tests unitarios
│   ├── integration/        # Tests de integración
│   └── functional/          # Tests E2E
├── init.sh               # Script de verificación
├── template-init.sh      # Parametrización del template
└── package.json          # Dependencias Node.js
```

## 🎯 Features disponibles

Ver [feature_list.json](feature_list.json) para el inventario completo:

1. **express_app_base** - Base de aplicación Express
2. **database_setup** - Knex + PostgreSQL + migraciones
3. **crud_endpoints** - Endpoints REST completos
4. **error_handling** - Manejo de errores
5. **validation** - Validación con Joi
6. **logging** - Logging estructurado con Winston

## 🧪 Testing

```bash
npm test
npm run test:coverage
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

- **Node.js 18+**
- **Express 4** - Web framework
- **Knex.js** - SQL Query Builder
- **PostgreSQL** - Base de datos
- **Joi** - Validación de datos
- **Winston** - Logging estructurado
- **Jest + Supertest** - Testing

## 📄 Licencia

MIT
