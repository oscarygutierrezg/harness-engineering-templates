# Scripts del Monorepo

Scripts útiles para gestionar todos los templates del monorepo.

## 📜 Scripts Disponibles

### `verify-all.sh`

**Propósito:** Ejecuta el script `init.sh` en cada template para verificar que el entorno y estructura son correctos.

**Uso:**
```bash
./scripts/verify-all.sh
```

**Salida:**
- ✅ Templates que pasan verificación
- ❌ Templates con errores
- Logs detallados en `/tmp/init-{template}.log`
- Resumen final con porcentaje de éxito

**Cuándo usar:**
- Después de clonar el repositorio
- Antes de hacer un commit importante
- Para validar cambios globales
- En CI/CD pipeline

---

### `list-templates.sh`

**Propósito:** Lista todos los templates con metadata útil.

**Uso:**
```bash
./scripts/list-templates.sh
```

**Información mostrada:**
- Nombre del template con emoji
- Lenguaje/Framework
- Número de archivos
- Número de features
- Soporte Docker (✅/❌)
- Scripts disponibles (i=init, p=parametrizar, r=reset)
- Resumen por lenguaje

**Cuándo usar:**
- Para ver un overview rápido del monorepo
- Para documentación o reports
- Para detectar templates incompletos

---

### `check-structure.sh`

**Propósito:** Valida que cada template tenga todos los archivos y directorios obligatorios.

**Uso:**
```bash
./scripts/check-structure.sh
```

**Verifica:**
- ✅ Archivos obligatorios (README.md, TEMPLATE.md, etc.)
- ✅ Directorios obligatorios (docs/, progress/, src/, tests/)
- ✅ Sistema agéntico completo (.claude/, AGENTS.md, etc.)
- ✅ Documentación completa
- ✅ Scripts ejecutables
- ✅ Mínimo 6 features en feature_list.json

**Cuándo usar:**
- Al crear un nuevo template
- Antes de publicar una release
- Para validar PRs
- En CI/CD pipeline

---

## 🔧 Uso en CI/CD

### GitHub Actions Example

```yaml
name: Validate Monorepo

on: [push, pull_request]

jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Make scripts executable
        run: chmod +x scripts/*.sh
      
      - name: Check structure
        run: ./scripts/check-structure.sh
      
      - name: Verify all templates
        run: ./scripts/verify-all.sh
      
      - name: List templates
        run: ./scripts/list-templates.sh
```

---

## 📝 Agregar Nuevos Scripts

Al crear un nuevo script:

1. **Ubicación:** `scripts/{nombre}.sh`
2. **Shebang:** `#!/usr/bin/env bash`
3. **Error handling:** `set -euo pipefail` o `set -u`
4. **Colores:** Usar GREEN, RED, YELLOW, BLUE, NC
5. **Permisos:** `chmod +x scripts/{nombre}.sh`
6. **Documentación:** Agregar sección en este README

---

## 🎨 Convenciones

### Colores

```bash
GREEN='\033[0;32m'   # Éxito, OK
RED='\033[0;31m'     # Error, Fallo
YELLOW='\033[1;33m'  # Warning, Info
BLUE='\033[0;34m'    # Headers, Títulos
NC='\033[0m'         # No Color (reset)
```

### Emojis

- ✅ Éxito
- ❌ Error
- ⚠️ Warning
- 📦 Template/Package
- 🔍 Verificación
- 📊 Estadísticas
- 🎉 Completado exitosamente
- ☕ Java
- 🔷 Kotlin/Go
- 🐍 Python
- 🦀 Rust

### Mensajes

- **Títulos:** Con líneas divisorias (──── o ╔══╗)
- **Progreso:** Indicar template actual
- **Resumen:** Al final con estadísticas
- **Exit codes:** 0 = éxito, 1+ = error

---

## 💡 Tips

- Ejecuta `verify-all.sh` antes de commits importantes
- Usa `check-structure.sh` al crear nuevos templates
- `list-templates.sh` es útil para documentación
- Los logs detallados se guardan en `/tmp/` para debugging

---

**Ver también:** [MONOREPO.md](../MONOREPO.md) para más información sobre la estructura del monorepo.
