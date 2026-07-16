#!/usr/bin/env bash
# template-reset.sh — Restaura el template a su estado original

set -euo pipefail

echo "⚠️  ADVERTENCIA: Esto restaurará el template a su estado original."
echo "    Se perderán todos los cambios no commiteados."
echo ""
read -p "¿Continuar? [y/N] " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
  echo "❌ Operación cancelada"
  exit 1
fi

echo "🔄 Restaurando archivos desde git..."

git checkout HEAD -- \
  README.md \
  feature_list.json \
  Cargo.toml \
  docs/ \
  progress/current.md \
  src/ \
  tests/ \
  2>/dev/null || true

git checkout HEAD -- template-init.sh template-reset.sh TEMPLATE.md 2>/dev/null || true

echo "✅ Template restaurado a su estado original"
echo ""
echo "📋 Para volver a parametrizar, ejecuta: ./template-init.sh"
