# 🎯 Template: Harness Java Spring Boot - Arquitectura Tradicional

> ⚠️ **IMPORTANTE**: Este es un template parametrizable. **NO compila directamente**.
> Debes ejecutar `./template-init.sh` para configurar tu proyecto primero.

## 📋 Qué es esto

Template base para crear APIs REST con:
- **Java 21**
- **Spring Boot 3.3.2**
- **Arquitectura tradicional** (capas: model, repository, service, controller)
- **MapStruct** para mapeo Entity/DTO
- **Maven**
- **Agentes IA multi-agente** (VS Code Copilot)

## 🚀 Uso Rápido

```bash
# 1. Copiar template
cp -r harness-java-spring-boot-arquitectura-tradicional/ mi-proyecto/
cd mi-proyecto/

# 2. Inicializar (te pedirá nombre, paquetes, etc.)
./template-init.sh

# 3. Verificar
./init.sh

# 4. Compilar
mvn clean compile

# 5. Ejecutar
mvn spring-boot:run
```

## 🎬 ¿Qué hace template-init.sh?

Solicita parámetros y reemplaza placeholders en todo el proyecto.

Ver **TEMPLATE.md** para documentación completa.

## 📁 6 Features Planificadas

1. domain_model - Modelo JPA
2. repository_layer - Spring Data
3. service_layer - Lógica de negocio  
4. rest_controller - REST API
5. exception_handling - @ControllerAdvice
6. search_endpoint - Búsqueda

## 🤖 Desarrollo con Agentes

```bash
code .
# En Copilot Chat:
@workspace Ejecuta workflow de CLAUDE.md
```

---

📖 Ver **TEMPLATE.md** para documentación completa
