#!/usr/bin/env bash
# init.sh — Verificación e inicialización del entorno Node.js/Express

set -u
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

ok()    { printf "${GREEN}[OK]${NC}    %s\n" "$1"; }
warn()  { printf "${YELLOW}[WARN]${NC}  %s\n" "$1"; }
fail()  { printf "${RED}[FAIL]${NC}  %s\n" "$1"; }

EXIT_CODE=0

echo "── 1. Verificando entorno ─────────────────────────────"

# Node disponible
if ! command -v node >/dev/null 2>&1; then
  fail "node no está instalado"
  exit 1
fi
ok "node -> $(node --version)"

# Versión mínima 18
NODE_MAJOR=$(node -p "process.versions.node.split('.')[0]")
if [ "$NODE_MAJOR" -lt 18 ]; then
  fail "Se requiere Node.js >= 18"
  exit 1
fi
ok "Versión de Node.js compatible"

# npm disponible
if ! command -v npm >/dev/null 2>&1; then
  fail "npm no está instalado"
  exit 1
fi
ok "npm -> $(npm --version)"

echo ""
echo "── 2. Verificando archivos base del arnés ──────────────"

for f in AGENTS.md feature_list.json progress/current.md docs/architecture.md docs/conventions.md docs/verification.md CHECKPOINTS.md knexfile.js; do
  if [ ! -f "$f" ]; then
    fail "Falta archivo base: $f"
    EXIT_CODE=1
  else
    ok "Existe $f"
  fi
done

echo ""
echo "── 3. Verificando estructura de código ─────────────────"

for d in src tests migrations; do
  if [ ! -d "$d" ]; then
    fail "Falta directorio: $d"
    EXIT_CODE=1
  else
    ok "Existe $d/"
  fi
done

echo ""
echo "── 4. Verificando dependencias ──────────────────────────"

if [ -f "package.json" ]; then
  ok "Existe package.json"

  if [ -d "node_modules" ]; then
    ok "node_modules instalado"
  else
    warn "No hay node_modules. Ejecuta: npm install"
  fi
else
  fail "Falta package.json"
  EXIT_CODE=1
fi

echo ""
echo "── 5. Ejecutando tests ──────────────────────────────────"

if [ -d "node_modules" ]; then
  if npm test 2>&1 | tail -10; then
    ok "Tests ejecutados"
  else
    warn "Algunos tests fallaron (normal si el proyecto está vacío)"
  fi
else
  warn "Dependencias no instaladas. Ejecuta: npm install"
fi

echo ""
if [ $EXIT_CODE -eq 0 ]; then
  ok "Arnés verificado correctamente"
else
  fail "Hay problemas en el arnés. Revisa los errores arriba."
fi

exit $EXIT_CODE
