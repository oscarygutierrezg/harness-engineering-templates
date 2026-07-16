#!/usr/bin/env bash
# init.sh — Verificación e inicialización del entorno Rust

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

# Rust disponible
if ! command -v rustc >/dev/null 2>&1; then
  fail "rustc no está instalado"
  exit 1
fi
ok "rustc -> $(rustc --version)"

# Cargo disponible
if ! command -v cargo >/dev/null 2>&1; then
  fail "cargo no está instalado"
  exit 1
fi
ok "cargo -> $(cargo --version)"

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

if [ -f "Cargo.toml" ]; then
  ok "Existe Cargo.toml"
  
  # Verificar si las dependencias están descargadas
  if [ -f "Cargo.lock" ]; then
    ok "Cargo.lock presente"
  else
    warn "Ejecuta: cargo build para descargar dependencias"
  fi
else
  fail "Falta Cargo.toml"
  EXIT_CODE=1
fi

echo ""
echo "── 5. Compilando ────────────────────────────────────────"

if cargo check --quiet 2>/dev/null; then
  ok "Check exitoso"
else
  warn "Check falló (normal si el proyecto está vacío)"
fi

echo ""
echo "── 6. Ejecutando tests ──────────────────────────────────"

if cargo test --quiet 2>/dev/null; then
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
