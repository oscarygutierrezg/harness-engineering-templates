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
├── harness-nodejs-express/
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

## � Uso de Templates

### Cómo usar un template específico

```bash
# 1. Clonar el monorepo
git clone https://github.com/oscarygutierrezg/harness-engineering-templates.git

# 2. Copiar el template que necesitas
cp -r harness-engineering-templates/NOMBRE_DEL_TEMPLATE/ mi-proyecto

# 3. Inicializar como nuevo proyecto
cd mi-proyecto
rm -rf .git
git init

# 4. Parametrizar
./template-init.sh
```

Cada template es completamente independiente una vez copiado.

## 📋 Estructura de Templates

Cada template incluye:

- **Sistema agéntico:** `.claude/`, `AGENTS.md`, `CLAUDE.md`, `CHECKPOINTS.md`
- **Documentación:** `README.md`, `TEMPLATE.md`, `docs/`
- **Scripts:** `init.sh`, `template-init.sh`, `template-reset.sh`
- **Docker:** `Dockerfile`, `.dockerignore`, `DOCKER.md`
- **Features:** `feature_list.json`
- **Código:** `src/` (solo archivo principal + `.gitkeep` en subcarpetas)
- **Tests:** `tests/` (unit, integration, functional)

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

Eje🎯 Templates como Repositorios Independientes

Cada template puede publicarse como repositorio individual en GitHub:

1. Fork este monorepo
2. Eliminar todos los templates excepto uno
3. Mover archivos del template al root
4. Publicar como "Template repository" en GitHub
5. Los usuarios podrán usar "Use this template"