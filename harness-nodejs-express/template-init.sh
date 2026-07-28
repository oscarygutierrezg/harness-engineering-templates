#!/usr/bin/env bash
# template-init.sh — Parametriza el template para crear un nuevo proyecto

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Inicialización de Template Node.js/Express${NC}"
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

read -p "📂 Nombre del paquete npm (ej: notes-api): " PACKAGE_NAME
if [ -z "$PACKAGE_NAME" ]; then
  echo "❌ El nombre del paquete no puede estar vacío"
  exit 1
fi

echo ""
echo -e "${GREEN}✓${NC} Nombre del proyecto: $PROJECT_NAME"
echo -e "${GREEN}✓${NC} Paquete npm: $PACKAGE_NAME"
echo ""

# ──────────────────────────────────────────────────
# 2. Reemplazar placeholders en archivos
# ──────────────────────────────────────────────────

echo "🔧 Reemplazando placeholders..."

# Archivos a parametrizar
FILES_TO_UPDATE=(
  "README.md"
  "feature_list.json"
  "package.json"
  "knexfile.js"
  ".env.example"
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
# 3. Crear .env a partir de .env.example
# ──────────────────────────────────────────────────

if [ -f ".env.example" ] && [ ! -f ".env" ]; then
  cp .env.example .env
  echo "  ✓ .env creado a partir de .env.example"
fi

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

Proyecto recién inicializado desde template harness-nodejs-express.

## Próximos pasos

1. Instalar dependencias: \`npm install\`
2. Levantar PostgreSQL (local o \`docker compose up -d db\`)
3. Ejecutar migraciones: \`npm run migrate\`
4. Ejecutar verificación: \`./init.sh\`
5. Comenzar con feature #1 (ver feature_list.json)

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
echo "  1. npm install"
echo "  2. Configurar PostgreSQL (ver .env)"
echo "  3. npm run migrate"
echo "  4. ./init.sh"
echo ""
echo "🎯 Listo para comenzar a desarrollar!"
echo ""
