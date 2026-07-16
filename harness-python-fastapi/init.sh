#!/usr/bin/env bash
# init.sh — Verificación e inicialización del entorno FastAPI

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

# Python disponible
if ! command -v python3 >/dev/null 2>&1; then
  fail "python3 no está instalado"
  exit 1
fi
ok "python3 -> $(python3 --version)"

# Versión mínima 3.9
PY_VERSION_OK=$(python3 -c 'import sys; print(int(sys.version_info >= (3, 9)))')
if [ "$PY_VERSION_OK" != "1" ]; then
  fail "Se requiere Python >= 3.9"
  exit 1
fi
ok "Versión de Python compatible"

echo ""
echo "── 2. Verificando archivos base del arnés ──────────────"

for f in AGENTS.md feature_list.json progress/current.md docs/architecture.md docs/conventions.md docs/verification.md CHECKPOINTS.md; do
  if [ ! -f "$f" ]; then
    fail "Falta archivo base: $f"
    EXIT_CODE=1
  else
    ok "Existe $f"
  fi
done

echo ""
echo "── 3. Verificando estructura de código ─────────────────"

for d in src tests; do
  if [ ! -d "$d" ]; then
    fail "Falta directorio: $d"
    EXIT_CODE=1
  else
    ok "Existe $d/"
  fi
done

echo ""
echo "── 4. Verificando dependencias ──────────────────────────"

if [ -f "requirements.txt" ]; then
  ok "Existe requirements.txt"
  
  # Verificar si hay virtualenv activo
  if [ -z "${VIRTUAL_ENV:-}" ]; then
    warn "No hay virtualenv activo. Recomendado: python3 -m venv venv && source venv/bin/activate"
  else
    ok "Virtualenv activo: $VIRTUAL_ENV"
  fi
else
  fail "Falta requirements.txt"
  EXIT_CODE=1
fi

echo ""
echo "── 5. Ejecutando tests ──────────────────────────────────"

if command -v pytest >/dev/null 2>&1; then
  if pytest tests/ -q 2>&1 | tail -3; then
    ok "Tests ejecutados"
  else
    warn "Algunos tests fallaron (normal si el proyecto está vacío)"
  fi
else
  warn "pytest no instalado. Ejecuta: pip install -r requirements.txt"
fi

echo ""
if [ $EXIT_CODE -eq 0 ]; then
  ok "Arnés verificado correctamente"
else
  fail "Hay problemas en el arnés. Revisa los errores arriba."
fi

exit $EXIT_CODE
