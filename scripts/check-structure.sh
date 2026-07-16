#!/usr/bin/env bash
# check-structure.sh - Valida que cada template tenga la estructura correcta

set -u

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

TOTAL_ERRORS=0

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  🔍 Validación de Estructura - Monorepo                   ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Archivos obligatorios
REQUIRED_FILES=(
  "README.md"
  "TEMPLATE.md"
  "feature_list.json"
  "init.sh"
  "template-init.sh"
  "template-reset.sh"
  "AGENTS.md"
  "CLAUDE.md"
  "CHECKPOINTS.md"
  "Dockerfile"
  ".dockerignore"
  "DOCKER.md"
)

# Directorios obligatorios
REQUIRED_DIRS=(
  ".claude"
  ".claude/agents"
  "docs"
  "progress"
  "src"
  "tests"
  "tests/unit"
  "tests/integration"
  "tests/functional"
)

# Archivos del sistema agéntico
AGENTIC_FILES=(
  ".claude/settings.json"
  ".claude/agents/leader.md"
  ".claude/agents/implementer.md"
  ".claude/agents/reviewer.md"
)

# Archivos de documentación
DOC_FILES=(
  "docs/architecture.md"
  "docs/conventions.md"
  "docs/verification.md"
  "progress/current.md"
  "progress/history.md"
)

check_template() {
  local template="$1"
  local errors=0
  
  echo -e "${YELLOW}──────────────────────────────────────────────────────────${NC}"
  echo -e "${BLUE}📦 Verificando: $template${NC}"
  echo -e "${YELLOW}──────────────────────────────────────────────────────────${NC}"
  
  # Verificar archivos obligatorios
  echo -e "${BLUE}📄 Archivos obligatorios:${NC}"
  for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$template/$file" ]; then
      echo -e "${GREEN}  ✅ $file${NC}"
    else
      echo -e "${RED}  ❌ Falta: $file${NC}"
      ((errors++))
    fi
  done
  
  # Verificar directorios
  echo -e "${BLUE}📁 Directorios obligatorios:${NC}"
  for dir in "${REQUIRED_DIRS[@]}"; do
    if [ -d "$template/$dir" ]; then
      echo -e "${GREEN}  ✅ $dir/${NC}"
    else
      echo -e "${RED}  ❌ Falta: $dir/${NC}"
      ((errors++))
    fi
  done
  
  # Verificar sistema agéntico
  echo -e "${BLUE}🤖 Sistema agéntico:${NC}"
  for file in "${AGENTIC_FILES[@]}"; do
    if [ -f "$template/$file" ]; then
      echo -e "${GREEN}  ✅ $file${NC}"
    else
      echo -e "${RED}  ❌ Falta: $file${NC}"
      ((errors++))
    fi
  done
  
  # Verificar documentación
  echo -e "${BLUE}📚 Documentación:${NC}"
  for file in "${DOC_FILES[@]}"; do
    if [ -f "$template/$file" ]; then
      echo -e "${GREEN}  ✅ $file${NC}"
    else
      echo -e "${RED}  ❌ Falta: $file${NC}"
      ((errors++))
    fi
  done
  
  # Verificar que los scripts sean ejecutables
  echo -e "${BLUE}⚙️  Scripts ejecutables:${NC}"
  for script in init.sh template-init.sh template-reset.sh; do
    if [ -f "$template/$script" ]; then
      if [ -x "$template/$script" ]; then
        echo -e "${GREEN}  ✅ $script${NC}"
      else
        echo -e "${YELLOW}  ⚠️  $script no es ejecutable${NC}"
        ((errors++))
      fi
    fi
  done
  
  # Verificar feature_list.json
  if [ -f "$template/feature_list.json" ]; then
    echo -e "${BLUE}🎯 Features:${NC}"
    feature_count=$(grep -c '"id"' "$template/feature_list.json" 2>/dev/null || echo "0")
    if [ "$feature_count" -ge 6 ]; then
      echo -e "${GREEN}  ✅ $feature_count features encontradas (mínimo: 6)${NC}"
    else
      echo -e "${RED}  ❌ Solo $feature_count features (mínimo: 6)${NC}"
      ((errors++))
    fi
  fi
  
  echo ""
  if [ $errors -eq 0 ]; then
    echo -e "${GREEN}✅ $template - Estructura correcta${NC}"
  else
    echo -e "${RED}❌ $template - $errors errores encontrados${NC}"
  fi
  echo ""
  
  return $errors
}

# Verificar todos los templates
TEMPLATES=(harness-*/)
TEMPLATES_CHECKED=0
TEMPLATES_PASSED=0

for template_dir in "${TEMPLATES[@]}"; do
  template="${template_dir%/}"
  
  [ ! -d "$template" ] && continue
  [[ "$template" == "implementados" ]] && continue
  
  ((TEMPLATES_CHECKED++))
  
  if check_template "$template"; then
    ((TEMPLATES_PASSED++))
  else
    ((TOTAL_ERRORS += $?))
  fi
done

# Resumen final
echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  📊 Resumen de Validación                                  ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}  ✅ Templates correctos: $TEMPLATES_PASSED / $TEMPLATES_CHECKED${NC}"
echo -e "${RED}  ❌ Errores totales: $TOTAL_ERRORS${NC}"
echo ""

if [ $TOTAL_ERRORS -eq 0 ]; then
  echo -e "${GREEN}🎉 ¡Todos los templates tienen la estructura correcta!${NC}"
  exit 0
else
  echo -e "${RED}⚠️  Se encontraron $TOTAL_ERRORS problemas en la estructura${NC}"
  exit 1
fi
