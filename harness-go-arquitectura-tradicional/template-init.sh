#!/usr/bin/env bash
# template-init.sh — Parametriza el template para crear un nuevo proyecto

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Inicialización de Template Go${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# ──────────────────────────────────────────────────
# 1. Solicitar parámetros
# ──────────────────────────────────────────────────

read -p "📦 Nombre del proyecto (ej: notes-api): " PROJECT_NAME
if [ -z "$PROJECT_NAME" ]; then
  echo "❌ El nombre del proyecto no puede estar vacío"
  exit 1
fi

read -p "📂 Nombre del módulo Go (ej: github.com/user/notes-api): " MODULE_NAME
if [ -z "$MODULE_NAME" ]; then
  echo "❌ El nombre del módulo no puede estar vacío"
  exit 1
fi

echo ""
echo -e "${GREEN}✓${NC} Nombre del proyecto: $PROJECT_NAME"
echo -e "${GREEN}✓${NC} Módulo Go: $MODULE_NAME"
echo ""

# ──────────────────────────────────────────────────
# 2. Reemplazar placeholders en archivos
# ──────────────────────────────────────────────────

echo "🔧 Reemplazando placeholders..."

FILES_TO_UPDATE=(
  "README.md"
  "feature_list.json"
  "go.mod"
  "docs/architecture.md"
  "docs/conventions.md"
)

for file in "${FILES_TO_UPDATE[@]}"; do
  if [ -f "$file" ]; then
    sed -i '' "s|{{PROJECT_NAME}}|$PROJECT_NAME|g" "$file"
    sed -i '' "s|{{MODULE_NAME}}|$MODULE_NAME|g" "$file"
    echo "  ✓ $file"
  fi
done

# ──────────────────────────────────────────────────
# 3. Limpiar archivos de template
# ──────────────────────────────────────────────────

echo ""
echo "🧹 Limpiando archivos de template..."

rm -f template-init.sh template-reset.sh TEMPLATE.md

echo "  ✓ Scripts de template eliminados"

# ──────────────────────────────────────────────────
# 4. Actualizar progress/current.md
# ──────────────────────────────────────────────────

cat > progress/current.md <<EOF
# Sesión actual — $PROJECT_NAME

**Última actualización:** $(date '+%Y-%m-%d %H:%M')

## Feature en curso

- Feature ID: ninguna
- Estado: idle

## Plan

Proyecto recién inicializado desde template harness-go-arquitectura-tradicional.

## Próximos pasos

1. Descargar dependencias: \`go mod download\`
2. Ejecutar verificación: \`./init.sh\`
3. Comenzar con feature #1 (ver feature_list.json)

## Bloqueos

(ninguno)
EOF

echo "  ✓ progress/current.md actualizado"

# ──────────────────────────────────────────────────
# 5. Listo
# ──────────────────────────────────────────────────

echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✅ Template inicializado correctamente${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "📋 Próximos pasos:"
echo ""
echo "  1. go mod download"
echo "  2. ./init.sh"
echo "  3. go run main.go"
echo ""
echo "🎯 Listo para comenzar a desarrollar!"
echo ""
