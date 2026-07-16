#!/bin/bash
set -e

echo "🔍 Verificando entorno..."

# Verificar Java
if ! command -v java &> /dev/null; then
    echo "❌ Java no encontrado. Instala Java 21."
    exit 1
fi

JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2 | cut -d'.' -f1)
if [ "$JAVA_VERSION" -lt 21 ]; then
    echo "❌ Java 21+ requerido. Versión actual: $JAVA_VERSION"
    exit 1
fi
echo "✅ Java $JAVA_VERSION"

# Verificar Maven
if ! command -v mvn &> /dev/null; then
    echo "❌ Maven no encontrado. Instala Maven 3.9+."
    exit 1
fi
echo "✅ Maven $(mvn -v | head -n 1 | cut -d' ' -f3)"

# Compilar
echo ""
echo "🔨 Compilando..."
mvn clean compile -q

# Tests
echo ""
echo "🧪 Ejecutando tests..."
mvn test

echo ""
echo "✅ Todo OK. Proyecto listo para trabajar."
