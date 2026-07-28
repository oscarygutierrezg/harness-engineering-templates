# Uso como Template — Node.js/Express

Este repositorio es un **template parametrizable** para crear proyectos Node.js/Express con PostgreSQL y Knex.js, arquitectura tradicional y sistema agéntico integrado.

## 🎯 Propósito

Servir como punto de partida para nuevos proyectos Express, proporcionando:

1. **Estructura de carpetas** estandarizada (src/, tests/, docs/, migrations/)
2. **Sistema agéntico** completo (.claude/, AGENTS.md, feature_list.json)
3. **Documentación base** (architecture.md, conventions.md, verification.md)
4. **Scripts de verificación** (init.sh)
5. **Configuración de testing** (Jest, Supertest)

## 🚀 Crear nuevo proyecto desde template

### Opción 1: Usando GitHub (recomendado)

Si este repo está en GitHub como template:

```bash
# 1. Click en "Use this template" en GitHub
# 2. Crear nuevo repositorio
# 3. Clonar tu nuevo repo
git clone https://github.com/tu-usuario/mi-proyecto.git
cd mi-proyecto

# 4. Parametrizar el proyecto
./template-init.sh
```

### Opción 2: Clonación manual

```bash
# 1. Clonar este repo
git clone https://github.com/tu-org/harness-nodejs-express.git mi-proyecto
cd mi-proyecto

# 2. Eliminar historial de git original
rm -rf .git
git init

# 3. Parametrizar el proyecto
./template-init.sh
```

## 📝 Proceso de parametrización

El script `template-init.sh` realiza:

1. **Solicita información:**
   - Nombre del proyecto (ej: `notes-api`)
   - Nombre del paquete npm (ej: `notes-api`)

2. **Reemplaza placeholders:**
   - `{{PROJECT_NAME}}` → nombre del proyecto
   - `{{PACKAGE_NAME}}` → nombre del paquete npm / de la base de datos

3. **Actualiza archivos:**
   - README.md
   - feature_list.json
   - package.json
   - knexfile.js
   - .env.example
   - docs/architecture.md
   - docs/conventions.md
   - progress/current.md

4. **Crea `.env`** a partir de `.env.example`.

5. **Limpia template:**
   - Elimina `template-init.sh`, `template-reset.sh`, `TEMPLATE.md`

## 🔄 Restaurar template original

Si parametrizaste el template y quieres volver al estado original:

```bash
./template-reset.sh
```

**⚠️ ADVERTENCIA:** Esto revertirá todos los cambios no commiteados.

## 📦 Placeholders disponibles

| Placeholder | Descripción | Ejemplo |
|------------|-------------|---------|
| `{{PROJECT_NAME}}` | Nombre del proyecto | `notes-api` |
| `{{PACKAGE_NAME}}` | Nombre del paquete npm / base de datos | `notes-api` |

## 🏗️ Después de parametrizar

Una vez ejecutado `template-init.sh`:

```bash
# 1. Instalar dependencias
npm install

# 2. Levantar PostgreSQL (local o Docker)
docker run --name pg-dev -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:15-alpine

# 3. Ejecutar migraciones
npm run migrate

# 4. Verificar instalación
./init.sh

# 5. Comenzar desarrollo
# Consulta feature_list.json para ver las features disponibles
# Usa el sistema agéntico según AGENTS.md
```

## 📚 Archivos del template

### Archivos agénticos (se conservan)
- `.claude/` - Configuración de agentes
- `AGENTS.md` - Roles y responsabilidades
- `CLAUDE.md` - Instrucciones para Claude
- `CHECKPOINTS.md` - Sistema de checkpoints
- `feature_list.json` - Inventario de features

### Archivos de documentación (se conservan)
- `README.md` (parametrizado)
- `docs/architecture.md` (parametrizado)
- `docs/conventions.md`
- `docs/verification.md`
- `progress/current.md` (parametrizado)
- `progress/history.md`

### Scripts y configuración (se conservan)
- `init.sh` - Verificación del entorno
- `package.json` (parametrizado)
- `knexfile.js` (parametrizado)
- `.env.example` (parametrizado)

### Archivos de template (se eliminan tras parametrización)
- `template-init.sh` ❌
- `template-reset.sh` ❌
- `TEMPLATE.md` ❌

## 🎨 Personalización adicional

Después de parametrizar, puedes:

1. **Modificar features** en `feature_list.json`
2. **Ajustar dependencias** en `package.json`
3. **Actualizar arquitectura** en `docs/architecture.md`
4. **Definir convenciones** propias en `docs/conventions.md`

## 🤝 Contribuir al template

Si encuentras mejoras para el template base:

1. Fork del repositorio template original
2. Realiza cambios
3. Crea Pull Request
4. Asegúrate de mantener los placeholders `{{...}}`

## 📌 Notas importantes

- ✅ Las carpetas dentro de `src/` y `tests/` están **vacías** en el template
- ✅ Cada subcarpeta contiene `.gitkeep` para preservar la estructura
- ✅ Estructura organizada:
  - `src/`: config, models, schemas, routes, controllers, services, middlewares, utils
  - `tests/`: unit, integration, functional
  - `migrations/` y `seeds/` en la raíz (convención de Knex)
- ✅ El código se genera implementando las features de `feature_list.json`
- ✅ El sistema agéntico guía el desarrollo incremental

## 🆚 Diferencias con proyecto normal

| Aspecto | Template | Proyecto normal |
|---------|----------|----------------|
| Código en src/ | ❌ Vacío | ✅ Implementado |
| Placeholders | ✅ `{{...}}` | ❌ Valores reales |
| Scripts template | ✅ Incluidos | ❌ Eliminados |
| Estado git | 🔄 Limpio | ✅ Con historial |

---

**💡 Tip:** Mantén una copia del template original para crear múltiples proyectos.
