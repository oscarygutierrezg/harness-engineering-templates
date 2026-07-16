#!/bin/bash

echo "🔄 Reseteando template a estado original..."
echo ""
echo "⚠️  ADVERTENCIA: Esto restaurará todos los placeholders"
echo "    y eliminará cualquier estructura de paquetes personalizada."
echo ""
read -p "¿Continuar? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ]; then
    echo "❌ Cancelado"
    exit 1
fi

# Restaurar pom.xml
git checkout pom.xml 2>/dev/null || echo "  ℹ️  No se pudo restaurar pom.xml con git"

# Restaurar application.properties
git checkout src/main/resources/application.properties 2>/dev/null || echo "  ℹ️  No se pudo restaurar application.properties con git"
git checkout src/test/resources/application.properties 2>/dev/null || echo "  ℹ️  No se pudo restaurar test application.properties con git"

# Restaurar feature_list.json
git checkout feature_list.json 2>/dev/null || echo "  ℹ️  No se pudo restaurar feature_list.json con git"

# Restaurar README.md
git checkout README.md 2>/dev/null || echo "  ℹ️  No se pudo restaurar README.md con git"

# Limpiar estructura de paquetes personalizados
echo "  Limpiando estructura de paquetes en src/main..."
find src/main/java -type d -mindepth 1 ! -path "src/main/java/com" ! -path "src/main/java/com/example" ! -path "src/main/java/com/example/notes" -exec rm -rf {} + 2>/dev/null || true

# Eliminar archivos .gitkeep generados en src/main
find src/main/java -name ".gitkeep" -delete 2>/dev/null || true

echo "  Limpiando estructura de tests personalizados..."
# Limpiar tests unitarios
find src/test/java/unit -type d -mindepth 1 ! -path "*/com" ! -path "*/com/example" ! -path "*/com/example/notes*" -exec rm -rf {} + 2>/dev/null || true
# Limpiar tests de integración
find src/test/java/integration -type d -mindepth 1 ! -path "*/com" ! -path "*/com/example" ! -path "*/com/example/notes*" -exec rm -rf {} + 2>/dev/null || true
# Limpiar tests funcionales
find src/test/java/functional -type d -mindepth 1 ! -path "*/com" ! -path "*/com/example" ! -path "*/com/example/notes*" -exec rm -rf {} + 2>/dev/null || true

# Eliminar archivos .gitkeep generados
find src/test/java -name ".gitkeep" -delete 2>/dev/null || true

# Restaurar NotesApplication.java si se eliminó
if [ ! -f "src/main/java/com/example/notes/NotesApplication.java" ]; then
    echo "  Restaurando NotesApplication.java..."
    git checkout src/main/java/com/example/notes/NotesApplication.java 2>/dev/null || echo "  ⚠️  No se pudo restaurar NotesApplication.java"
fi

# Eliminar directorios de build
rm -rf target/ 2>/dev/null || true

echo ""
echo "✅ Template reseteado"
echo ""
echo "Para inicializar nuevamente:"
echo "  ./template-init.sh"
