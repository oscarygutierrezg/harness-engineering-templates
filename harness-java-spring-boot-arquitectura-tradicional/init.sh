#!/usr/bin/env bash
# init.sh — Verificación e inicialización del entorno
#
# Este script lo ejecuta el agente al COMENZAR una sesión y antes de
# declarar cualquier tarea como `done`. Si falla, la sesión no debe avanzar.

set -u
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0;0m'

ok()    { printf "${GREEN}[OK]${NC}    %s\n" "$1"; }
warn()  { printf "${YELLOW}[WARN]${NC}  %s\n" "$1"; }
fail()  { printf "${RED}[FAIL]${NC}  %s\n" "$1"; }

EXIT_CODE=0

# Verificar si es template sin inicializar
if grep -q "{{GROUP_ID}}" pom.xml 2>/dev/null; then
    echo ""
    fail "TEMPLATE NO INICIALIZADO"
    echo ""
    echo "Este es un template parametrizable. Primero debes ejecutar:"
    echo ""
    echo "  ./template-init.sh"
    echo ""
    echo "Esto configurará el nombre del proyecto, paquetes, etc."
    echo "Ver TEMPLATE.md para más información."
    echo ""
    exit 1
fi

echo "── 1. Verificando entorno ─────────────────────────────"

# Java disponible
if ! command -v java >/dev/null 2>&1; then
  fail "java no está instalado"
  exit 1
fi
JAVA_VERSION=$(java -version 2>&1 | head -n 1)
ok "java -> $JAVA_VERSION"

# Maven disponible
if ! command -v mvn >/dev/null 2>&1; then
  fail "mvn no está instalado"
  exit 1
fi
MVN_VERSION=$(mvn --version | head -n 1)
ok "mvn -> $MVN_VERSION"

# Docker disponible (necesario para Testcontainers)
if ! command -v docker >/dev/null 2>&1; then
  fail "docker no está instalado (requerido para tests de integración/funcionales)"
  EXIT_CODE=1
else
  ok "docker -> $(docker --version)"
  # Verificar que Docker daemon esté corriendo
  if ! docker info >/dev/null 2>&1; then
    fail "Docker daemon no está corriendo. Inicia Docker Desktop o el servicio docker."
    EXIT_CODE=1
  else
    ok "Docker daemon está corriendo"
  fi
fi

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
echo "── 3. Validando feature_list.json ──────────────────────"

if command -v python3 >/dev/null 2>&1; then
python3 - <<'PY'
import json, sys
try:
    data = json.load(open("feature_list.json"))
    valid = {"pending", "in_progress", "done", "blocked"}
    in_progress = [f for f in data["features"] if f["status"] == "in_progress"]
    if len(in_progress) > 1:
        print(f"[FAIL]  Hay {len(in_progress)} features en in_progress (máximo 1)")
        sys.exit(1)
    for f in data["features"]:
        if f["status"] not in valid:
            print(f"[FAIL]  Estado inválido en feature {f['id']}: {f['status']}")
            sys.exit(1)
    print(f"[OK]    feature_list.json válido ({len(data['features'])} features)")
except Exception as e:
    print(f"[FAIL]  feature_list.json inválido: {e}")
    sys.exit(1)
PY
  if [ $? -ne 0 ]; then EXIT_CODE=1; fi
else
  warn "python3 no disponible, saltando validación de feature_list.json"
fi

echo ""
echo "── 4. Verificando compilación ─────────────────────────"

if [ -f "pom.xml" ]; then
  mvn clean compile -q > /tmp/harness_compile.log 2>&1
  if [ $? -eq 0 ]; then
    ok "Compilación exitosa"
  else
    fail "Error de compilación"
    echo ""
    echo "Últimas líneas del error:"
    tail -10 /tmp/harness_compile.log
    EXIT_CODE=1
  fi
else
  warn "pom.xml no existe todavía"
fi

echo ""
echo "── 5. Ejecutando tests ─────────────────────────────────"

if [ -d "src/test" ]; then
  echo "  → Tests unitarios (sin Docker)..."
  mvn test -Dtest="**/*Test" -q > /tmp/harness_unit_test.log 2>&1
  if [ $? -eq 0 ]; then
    ok "Tests unitarios pasan"
  else
    fail "Tests unitarios fallaron"
    echo "    Ver: /tmp/harness_unit_test.log"
    EXIT_CODE=1
  fi

  echo ""
  echo "  → Tests de integración (con Testcontainers)..."
  mvn test -Dtest="**/*IntegrationTest" -q > /tmp/harness_integration_test.log 2>&1
  if [ $? -eq 0 ]; then
    ok "Tests de integración pasan"
  else
    fail "Tests de integración fallaron"
    echo "    Ver: /tmp/harness_integration_test.log"
    EXIT_CODE=1
  fi

  echo ""
  echo "  → Tests funcionales (con Testcontainers)..."
  mvn test -Dtest="**/*FunctionalTest" -q > /tmp/harness_functional_test.log 2>&1
  if [ $? -eq 0 ]; then
    ok "Tests funcionales pasan"
  else
    fail "Tests funcionales fallaron"
    echo "    Ver: /tmp/harness_functional_test.log"
    EXIT_CODE=1
  fi
else
  warn "Carpeta src/test/ no existe todavía"
fi

echo ""
echo "── 6. Resumen ──────────────────────────────────────────"

# Limpiar archivos temporales
rm -f /tmp/harness_compile.log /tmp/harness_unit_test.log /tmp/harness_integration_test.log /tmp/harness_functional_test.log

if [ $EXIT_CODE -eq 0 ]; then
  ok "Entorno listo. Puedes empezar a trabajar."
else
  fail "Entorno NO está listo. Resuelve los errores antes de avanzar."
fi

exit $EXIT_CODE
