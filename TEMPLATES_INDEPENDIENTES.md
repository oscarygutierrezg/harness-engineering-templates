# 🎯 Uso de Templates Individuales

Esta guía explica cómo usar cada template de forma independiente del monorepo.

## 📋 Opciones Disponibles

### Opción 1: Clonar Template Específico (Sparse Checkout)

Clona **solo el template que necesitas** sin descargar todo el monorepo:

```bash
# 1. Inicializar repositorio vacío
mkdir mi-proyecto
cd mi-proyecto
git init

# 2. Agregar el remoto
git remote add origin https://github.com/oscarygutierrezg/harness-engineering-templates.git

# 3. Habilitar sparse-checkout
git config core.sparseCheckout true

# 4. Especificar qué template clonar
echo "harness-java-spring-boot-arquitectura-tradicional/*" >> .git/info/sparse-checkout

# 5. Hacer pull
git pull origin main

# 6. Mover archivos al nivel raíz
mv harness-java-spring-boot-arquitectura-tradicional/* .
rm -rf harness-java-spring-boot-arquitectura-tradicional

# 7. Limpiar origen y reinicializar
rm -rf .git
git init

# 8. Parametrizar
./template-init.sh
```

### Opción 2: Clonar Todo y Copiar Template

Más simple pero descarga todo el monorepo:

```bash
# 1. Clonar monorepo completo
git clone https://github.com/oscarygutierrezg/harness-engineering-templates.git

# 2. Copiar template deseado
cp -r harness-engineering-templates/harness-java-spring-boot-arquitectura-tradicional/ mi-proyecto

# 3. Inicializar como nuevo repo
cd mi-proyecto
rm -rf .git
git init

# 4. Parametrizar
./template-init.sh

# 5. Opcional: eliminar monorepo clonado
cd ..
rm -rf harness-engineering-templates
```

### Opción 3: Usar GitHub Template Feature

Cada template puede publicarse como repositorio individual en GitHub con la opción "Template repository":

**Ventajas:**
- ✅ Botón "Use this template" en GitHub
- ✅ Clonación directa sin sparse checkout
- ✅ Historial limpio desde el inicio

**Desventajas:**
- ❌ Requiere mantener múltiples repos
- ❌ Cambios deben sincronizarse manualmente

### Opción 4: Download ZIP

La forma más rápida para empezar:

```bash
# 1. Descargar ZIP del template desde GitHub
# URL: https://github.com/oscarygutierrezg/harness-engineering-templates/archive/refs/heads/main.zip

# 2. Descomprimir y extraer solo el template
unzip main.zip
mv harness-engineering-templates-main/harness-java-spring-boot-arquitectura-tradicional/ mi-proyecto

# 3. Limpiar
rm -rf harness-engineering-templates-main main.zip

# 4. Inicializar Git
cd mi-proyecto
git init

# 5. Parametrizar
./template-init.sh
```

## 🚀 Templates Disponibles para Clonar

### Spring Boot

**Java Tradicional:**
```bash
echo "harness-java-spring-boot-arquitectura-tradicional/*" >> .git/info/sparse-checkout
```

**Java Hexagonal:**
```bash
echo "harness-java-spring-boot-arquitectura-hexagonal/*" >> .git/info/sparse-checkout
```

**Kotlin Tradicional:**
```bash
echo "harness-kotlin-spring-boot-arquitectura-tradicional/*" >> .git/info/sparse-checkout
```

**Kotlin Hexagonal:**
```bash
echo "harness-kotlin-spring-boot-arquitectura-hexagonal/*" >> .git/info/sparse-checkout
```

### Python

**Flask:**
```bash
echo "harness-python-flask/*" >> .git/info/sparse-checkout
```

**FastAPI:**
```bash
echo "harness-python-fastapi/*" >> .git/info/sparse-checkout
```

### Go

**Gin Framework:**
```bash
echo "harness-go-arquitectura-tradicional/*" >> .git/info/sparse-checkout
```

### Rust

**Axum Framework:**
```bash
echo "harness-rust-arquitectura-tradicional/*" >> .git/info/sparse-checkout
```

