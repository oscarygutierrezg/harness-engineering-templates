#!/usr/bin/env bash
# clone-template.sh - Clona un template específico del monorepo

set -euo pipefail

REPO_URL="https://github.com/oscarygutierrezg/harness-engineering-templates.git"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  📦 Clonar Template Individual - Harness Engineering      ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Mostrar templates disponibles
echo -e "${YELLOW}Templates disponibles:${NC}"
echo ""
echo "  ${GREEN}Spring Boot:${NC}"
echo "    1) ☕ harness-java-spring-boot-arquitectura-tradicional"
echo "    2) ☕ harness-java-spring-boot-arquitectura-hexagonal"
echo "    3) 🔷 harness-kotlin-spring-boot-arquitectura-tradicional"
echo "    4) 🔷 harness-kotlin-spring-boot-arquitectura-hexagonal"
echo ""
echo "  ${GREEN}Python:${NC}"
echo "    5) 🐍 harness-python-flask"
echo "    6) 🐍 harness-python-fastapi"
echo ""
echo "  ${GREEN}Go & Rust:${NC}"
echo "    7) 🔷 harness-go-arquitectura-tradicional"
echo "    8) 🦀 harness-rust-arquitectura-tradicional"
echo ""

read -p "Selecciona template (1-8): " choice

# Mapear opción a nombre de template
case $choice in
  1) TEMPLATE="harness-java-spring-boot-arquitectura-tradicional" ;;
  2) TEMPLATE="harness-java-spring-boot-arquitectura-hexagonal" ;;
  3) TEMPLATE="harness-kotlin-spring-boot-arquitectura-tradicional" ;;
  4) TEMPLATE="harness-kotlin-spring-boot-arquitectura-hexagonal" ;;
  5) TEMPLATE="harness-python-flask" ;;
  6) TEMPLATE="harness-python-fastapi" ;;
  7) TEMPLATE="harness-go-arquitectura-tradicional" ;;
  8) TEMPLATE="harness-rust-arquitectura-tradicional" ;;
  *) 
    echo -e "${RED}❌ Opción inválida${NC}"
    exit 1
    ;;
esac

echo ""
read -p "📂 Nombre para tu proyecto: " PROJECT_NAME

if [ -z "$PROJECT_NAME" ]; then
  echo -e "${RED}❌ El nombre del proyecto no puede estar vacío${NC}"
  exit 1
fi

# Verificar si el directorio ya existe
if [ -d "$PROJECT_NAME" ]; then
  echo -e "${YELLOW}⚠️  El directorio '$PROJECT_NAME' ya existe${NC}"
  read -p "¿Sobrescribir? [y/N]: " -n 1 -r
  echo ""
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Operación cancelada${NC}"
    exit 1
  fi
  rm -rf "$PROJECT_NAME"
fi

echo ""
echo -e "${BLUE}🔄 Clonando template: ${GREEN}$TEMPLATE${NC}"
echo ""

# Verificar si git está instalado
if ! command -v git >/dev/null 2>&1; then
  echo -e "${RED}❌ Git no está instalado${NC}"
  exit 1
fi

# Clonar con sparse checkout (solo el template necesario)
echo -e "${YELLOW}⏳ Descargando...${NC}"

git clone \
  --depth 1 \
  --filter=blob:none \
  --sparse \
  "$REPO_URL" \
  temp-harness-clone \
  2>/dev/null || {
    echo -e "${RED}❌ Error al clonar el repositorio${NC}"
    exit 1
  }

cd temp-harness-clone
git sparse-checkout set "$TEMPLATE" 2>/dev/null || {
  echo -e "${RED}❌ Error al seleccionar template${NC}"
  cd ..
  rm -rf temp-harness-clone
  exit 1
}

# Mover template al destino
cd ..
mv "temp-harness-clone/$TEMPLATE" "$PROJECT_NAME"
rm -rf temp-harness-clone

# Limpiar y reinicializar Git
cd "$PROJECT_NAME"
rm -rf .git
git init >/dev/null 2>&1

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅ Template clonado exitosamente                          ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}📂 Proyecto:${NC} $PROJECT_NAME"
echo -e "${BLUE}📦 Template:${NC} $TEMPLATE"
echo ""
echo -e "${YELLOW}📋 Próximos pasos:${NC}"
echo ""
echo "  1. cd $PROJECT_NAME"
echo "  2. ./template-init.sh          # Parametrizar el proyecto"
echo "  3. ./init.sh                   # Verificar entorno"
echo ""

# Mostrar comandos específicos por tipo de template
if [[ "$TEMPLATE" == *"java"* ]] || [[ "$TEMPLATE" == *"kotlin"* ]]; then
  echo "  4. mvn clean install           # Build"
  echo "  5. mvn spring-boot:run         # Ejecutar"
elif [[ "$TEMPLATE" == *"python"* ]]; then
  echo "  4. python -m venv venv         # Crear entorno virtual"
  echo "  5. source venv/bin/activate    # Activar entorno"
  echo "  6. pip install -r requirements.txt"
  echo "  7. python src/main.py          # Ejecutar"
elif [[ "$TEMPLATE" == *"go"* ]]; then
  echo "  4. go mod download             # Descargar dependencias"
  echo "  5. go run .                    # Ejecutar"
elif [[ "$TEMPLATE" == *"rust"* ]]; then
  echo "  4. cargo build                 # Build"
  echo "  5. cargo run                   # Ejecutar"
fi

echo ""
echo -e "${GREEN}🎉 ¡Listo para desarrollar!${NC}"
echo ""
