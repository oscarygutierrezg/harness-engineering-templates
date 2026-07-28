# Arquitectura Node.js/Express — Tradicional

Este proyecto sigue una **arquitectura por capas** (tradicional) con Express
y Knex.js como query builder sobre PostgreSQL.

## Estructura de carpetas

```
src/
├── app.js               # Application factory (crea y configura la app Express)
├── server.js            # Punto de entrada (arranca el servidor HTTP)
├── config/              # Configuración (Knex/DB, logger, variables de entorno)
├── models/              # Acceso a datos con Knex Query Builder (entidades)
├── schemas/             # Esquemas Joi (validación de requests)
├── routes/               # Routers de Express (definición de endpoints)
├── controllers/          # Controladores (request → service → response)
├── services/              # Lógica de negocio, orquestación
├── middlewares/           # Middlewares transversales (errores, validación, logging)
└── utils/                 # Utilidades comunes (helpers, errores custom)

migrations/               # Migraciones de esquema (Knex)
seeds/                     # Datos semilla (Knex)

tests/
├── unit/                # Tests unitarios (servicios, utils, middlewares)
├── integration/         # Tests de integración (models + PostgreSQL real)
└── functional/          # Tests funcionales (API E2E con supertest)
```

## Capas

1. **Routes**: Definición de endpoints HTTP, delega en controllers
2. **Controllers**: Reciben `req`/`res`, delegan la lógica en services y formatean la respuesta
3. **Schemas**: Validación de datos de entrada con Joi
4. **Services**: Lógica de negocio, orquestación entre modelos
5. **Models**: Acceso a datos vía Knex Query Builder (sin ORM, SQL tipado)
6. **Middlewares**: Validación, manejo de errores, logging de requests
7. **Utils**: Helpers y clases de error transversales

## Flujo de request

```
HTTP Request → Router → Middleware (validate) → Controller → Service → Model (Knex) → PostgreSQL
                                                                              ↓
HTTP Response ← Controller (formatea JSON) ← ─────────────────────────────────┘
```

## Principios

- **Factory pattern** para crear la app (`createApp()`), permite testear sin levantar el puerto
- **Query builder, no ORM**: Knex da control explícito del SQL sin sacrificar portabilidad
- **Separation of concerns** (ruta ≠ lógica de negocio ≠ acceso a datos)
- **Configuración por entorno** (development, test, production) vía `knexfile.js` y variables de entorno
- **Migraciones versionadas**: todo cambio de esquema pasa por `migrations/`, nunca se edita el esquema a mano
