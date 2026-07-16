#!/usr/bin/env bash
# list-templates.sh - Lista todos los templates con metadata

set -u

BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  📦 Templates Disponibles - Monorepo                       ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

TEMPLATES=(harness-*/)
TOTAL=0

for template_dir in "${TEMPLATES[@]}"; do
  template="${template_dir%/}"
  
  # Saltar si no es un directorio
  [ ! -d "$template" ] && continue
  
  # Saltar directorios especiales
  [[ "$template" == "implementados" ]] && continue
  
  ((TOTAL++))
  
  # Detectar lenguaje/framework
  if [[ "$template" == *"java"* ]]; then
    EMOJI="☕"
    LANG="Java"
  elif [[ "$template" == *"kotlin"* ]]; then
    EMOJI="🔷"
    LANG="Kotlin"
  elif [[ "$template" == *"python"* ]]; then
    EMOJI="🐍"
    LANG="Python"
  elif [[ "$template" == *"go"* ]]; then
    EMOJI="🔷"
    LANG="Go"
  elif [[ "$template" == *"rust"* ]]; then
    EMOJI="🦀"
    LANG="Rust"
  else
    EMOJI="📦"
    LANG="Unknown"
  fi
  
  # Contar archivos
  FILE_COUNT=$(find "$template" -type f ! -path "*/.git/*" ! -path "*/target/*" 2>/dev/null | wc -l | tr -d ' ')
  
  # Contar features
  if [ -f "$template/feature_list.json" ]; then
    FEATURE_COUNT=$(grep -c '"id"' "$template/feature_list.json" 2>/dev/null || echo "?")
  else
    FEATURE_COUNT="?"
  fi
  
  # Verificar Docker
  if [ -f "$template/Dockerfile" ]; then
    DOCKER="✅"
  else
    DOCKER="❌"
  fi
  
  # Verificar scripts
  SCRIPTS=""
  [ -f "$template/init.sh" ] && SCRIPTS="${SCRIPTS}i"
  [ -f "$template/template-init.sh" ] && SCRIPTS="${SCRIPTS}p"
  [ -f "$template/template-reset.sh" ] && SCRIPTS="${SCRIPTS}r"
  [ -z "$SCRIPTS" ] && SCRIPTS="❌"
  
  echo -e "${EMOJI} ${GREEN}${template}${NC}"
  echo -e "   Lenguaje: ${LANG}"
  echo -e "   Archivos: ${FILE_COUNT}"
  echo -e "   Features: ${FEATURE_COUNT}"
  echo -e "   Docker: ${DOCKER}"
  echo -e "   Scripts: ${SCRIPTS} (i=init, p=parametrizar, r=reset)"
  echo ""
done

echo -e "${BLUE}──────────────────────────────────────────────────────────${NC}"
echo -e "${GREEN}📊 Total de templates: ${TOTAL}${NC}"
echo ""

# Agrupar por lenguaje
echo -e "${BLUE}📈 Por lenguaje:${NC}"
echo -e "   ☕ Java: $(ls -d harness-java-* 2>/dev/null | wc -l | tr -d ' ')"
echo -e "   🔷 Kotlin: $(ls -d harness-kotlin-* 2>/dev/null | wc -l | tr -d ' ')"
echo -e "   🐍 Python: $(ls -d harness-python-* 2>/dev/null | wc -l | tr -d ' ')"
echo -e "   🔷 Go: $(ls -d harness-go-* 2>/dev/null | wc -l | tr -d ' ')"
echo -e "   🦀 Rust: $(ls -d harness-rust-* 2>/dev/null | wc -l | tr -d ' ')"
echo ""
