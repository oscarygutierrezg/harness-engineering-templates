#!/usr/bin/env bash
# init.sh — Verificación e inicialización del entorno Go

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

# Go disponible
if ! command -v go >/dev/null 2>&1; then
  fail "go no está instalado"
  exit 1
fi
ok "go -> $(go version)"

# Versión mínima 1.21
GO_VERSION=$(go version | awk '{print $3}' | sed 's/go//')
GO_VERSION_OK=$(echo "$GO_VERSION" | awk -F. '{if ($1 > 1 || ($1 == 1 && $2 >= 21)) print 1; else print 0}')
if [ "$GO_VERSION_OK" != "1" ]; then
  fail "Se requiere Go >= 1.21"
  exit 1
fi
ok "Versión de Go compatible"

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

if [ -f "go.mod" ]; then
  ok "Existe go.mod"
  
  # Verificar si las dependencias están descargadas
  if go mod verify >/dev/null 2>&1; then
    ok "Dependencias verificadas"
  else
    warn "Ejecuta: go mod download"
  fi
else
  fail "Falta go.mod"
  EXIT_CODE=1
fi

echo ""
echo "── 5. Compilando ────────────────────────────────────────"

if go build -o /dev/null . 2>/dev/null; then
  ok "Build exitoso"
else
  warn "Build falló (normal si el proyecto está vacío)"
fi

echo ""
echo "── 6. Ejecutando tests ──────────────────────────────────"

if go test ./... -v >/dev/null 2>&1; then
  ok "Tests ejecutados"
else
  warn "Tests fallaron (normal si el proyecto está vacío)"
fi

echo ""
if [ $EXIT_CODE -eq 0 ]; then
  ok "Arnés verificado correctamente"
else
  fail "Hay problemas en el arnés. Revisa los errores arriba."
fi

exit $EXIT_CODE
