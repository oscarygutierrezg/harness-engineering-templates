# Template - Harness Java Spring Boot (Arquitectura Tradicional)

Este es un **template parametrizable** para crear proyectos con arquitectura tradicional (capas).

## Stack Tecnológico

- **Java 21** con preview features
- **Spring Boot 3.3.2** (Web, Data JPA)
- **MapStruct 1.5.5** para mapeo Entity/DTO
- **Maven** como build tool
- **H2** para desarrollo (in-memory)
- **PostgreSQL + Testcontainers** para tests
- **JUnit 5 + Mockito** para testing
- **Agentes IA** multi-agente (.claude/)

## Uso del Template

### 1. Clonar/copiar este directorio

```bash
cp -r harness-java-spring-boot-arquitectura-tradicional/ mi-proyecto/
cd mi-proyecto/
```

### 2. Inicializar el template

```bash
./template-init.sh
```

El script te pedirá:
- **Nombre del proyecto** (ej: `tasks`, `products`, `customers`)
- **Group ID** (ej: `com.mycompany`)
- **Artifact ID** (ej: `tasks-api` - opcional, por defecto usa `{nombre}-api`)

### 3. Verificar

```bash
./init.sh              # Verificar entorno
mvn clean compile      # Compilar
mvn spring-boot:run    # Ejecutar
```

## ⚠️ Resetear Template (si algo salió mal)

Si el `template-init.sh` falló o necesitas volver a empezar:

```bash
./template-reset.sh    # Restaura placeholders y limpia estructura
./template-init.sh     # Volver a inicializar
```

**Nota**: El reset funciona mejor si el directorio es un repositorio git. Si no lo es, 
es más seguro copiar nuevamente el template desde el original.

## Validaciones del template-init.sh

El script ahora incluye validaciones:
- ✅ Verifica que PROJECT_NAME y GROUP_ID no estén vacíos
- ✅ Confirma que los directorios se crearon correctamente
- ✅ Valida que los placeholders fueron reemplazados
- ✅ Muestra logs detallados del proceso

## Qué hace el template-init.sh

1. Reemplaza placeholders en:
   - `pom.xml` → groupId, artifactId, nombre del proyecto
   - `application.properties` → spring.application.name, datasource URL
   - Clase principal → Paquete y nombre de clase

2. Crea estructura de paquetes personalizada:
   - De: `com.example.notes`
   - A: `{tu-group-id}.{tu-proyecto}`

3. Renombra la clase principal:
   - De: `NotesApplication.java`
   - A: `{TuProyecto}Application.java`

4. Crea estructura completa de directorios en **src/main/java**:
   - `controller/` - REST controllers
   - `dto/` - Data Transfer Objects
   - `mapper/` - MapStruct mappers
   - `model/` - JPA entities
   - `repository/` - Spring Data repositories
   - `service/` - Business logic
   - `util/` - Utilities
   - `exception/` - Custom exceptions

5. Crea estructura completa de directorios en **src/test/java**:
   - `unit/{paquete}/controller/`
   - `unit/{paquete}/model/`
   - `unit/{paquete}/repository/`
   - `unit/{paquete}/service/`
   - `unit/{paquete}/util/`
   - Similar para `integration/` y `functional/`

6. Todas las carpetas incluyen `.gitkeep` para preservarse en git

## Estructura del Template

```
├── pom.xml                     → Con placeholders {{GROUP_ID}}, {{ARTIFACT_ID}}
├── src/
│   ├── main/
│   │   ├── java/com/example/notes/
│   │   │   ├── NotesApplication.java  → {{BASE_PACKAGE}}, {{MAIN_CLASS}}
│   │   │   ├── controller/            → REST controllers (.gitkeep)
│   │   │   ├── dto/                   → Data Transfer Objects (.gitkeep)
│   │   │   ├── mapper/                → MapStruct mappers (.gitkeep)
│   │   │   ├── model/                 → JPA entities (.gitkeep)
│   │   │   ├── repository/            → Spring Data repositories (.gitkeep)
│   │   │   ├── service/               → Business logic (.gitkeep)
│   │   │   ├── util/                  → Utilities (.gitkeep)
│   │   │   └── exception/             → Custom exceptions (.gitkeep)
│   │   └── resources/
│   │       └── application.properties → {{PROJECT_NAME}}
│   └── test/
│       └── java/
│           ├── unit/com/example/notes/
│           │   ├── controller/        → (.gitkeep)
│           │   ├── model/
│           │   ├── repository/
│           │   ├── service/
│           │   └── util/
│           ├── integration/com/example/notes/
│           │   ├── controller/
│           │   ├── model/
│           │   ├── repository/
│           │   ├── service/
│           │   └── util/
│           └── functional/com/example/notes/
│               ├── controller/
│               ├── model/
│               ├── repository/
│               ├── service/
│               └── util/
├── docs/                       → Documentación de arquitectura
├── .claude/                    → Agentes multi-agente
├── feature_list.json           → {{ARTIFACT_ID}}, {{PROJECT_NAME}}
├── template-init.sh            → Script de inicialización
├── template-reset.sh           → Script para resetear template
└── init.sh                     → Script de verificación
```

**Nota**: Todos los subdirectorios incluyen `.gitkeep` para preservarse en git incluso cuando están vacíos.

## Desarrollo con Agentes IA

Una vez inicializado:

### En VS Code:
```
code .
@workspace Ejecuta el workflow de CLAUDE.md
```

### En IntelliJ:
1. File → Open → Selecciona el proyecto
2. Espera a que Maven importe dependencias
3. Usa Copilot Chat para implementar features

## Features Planificadas

El template incluye 6 features listas para implementar (ver `feature_list.json`):

1. **domain_model** - Modelo de dominio con JPA
2. **repository_layer** - Repositorio con Spring Data
3. **service_layer** - Lógica de negocio
4. **rest_controller** - Endpoints REST
5. **exception_handling** - Manejo de errores
6. **search_endpoint** - Búsqueda avanzada

## Personalización Adicional

Después de inicializar, puedes:
- Modificar `feature_list.json` para cambiar las tareas
- Actualizar `docs/conventions.md` con tus propias reglas
- Añadir dependencias en `pom.xml`

## Docker

El template incluye configuración Docker lista para usar:

### Build de imagen
```bash
docker build -t mi-proyecto:latest .
```

### Ejecutar contenedor
```bash
docker run -p 8080:8080 mi-proyecto:latest
```

### Características del Dockerfile
- ✅ **Multi-stage build**: Compila con Maven + JDK 21, ejecuta con JRE 21 Alpine
- ✅ **Optimizado**: Imagen final ~200-250 MB
- ✅ **Seguro**: Usuario no-root, imagen Alpine
- ✅ **Health check**: Endpoint `/actuator/health`
- ✅ **Compatible**: Funciona con Java y Kotlin automáticamente

**Ver [DOCKER.md](DOCKER.md) para más detalles** (docker-compose, variables de entorno, deploy, troubleshooting)

## Ejemplo

```bash
./template-init.sh

# Input:
#   Nombre del proyecto: tasks
#   Group ID: com.acme
#   Artifact ID: tasks-api

# Resultado:
#   - Paquete: com.acme.tasks
#   - Clase: TasksApplication.java
#   - Artifact: tasks-api
```

---

**Nota**: Este README se sobrescribirá parcialmente al ejecutar `template-init.sh`. Guarda una copia si necesitas referencia.
