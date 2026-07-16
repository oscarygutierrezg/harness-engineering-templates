#!/usr/bin/env bash
# verify-all.sh - Verifica todos los templates del monorepo

set -u

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

PASSED=0
FAILED=0
SKIPPED=0

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  🔍 Verificación de Templates - Monorepo                  ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Obtener todos los directorios que empiezan con "harness-"
TEMPLATES=(harness-*/)

if [ ${#TEMPLATES[@]} -eq 0 ]; then
  echo -e "${RED}❌ No se encontraron templates${NC}"
  exit 1
fi

echo -e "${BLUE}📋 Templates encontrados: ${#TEMPLATES[@]}${NC}"
echo ""

for template_dir in "${TEMPLATES[@]}"; do
  # Remover trailing slash
  template="${template_dir%/}"
  
  # Saltar si no es un directorio
  [ ! -d "$template" ] && continue
  
  # Saltar directorios especiales
  [[ "$template" == "implementados" ]] && { ((SKIPPED++)); continue; }
  
  echo -e "${YELLOW}──────────────────────────────────────────────────────────${NC}"
  echo -e "${BLUE}📦 $template${NC}"
  echo -e "${YELLOW}──────────────────────────────────────────────────────────${NC}"
  
  # Verificar si existe init.sh
  if [ ! -f "$template/init.sh" ]; then
    echo -e "${RED}  ❌ Falta init.sh${NC}"
    ((FAILED++))
    echo ""
    continue
  fi
  
  # Verificar si es ejecutable
  if [ ! -x "$template/init.sh" ]; then
    echo -e "${YELLOW}  ⚠️  init.sh no es ejecutable, agregando permisos...${NC}"
    chmod +x "$template/init.sh"
  fi
  
  # Ejecutar init.sh
  cd "$template" || { echo -e "${RED}  ❌ No se pudo acceder al directorio${NC}"; ((FAILED++)); cd ..; continue; }
  
  if ./init.sh > /tmp/init-${template}.log 2>&1; then
    echo -e "${GREEN}  ✅ Verificación exitosa${NC}"
    ((PASSED++))
  else
    echo -e "${RED}  ❌ Verificación falló${NC}"
    echo -e "${YELLOW}     Ver detalles en: /tmp/init-${template}.log${NC}"
    ((FAILED++))
  fi
  
  cd ..
  echo ""
done

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  📊 Resumen de Verificación                                ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}  ✅ Pasaron: $PASSED${NC}"
echo -e "${RED}  ❌ Fallaron: $FAILED${NC}"
echo -e "${YELLOW}  ⏭️  Omitidos: $SKIPPED${NC}"
echo ""

TOTAL=$((PASSED + FAILED))
if [ $TOTAL -gt 0 ]; then
  PERCENTAGE=$((PASSED * 100 / TOTAL))
  echo -e "${BLUE}  📈 Tasa de éxito: ${PERCENTAGE}%${NC}"
  echo ""
fi

if [ $FAILED -eq 0 ]; then
  echo -e "${GREEN}🎉 ¡Todos los templates pasaron la verificación!${NC}"
  exit 0
else
  echo -e "${RED}⚠️  Algunos templates fallaron. Revisa los logs en /tmp/init-*.log${NC}"
  exit 1
fi
