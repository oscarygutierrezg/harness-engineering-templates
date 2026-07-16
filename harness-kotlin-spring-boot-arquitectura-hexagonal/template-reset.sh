#!/bin/bash
set -e

echo "🔄 Reseteando template a estado original..."
echo ""
echo "⚠️  ADVERTENCIA: Esto eliminará todas las personalizaciones"
read -p "¿Continuar? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ]; then
    echo "❌ Cancelado"
    exit 1
fi

echo ""
echo "🔄 Restaurando archivos originales..."

# Restaurar archivos modificados usando git
git checkout pom.xml 2>/dev/null || echo "⚠️  pom.xml no rastreado por git"
git checkout src/main/resources/application.properties 2>/dev/null || echo "⚠️  application.properties no rastreado"
git checkout src/test/resources/application.properties 2>/dev/null || echo "⚠️  test application.properties no rastreado"
git checkout feature_list.json 2>/dev/null || echo "⚠️  feature_list.json no rastreado"
git checkout README.md 2>/dev/null || echo "⚠️  README.md no rastreado"

# Eliminar paquetes personalizados (mantener solo com/example/notes)
echo "🗑️  Eliminando paquetes personalizados..."

# Encontrar directorios que NO sean com/example/notes en src/main/kotlin
find src/main/kotlin -mindepth 1 -maxdepth 1 -type d ! -name "com" -exec rm -rf {} \; 2>/dev/null || true
find src/main/kotlin/com -mindepth 1 -maxdepth 1 -type d ! -name "example" -exec rm -rf {} \; 2>/dev/null || true

# Si existe algún paquete personalizado en com/example/, eliminarlo excepto notes
if [ -d "src/main/kotlin/com/example" ]; then
    find src/main/kotlin/com/example -mindepth 1 -maxdepth 1 -type d ! -name "notes" -exec rm -rf {} \; 2>/dev/null || true
fi

# Restaurar NotesApplication.kt original
git checkout src/main/kotlin/com/example/notes/NotesApplication.kt 2>/dev/null || echo "⚠️  NotesApplication.kt no rastreado"

# Limpiar archivos .gitkeep que se hayan creado
echo "🗑️  Limpiando archivos .gitkeep..."
find src/main/kotlin -name ".gitkeep" -delete 2>/dev/null || true
find src/test/kotlin -name ".gitkeep" -delete 2>/dev/null || true

# Eliminar paquetes personalizados de tests
echo "🗑️  Restaurando estructura de tests..."
for TEST_TYPE in unit integration functional; do
    # Limpiar todo excepto com/example/notes
    if [ -d "src/test/kotlin/$TEST_TYPE" ]; then
        find "src/test/kotlin/$TEST_TYPE" -mindepth 1 -maxdepth 1 -type d ! -name "com" -exec rm -rf {} \; 2>/dev/null || true
        
        if [ -d "src/test/kotlin/$TEST_TYPE/com" ]; then
            find "src/test/kotlin/$TEST_TYPE/com" -mindepth 1 -maxdepth 1 -type d ! -name "example" -exec rm -rf {} \; 2>/dev/null || true
        fi
        
        if [ -d "src/test/kotlin/$TEST_TYPE/com/example" ]; then
            find "src/test/kotlin/$TEST_TYPE/com/example" -mindepth 1 -maxdepth 1 -type d ! -name "notes" -exec rm -rf {} \; 2>/dev/null || true
        fi
    fi
done

echo ""
echo "✅ Template reseteado correctamente"
echo ""
echo "Para volver a inicializar:"
echo "  ./template-init.sh"