## 📦 Script de Clonación Rápida

Crea este script para facilitar la clonación:

```bash
#!/usr/bin/env bash
# clone-template.sh - Clona un template específico

REPO_URL="https://github.com/oscarygutierrezg/harness-engineering-templates.git"

echo "📦 Templates disponibles:"
echo ""
echo "  1) harness-java-spring-boot-arquitectura-tradicional"
echo "  2) harness-java-spring-boot-arquitectura-hexagonal"
echo "  3) harness-kotlin-spring-boot-arquitectura-tradicional"
echo "  4) harness-kotlin-spring-boot-arquitectura-hexagonal"
echo "  5) harness-python-flask"
echo "  6) harness-python-fastapi"
echo "  7) harness-go-arquitectura-tradicional"
echo "  8) harness-rust-arquitectura-tradicional"
echo ""
read -p "Selecciona template (1-8): " choice

case $choice in
  1) TEMPLATE="harness-java-spring-boot-arquitectura-tradicional" ;;
  2) TEMPLATE="harness-java-spring-boot-arquitectura-hexagonal" ;;
  3) TEMPLATE="harness-kotlin-spring-boot-arquitectura-tradicional" ;;
  4) TEMPLATE="harness-kotlin-spring-boot-arquitectura-hexagonal" ;;
  5) TEMPLATE="harness-python-flask" ;;
  6) TEMPLATE="harness-python-fastapi" ;;
  7) TEMPLATE="harness-go-arquitectura-tradicional" ;;
  8) TEMPLATE="harness-rust-arquitectura-tradicional" ;;
  *) echo "❌ Opción inválida"; exit 1 ;;
esac

read -p "📂 Nombre del proyecto: " PROJECT_NAME

if [ -z "$PROJECT_NAME" ]; then
  echo "❌ El nombre del proyecto no puede estar vacío"
  exit 1
fi

echo ""
echo "🔄 Clonando template $TEMPLATE..."
echo ""

# Clonar monorepo completo temporalmente
git clone --depth 1 --filter=blob:none --sparse "$REPO_URL" temp-clone
cd temp-clone
git sparse-checkout set "$TEMPLATE"

# Copiar a destino
cd ..
mv "temp-clone/$TEMPLATE" "$PROJECT_NAME"
rm -rf temp-clone

# Limpiar y reinicializar
cd "$PROJECT_NAME"
rm -rf .git
git init

echo ""
echo "✅ Template clonado exitosamente en: $PROJECT_NAME"
echo ""
echo "📋 Próximos pasos:"
echo ""
echo "  cd $PROJECT_NAME"
echo "  ./template-init.sh"
echo ""
```

**Uso:**
```bash
chmod +x clone-template.sh
./clone-template.sh
```

## 🔍 Verificar Template Independiente

Después de clonar un template:

```bash
# 1. Verificar estructura
ls -la

# 2. Revisar archivos obligatorios
ls AGENTS.md CLAUDE.md feature_list.json init.sh template-init.sh

# 3. Ejecutar verificación
./init.sh

# 4. Parametrizar
./template-init.sh

# 5. Primer commit
git add .
git commit -m "Initial commit from template"
```

## 📚 Independencia del Template

Cada template es **completamente independiente**:

✅ **No comparte código** con otros templates  
✅ **Tiene sus propias dependencias** (pom.xml, requirements.txt, go.mod, Cargo.toml)  
✅ **Sistema agéntico completo** (.claude/, AGENTS.md, etc.)  
✅ **Documentación standalone** (README, docs/)  
✅ **Scripts propios** (init.sh, template-init.sh)  
✅ **Build independiente** (Maven, pip, cargo, go)  

Puedes usar el template sin ninguna referencia al monorepo original.

## 🔗 Referencias

- [README principal](../README.md)
- [MONOREPO.md](../MONOREPO.md)
- [GitHub Sparse Checkout](https://git-scm.com/docs/git-sparse-checkout)

---

**💡 Tip:** Para proyectos empresariales, considera publicar cada template como repositorio separado usando la opción 3.
