# Template - Harness Kotlin Spring Boot Arquitectura Tradicional

Este es un **proyecto template parametrizable** para crear nuevas aplicaciones Spring Boot con Kotlin siguiendo arquitectura tradicional en capas.

## ¿Qué es un Template?

Un template es un proyecto base que contiene:
- ✅ Estructura de directorios completa y lista para usar
- ✅ Configuración de Maven con todas las dependencias
- ✅ Archivos con **placeholders** ({{NOMBRE}}) que se reemplazan automáticamente
- ✅ Scripts de inicialización para personalización rápida
- ✅ Documentación y guías de desarrollo

## Cómo usar este template

### 1. Copiar el template

```bash
cp -r harness-kotlin-spring-boot-arquitectura-tradicional mi-nuevo-proyecto
cd mi-nuevo-proyecto
```

### 2. Inicializar con tus parámetros

```bash
./template-init.sh
```

El script te pedirá:
- **Nombre del proyecto**: `products`, `tasks`, `users`, etc.
- **Group ID**: `com.mycompany`, `io.github.user`, etc.
- **Artifact ID**: (opcional, por defecto: `{proyecto}-api`)

### 3. Resetear si hay errores

Si algo salió mal durante la inicialización:

```bash
./template-reset.sh     # Restaurar estado original
./template-init.sh      # Volver a inicializar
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
   - De: `NotesApplication.kt`
   - A: `{TuProyecto}Application.kt`

4. Crea estructura completa de directorios en **src/main/kotlin**:
   - `controller/` - REST controllers
   - `dto/` - Data Transfer Objects
   - `mapper/` - MapStruct mappers
   - `model/` - JPA entities
   - `repository/` - Spring Data repositories
   - `service/` - Business logic
   - `util/` - Utilities
   - `exception/` - Custom exceptions

5. Crea estructura completa de directorios en **src/test/kotlin**:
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
│   │   ├── kotlin/com/example/notes/
│   │   │   ├── NotesApplication.kt    → {{BASE_PACKAGE}}, {{MAIN_CLASS}}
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
│       └── kotlin/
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

## Arquitectura Tradicional

Este template implementa arquitectura en capas:

```
Controller (REST API)
    ↓
Service (Lógica de negocio)
    ↓
Repository (Acceso a datos)
    ↓
Model (JPA Entities)
```

**Mappers**: Un solo tipo de mapper (Entity ↔ DTO) usando MapStruct 1.5.5

Ver `docs/architecture.md` para más detalles.

## Tecnologías incluidas

- **Spring Boot 3.3.2** - Framework principal
- **Kotlin 1.9.24** - Lenguaje de programación
- **Java 21** - Versión JVM con preview features
- **MapStruct 1.5.5** - Mapeo automático Entity ↔ DTO
- **H2 Database** - Base de datos en memoria para desarrollo
- **PostgreSQL + Testcontainers** - Base de datos real para tests
- **Maven** - Herramienta de construcción

## Próximos pasos después de inicializar

1. Verificar entorno:
```bash
./init.sh
```

2. Compilar:
```bash
mvn clean compile
```

3. Ejecutar:
```bash
mvn spring-boot:run
```

4. Implementar features usando `feature_list.json` como guía

## Soporte

Para más información sobre convenciones y patrones, revisa:
- `docs/architecture.md` - Diagramas y explicación de arquitectura
- `docs/conventions.md` - Convenciones de código y naming
- `docs/verification.md` - Guías de testing y verificación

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
