# Convenciones de código — Node.js/Express

## Estilo

- **ESLint**: Linter con reglas recomendadas (`eslint:recommended`)
- **Prettier**: Auto-formateador (line length 100, single quotes)
- **CommonJS** (`require`/`module.exports`) salvo que el proyecto decida usar ESM
- **async/await**: Obligatorio para código asíncrono, evitar callbacks y `.then` encadenados

## Nomenclatura

- **Archivos**: `camelCase.js` (ej: `itemService.js`)
- **Clases**: `PascalCase` (ej: `NotFoundError`)
- **Funciones/variables**: `camelCase`
- **Constantes**: `UPPER_SNAKE_CASE`
- **Routers**: sufijo `Router` (ej: `itemsRouter`)
- **Tablas SQL**: `snake_case` en plural (ej: `items`, `created_at`)

## Organización de imports

```javascript
// Node core
const path = require('path');

// Third-party
const express = require('express');
const Joi = require('joi');

// Local
const db = require('../config/database');
const { NotFoundError } = require('../utils/errors');
```

## Manejo de errores

- Nunca lanzar strings, siempre instancias de `Error` (o subclases custom)
- Definir excepciones custom en `src/utils/errors.js`
- Todo error asíncrono debe llegar al middleware `errorHandler` (usar `next(err)` o wrappers async)
- El middleware de errores es el **último** registrado en `app.js`

## Acceso a datos (Knex)

- No usar SQL crudo (`db.raw`) salvo casos justificados y documentados
- Toda tabla nueva requiere una migración en `migrations/` (`knex migrate:make <nombre>`)
- Los modelos exponen funciones (`findAll`, `findById`, `create`, `update`, `remove`), no clases
- Las transacciones (`db.transaction`) se usan cuando una operación toca más de una tabla

## Testing

- **Unit tests**: servicios, utils y middlewares sin tocar la base de datos (mocks)
- **Integration tests**: modelos contra una base de datos PostgreSQL real de test
- **Functional tests**: E2E con `supertest` contra la app exportada por `createApp()`
- Usar `beforeEach`/`afterEach` para limpiar tablas entre tests
- Cobertura mínima: 80%

## Configuración

- Variables de entorno en `.env` (nunca commitear, ver `.env.example`)
- Secrets en variables de entorno, NO en código ni en `knexfile.js`
- Configuraciones por entorno en `knexfile.js` (`development`, `test`, `production`)

## Commits

- Formato: `tipo: descripción breve`
- Tipos: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`
- Ejemplo: `feat: agregar endpoint de creación de items`
