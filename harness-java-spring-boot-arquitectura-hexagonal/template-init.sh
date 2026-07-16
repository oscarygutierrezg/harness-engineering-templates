#!/bin/bash
set -e

echo "🎯 Inicializador de Template - Harness Java Hexagonal"
echo ""

# Solicitar parámetros
read -p "Nombre del proyecto (ej: tasks, products): " PROJECT_NAME
if [ -z "$PROJECT_NAME" ]; then
    echo "❌ Error: PROJECT_NAME no puede estar vacío"
    exit 1
fi

read -p "Group ID (ej: com.mycompany): " GROUP_ID
if [ -z "$GROUP_ID" ]; then
    echo "❌ Error: GROUP_ID no puede estar vacío"
    exit 1
fi

read -p "Artifact ID (ej: ${PROJECT_NAME}-api): " ARTIFACT_ID
ARTIFACT_ID=${ARTIFACT_ID:-${PROJECT_NAME}-api}

# Calcular valores derivados
# Capitalizar primera letra (products -> Products)
FIRST_CHAR=$(echo "${PROJECT_NAME:0:1}" | tr '[:lower:]' '[:upper:]')
REST="${PROJECT_NAME:1}"
PROJECT_TITLE="${FIRST_CHAR}${REST}"
BASE_PACKAGE="${GROUP_ID}.${PROJECT_NAME}"
MAIN_CLASS="${PROJECT_TITLE}Application"

echo ""
echo "📋 Configuración:"
echo "  PROJECT_NAME: $PROJECT_NAME"
echo "  PROJECT_TITLE: $PROJECT_TITLE"
echo "  GROUP_ID: $GROUP_ID"
echo "  ARTIFACT_ID: $ARTIFACT_ID"
echo "  BASE_PACKAGE: $BASE_PACKAGE"
echo "  MAIN_CLASS: $MAIN_CLASS"
echo ""
read -p "¿Continuar? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ]; then
    echo "❌ Cancelado"
    exit 1
fi

echo ""
echo "🔄 Aplicando configuración..."

# Reemplazar en pom.xml
sed -i '' "s/{{GROUP_ID}}/$GROUP_ID/g" pom.xml
sed -i '' "s/{{ARTIFACT_ID}}/$ARTIFACT_ID/g" pom.xml
sed -i '' "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" pom.xml

# Reemplazar en application.properties
sed -i '' "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" src/main/resources/application.properties
sed -i '' "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" src/test/resources/application.properties

# Crear estructura de paquetes
OLD_PACKAGE_PATH="src/main/java/com/example/notes"
NEW_PACKAGE_PATH="src/main/java/$(echo "$BASE_PACKAGE" | tr '.' '/')"

echo "  Creando estructura de paquetes: $NEW_PACKAGE_PATH"
mkdir -p "$NEW_PACKAGE_PATH"

