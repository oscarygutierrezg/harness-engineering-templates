# 🏗️ Monorepo de Templates

Este repositorio es un **monorepo** que contiene múltiples templates independientes para diferentes lenguajes y arquitecturas.

## 📂 Estructura

```
harness-engineering-templates/
├── .github/                                  # Configuración GitHub
├── scripts/                                  # Scripts del monorepo
│   ├── verify-all.sh                        # Verificar todos los templates
│   ├── list-templates.sh                    # Listar templates
│   └── check-structure.sh                   # Validar estructura
├── harness-java-spring-boot-arquitectura-tradicional/
├── harness-kotlin-spring-boot-arquitectura-tradicional/
├── harness-java-spring-boot-arquitectura-hexagonal/
├── harness-kotlin-spring-boot-arquitectura-hexagonal/
├── harness-python-flask/
├── harness-python-fastapi/
├── harness-go-arquitectura-tradicional/
├── harness-rust-arquitectura-tradicional/
├── README.md                                 # Documentación principal
├── MONOREPO.md                              # Este archivo
├── CONTRIBUTING.md                          # Guía de contribución
├── LICENSE                                  # Licencia MIT
└── .gitignore                               # Exclusiones Git
```

## 🎯 Filosofía del Monorepo

### Ventajas

✅ **Un solo repositorio** para todos los templates  
✅ **Versionado conjunto** - cambios coordinados  
✅ **Fácil comparación** entre templates  
✅ **Scripts compartidos** para validación  
✅ **CI/CD centralizado**  
✅ **Documentación unificada**  

### Independencia

Cada template es **completamente independiente**:

- ✅ Puede ser copiado/clonado individualmente
- ✅ Tiene sus propias dependencias
- ✅ Build independiente
- ✅ No comparte código entre templates
- ✅ Puede usarse standalone

## 🚀 Uso del Monorepo

### Opción 1: Clonar todo el monorepo

```bash
git clone https://github.com/tu-org/harness-engineering-templates.git
cd harness-engineering-templates
```

**Ventajas:**
- Acceso a todos los templates
- Comparar diferentes enfoques
- Experimentar con múltiples stacks

### Opción 2: Usar un template específico

```bash
# Clonar el monorepo
git clone https://github.com/tu-org/harness-engineering-templates.git

# Copiar solo el template deseado
cp -r harness-engineering-templates/harness-java-spring-boot-arquitectura-tradicional/ mi-proyecto
cd mi-proyecto

# Limpiar y parametrizar
rm -rf .git
git init
./template-init.sh
```

### Opción 3: GitHub Template Repository

Cada template puede publicarse como repository individual usando GitHub's "Use this template".

## 🛠️ Scripts del Monorepo

### `scripts/verify-all.sh`

Ejecuta `init.sh` en todos los templates:

```bash
./scripts/verify-all.sh
```

Salida:
- ✅ Templates que pasan verificación
- ❌ Templates con problemas
- Resumen final

### `scripts/list-templates.sh`

Lista todos los templates con metadata:

```bash
./scripts/list-templates.sh
```

### `scripts/check-structure.sh`

Valida que cada template tiene la estructura correcta:

```bash
./scripts/check-structure.sh
```

Verifica:
- ✅ Archivos obligatorios presentes
- ✅ Sistema agéntico completo
- ✅ Scripts ejecutables
- ✅ Estructura de carpetas correcta

## 📋 Convenciones del Monorepo

### Nombres de templates

Patrón: `harness-{lenguaje}-{framework}-arquitectura-{tipo}`

Ejemplos:
- `harness-java-spring-boot-arquitectura-tradicional`
- `harness-python-flask`
- `harness-go-arquitectura-tradicional`

### Archivos comunes

Cada template **DEBE** tener:

1. **Sistema agéntico:**
   - `.claude/agents/` (leader.md, implementer.md, reviewer.md)
   - `.claude/settings.json`
   - `AGENTS.md`, `CLAUDE.md`, `CHECKPOINTS.md`

2. **Documentación:**
   - `README.md` (con placeholders)
   - `TEMPLATE.md` (guía de uso)
   - `docs/` (architecture.md, conventions.md, verification.md)

3. **Scripts:**
   - `init.sh` (verificación)
   - `template-init.sh` (parametrización)
   - `template-reset.sh` (reset)

4. **Docker:**
   - `Dockerfile` (multi-stage)
   - `.dockerignore`
   - `DOCKER.md`

5. **Progress tracking:**
   - `progress/current.md`
   - `progress/history.md`

6. **Features:**
   - `feature_list.json` (mínimo 6 features)

### Estructura de código

Cada template tiene:

```
src/
├── {subcarpetas organizadas}
└── {solo archivo principal}

tests/
├── unit/
├── integration/
└── functional/
```

**Importante:** Solo `.gitkeep` y archivo de entrada (Application.java, main.py, main.go, main.rs)

## 🔄 Actualización de Templates

### Cambios globales

Para aplicar un cambio a todos los templates:

```bash
# Ejemplo: Actualizar LICENSE en todos
for dir in harness-*/; do
  cp LICENSE "$dir/"
done
```

### Cambios específicos

Modificar solo los templates relevantes:

```bash
# Solo Spring Boot
for dir in harness-*-spring-boot-*/; do
  # aplicar cambio
done

# Solo Python
for dir in harness-python-*/; do
  # aplicar cambio
done
```

## 📊 Métricas del Monorepo

```bash
# Total de templates
ls -d harness-*/ | wc -l

# Total de archivos
find harness-*/ -type f ! -path "*/.git/*" ! -path "*/target/*" | wc -l

# Templates por lenguaje
ls -d harness-java-* | wc -l    # Java
ls -d harness-kotlin-* | wc -l  # Kotlin
ls -d harness-python-* | wc -l  # Python
# etc.
```

## 🧪 Testing en CI/CD

Ejemplo de GitHub Actions workflow:

```yaml
name: Verify All Templates

on: [push, pull_request]

jobs:
  verify:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        template:
          - harness-java-spring-boot-arquitectura-tradicional
          - harness-kotlin-spring-boot-arquitectura-tradicional
          - harness-python-flask
          - harness-python-fastapi
          - harness-go-arquitectura-tradicional
          - harness-rust-arquitectura-tradicional
          # etc.
    
    steps:
      - uses: actions/checkout@v3
      
      - name: Verify ${{ matrix.template }}
        run: |
          cd ${{ matrix.template }}
          ./init.sh
```

## 🏷️ Versionado

El monorepo usa versionado semántico:

- **MAJOR**: Cambios incompatibles en estructura de templates
- **MINOR**: Nuevos templates o features
- **PATCH**: Fixes y mejoras

Tags: `v1.0.0`, `v1.1.0`, etc.

## 📦 Publicación

### GitHub Releases

Crear releases con:
- Changelog de cambios en cada template
- Archivos ZIP de templates individuales
- Documentación actualizada

### Template Repositories

Cada template puede ser un repo separado:
- Fork del monorepo
- Filtrar solo el template deseado
- Publicar como template repository

## 🤝 Contribuir

Ver [CONTRIBUTING.md](CONTRIBUTING.md) para:
- Agregar nuevos templates
- Mejorar templates existentes
- Reportar bugs
- Proponer mejoras

## 📚 Recursos

- [README principal](README.md) - Documentación completa
- [CONTRIBUTING.md](CONTRIBUTING.md) - Guía de contribución
- [LICENSE](LICENSE) - Licencia MIT

---

**💡 Tip:** Usa `scripts/verify-all.sh` regularmente para asegurar que todos los templates están en buen estado.
