#!/usr/bin/env bash
# template-init.sh — Parametriza el template para crear un nuevo proyecto

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Inicialización de Template FastAPI${NC}"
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

read -p "📂 Nombre del paquete Python (ej: notes_api): " PACKAGE_NAME
if [ -z "$PACKAGE_NAME" ]; then
  echo "❌ El nombre del paquete no puede estar vacío"
  exit 1
fi

echo ""
echo -e "${GREEN}✓${NC} Nombre del proyecto: $PROJECT_NAME"
echo -e "${GREEN}✓${NC} Paquete Python: $PACKAGE_NAME"
echo ""

# ──────────────────────────────────────────────────
# 2. Reemplazar placeholders en archivos
# ──────────────────────────────────────────────────

echo "🔧 Reemplazando placeholders..."

# Archivos a parametrizar
FILES_TO_UPDATE=(
  "README.md"
  "feature_list.json"
  "requirements.txt"
  "docs/architecture.md"
  "docs/conventions.md"
)

for file in "${FILES_TO_UPDATE[@]}"; do
  if [ -f "$file" ]; then
    # macOS compatible sed (usar "" después de -i)
    sed -i '' "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" "$file"
    sed -i '' "s/{{PACKAGE_NAME}}/$PACKAGE_NAME/g" "$file"
    echo "  ✓ $file"
  fi
done

# ──────────────────────────────────────────────────
# 3. Renombrar carpetas si es necesario
# ──────────────────────────────────────────────────

# Aquí podrías renombrar src/ a src/package_name/ si quieres
# Por ahora dejamos src/ como está

# ──────────────────────────────────────────────────
# 4. Limpiar archivos de template
# ──────────────────────────────────────────────────

echo ""
echo "🧹 Limpiando archivos de template..."

# Remover scripts de template
rm -f template-init.sh template-reset.sh TEMPLATE.md

echo "  ✓ Scripts de template eliminados"

# ──────────────────────────────────────────────────
# 5. Actualizar progress/current.md
# ──────────────────────────────────────────────────

cat > progress/current.md <<EOF
# Sesión actual — $PROJECT_NAME

**Última actualización:** $(date '+%Y-%m-%d %H:%M')

## Feature en curso

- Feature ID: ninguna
- Estado: idle

## Plan

Proyecto recién inicializado desde template harness-python-fastapi.

## Próximos pasos

1. Crear virtualenv: \`python3 -m venv venv && source venv/bin/activate\`
2. Instalar dependencias: \`pip install -r requirements.txt\`
3. Ejecutar verificación: \`./init.sh\`
4. Comenzar con feature #1 (ver feature_list.json)

## Bloqueos

(ninguno)
EOF

echo "  ✓ progress/current.md actualizado"

# ──────────────────────────────────────────────────
# 6. Listo
# ──────────────────────────────────────────────────

echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✅ Template inicializado correctamente${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "📋 Próximos pasos:"
echo ""
echo "  1. python3 -m venv venv"
echo "  2. source venv/bin/activate"
echo "  3. pip install -r requirements.txt"
echo "  4. ./init.sh"
echo ""
echo "🎯 Listo para comenzar a desarrollar!"
echo ""
