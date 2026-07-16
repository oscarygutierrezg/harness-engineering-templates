# Uso como Template — Rust

Este repositorio es un **template parametrizable** para crear proyectos Rust con Axum framework y sistema agéntico integrado.

## 🎯 Propósito

Servir como punto de partida para nuevos proyectos Rust REST API async, proporcionando:

1. **Estructura de carpetas** estandarizada (src/, tests/)
2. **Sistema agéntico** completo (.claude/, AGENTS.md, feature_list.json)
3. **Documentación base** (architecture.md, conventions.md, verification.md)
4. **Scripts de verificación** (init.sh)
5. **Configuración de testing** (Rust testing framework)

## 🚀 Crear nuevo proyecto desde template

### Opción 1: Usando GitHub (recomendado)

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
git clone https://github.com/tu-org/harness-rust-arquitectura-tradicional.git mi-proyecto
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
   - Nombre del paquete Rust (ej: `notes_api`)

2. **Reemplaza placeholders:**
   - `{{PROJECT_NAME}}` → nombre del proyecto
   - `{{PACKAGE_NAME}}` → nombre del paquete

3. **Actualiza archivos:**
   - README.md, feature_list.json, Cargo.toml
   - docs/architecture.md, docs/conventions.md
   - progress/current.md

4. **Limpia template:**
   - Elimina `template-init.sh`, `template-reset.sh`, `TEMPLATE.md`

## 🔄 Restaurar template original

```bash
./template-reset.sh
```

## 📦 Placeholders disponibles

| Placeholder | Descripción | Ejemplo |
|------------|-------------|---------|
| `{{PROJECT_NAME}}` | Nombre del proyecto | `notes-api` |
| `{{PACKAGE_NAME}}` | Nombre del paquete | `notes_api` |

## 🏗️ Después de parametrizar

```bash
# 1. Build inicial
cargo build

# 2. Verificar instalación
./init.sh

# 3. Comenzar desarrollo
# Consulta feature_list.json para ver las features disponibles
```

## 📚 Archivos del template

### Archivos agénticos (se conservan)
- `.claude/` - Configuración de agentes
- `AGENTS.md`, `CLAUDE.md`, `CHECKPOINTS.md`
- `feature_list.json`

### Archivos de documentación (se conservan)
- `README.md` (parametrizado)
- `docs/` (parametrizado)
- `progress/`

### Scripts (se conservan)
- `init.sh`
- `Cargo.toml` (parametrizado)

### Archivos de template (se eliminan)
- `template-init.sh` ❌
- `template-reset.sh` ❌
- `TEMPLATE.md` ❌

## 📌 Notas importantes

- ✅ Las carpetas dentro de `src/` y `tests/` están vacías (solo `.gitkeep`)
- ✅ Estructura organizada: handlers, models, services, repository, middleware, utils
- ✅ El código se genera implementando features de `feature_list.json`
- ✅ Sistema agéntico guía el desarrollo incremental
- ✅ Async/await en toda la stack con Tokio

---

**💡 Tip:** Mantén una copia del template original para crear múltiples proyectos.