# Procesar la clase principal con placeholders
if [ -f "$OLD_PACKAGE_PATH/NotesApplication.java" ]; then
    echo "  Generando clase principal: ${MAIN_CLASS}.java"
    
    # Usar cat con pipes para preservar formato
    cat "$OLD_PACKAGE_PATH/NotesApplication.java" | \
        sed "s|{{BASE_PACKAGE}}|$BASE_PACKAGE|g" | \
        sed "s|{{MAIN_CLASS}}|$MAIN_CLASS|g" > "$NEW_PACKAGE_PATH/${MAIN_CLASS}.java"
    
    # Verificar que el archivo se creó correctamente
    if [ ! -f "$NEW_PACKAGE_PATH/${MAIN_CLASS}.java" ]; then
        echo "❌ Error: No se pudo crear ${MAIN_CLASS}.java"
        exit 1
    fi
    
    # Verificar contenido
    if grep -q "{{BASE_PACKAGE}}" "$NEW_PACKAGE_PATH/${MAIN_CLASS}.java" || \
       grep -q "{{MAIN_CLASS}}" "$NEW_PACKAGE_PATH/${MAIN_CLASS}.java"; then
        echo "❌ Error: Los placeholders no fueron reemplazados correctamente"
        exit 1
    fi
    
    # Eliminar el antiguo directorio solo si el nuevo se creó bien
    echo "  Eliminando estructura antigua de src/main..."
    rm -rf src/main/java/com/example
    
    # Crear estructura hexagonal completa
    echo "  Creando estructura hexagonal en src/main..."
    
    # Domain layer
    mkdir -p "$NEW_PACKAGE_PATH/domain/model"
    touch "$NEW_PACKAGE_PATH/domain/model/.gitkeep"
    
    mkdir -p "$NEW_PACKAGE_PATH/domain/service"
    touch "$NEW_PACKAGE_PATH/domain/service/.gitkeep"
    
    mkdir -p "$NEW_PACKAGE_PATH/domain/port/in"
    touch "$NEW_PACKAGE_PATH/domain/port/in/.gitkeep"
    
    mkdir -p "$NEW_PACKAGE_PATH/domain/port/out"
    touch "$NEW_PACKAGE_PATH/domain/port/out/.gitkeep"
    
    mkdir -p "$NEW_PACKAGE_PATH/domain/exception"
    touch "$NEW_PACKAGE_PATH/domain/exception/.gitkeep"
    
    # Application layer
    mkdir -p "$NEW_PACKAGE_PATH/application/service"
    touch "$NEW_PACKAGE_PATH/application/service/.gitkeep"
    
    mkdir -p "$NEW_PACKAGE_PATH/application/dto"
    touch "$NEW_PACKAGE_PATH/application/dto/.gitkeep"
    
    mkdir -p "$NEW_PACKAGE_PATH/application/mapper"
    touch "$NEW_PACKAGE_PATH/application/mapper/.gitkeep"
    
    # Infrastructure layer
    mkdir -p "$NEW_PACKAGE_PATH/infrastructure/config"
    touch "$NEW_PACKAGE_PATH/infrastructure/config/.gitkeep"
    
    mkdir -p "$NEW_PACKAGE_PATH/infrastructure/adapter/in/rest"
    touch "$NEW_PACKAGE_PATH/infrastructure/adapter/in/rest/.gitkeep"
    
    mkdir -p "$NEW_PACKAGE_PATH/infrastructure/adapter/out/persistence"
    touch "$NEW_PACKAGE_PATH/infrastructure/adapter/out/persistence/.gitkeep"
    
    echo "  ✓ Estructura hexagonal creada correctamente"
else
    echo "❌ Error: No se encontró $OLD_PACKAGE_PATH/NotesApplication.java"
    exit 1
fi

# Crear estructura de tests hexagonal
echo "  Creando estructura de tests hexagonal..."
OLD_TEST_PACKAGE="com/example/notes"
NEW_TEST_PACKAGE=$(echo "$BASE_PACKAGE" | tr '.' '/')

# Subdirectorios de tests para arquitectura hexagonal
TEST_SUBDIRS=(
    "domain/model"
    "domain/service"
    "application/service"
    "infrastructure/adapter/in/rest"
    "infrastructure/adapter/out/persistence"
)

for TEST_TYPE in unit integration functional; do
    for SUBDIR in "${TEST_SUBDIRS[@]}"; do
        NEW_TEST_PATH="src/test/java/$TEST_TYPE/$NEW_TEST_PACKAGE/$SUBDIR"
        mkdir -p "$NEW_TEST_PATH"
        touch "$NEW_TEST_PATH/.gitkeep"
    done
    
    # Eliminar estructura antigua de tests
    if [ -d "src/test/java/$TEST_TYPE/com/example" ]; then
        rm -rf "src/test/java/$TEST_TYPE/com/example"
    fi
done

echo "  ✓ Estructura de tests creada correctamente"

# Reemplazar en feature_list.json
sed -i '' "s/{{ARTIFACT_ID}}/$ARTIFACT_ID/g" feature_list.json
sed -i '' "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" feature_list.json

# Reemplazar en README.md
sed -i '' "s/notes/$PROJECT_NAME/g" README.md
sed -i '' "s/Notes/$PROJECT_TITLE/g" README.md

echo ""
echo "✅ Template inicializado correctamente"
echo ""
echo "Próximos pasos:"
echo "  1. ./init.sh              # Verificar entorno"
echo "  2. mvn clean compile      # Compilar"
echo "  3. mvn spring-boot:run    # Ejecutar"
echo ""
echo "Para comenzar desarrollo con agentes:"
echo "  code .                    # Abrir en VS Code"
echo "  @workspace Ejecuta el workflow de CLAUDE.md"
