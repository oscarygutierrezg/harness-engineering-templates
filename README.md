# 🎯 Harness Engineering Templates

**Monorepo de templates parametrizables** con sistema agéntico integrado para desarrollo iterativo guiado por IA.

## 🚀 ¿Qué es esto?

Colección de **9 templates** listos para crear nuevos proyectos con:

✅ **Sistema agéntico** completo (multi-agente con Leader/Implementer/Reviewer)  
✅ **Estructura organizada** (src/, tests/ con subcarpetas)  
✅ **Documentación base** (architecture.md, conventions.md, verification.md)  
✅ **Scripts de inicialización** (template-init.sh para parametrizar)  
✅ **Soporte Docker** (multi-stage builds optimizados)  
✅ **Feature-driven development** (feature_list.json con 6+ features)  

---

## 📦 Templates Disponibles

### Spring Boot (Java & Kotlin)

#### ☕ harness-java-spring-boot-arquitectura-tradicional
**Template:** API REST con arquitectura en capas
- Spring Boot 3.3.2 + Java 21 + Maven
- Spring Data JPA + H2 / PostgreSQL + Testcontainers
- MapStruct 1.5.5 para Entity/DTO mapping
- 6 features planificadas
- Docker multi-stage (maven:3.9 → eclipse-temurin:21-jre-alpine)

#### 🔷 harness-kotlin-spring-boot-arquitectura-tradicional
**Template:** API REST con Kotlin idiomático
- Spring Boot 3.3.2 + Kotlin 1.9.24 + Maven
- Spring Data JPA + H2 / PostgreSQL + Testcontainers
- MapStruct 1.5.5 para Entity/DTO mapping
- 6 features planificadas
- Docker multi-stage (maven:3.9 → eclipse-temurin:21-jre-alpine)

#### ☕ harness-java-spring-boot-arquitectura-hexagonal
**Template:** API REST con arquitectura hexagonal
- Spring Boot 3.3.2 + Java 21 + Maven
- Domain puro (sin anotaciones JPA)
- MapStruct 1.5.5 para Domain/DTO/JPA mapping
- Ports & Adapters pattern
- 11 features planificadas
- Docker multi-stage

#### 🔷 harness-kotlin-spring-boot-arquitectura-hexagonal
**Template:** API REST con arquitectura hexagonal en Kotlin
- Spring Boot 3.3.2 + Kotlin 1.9.24 + Maven
- Domain puro (data classes)
- MapStruct 1.5.5 para Domain/DTO/JPA mapping
- Ports & Adapters pattern
- 11 features planificadas
- Docker multi-stage

### Python

#### 🐍 harness-python-flask
**Template:** Flask REST API con arquitectura tradicional
- Flask 3.0 + Python 3.11+
- SQLAlchemy ORM + Marshmallow schemas
- 6 features planificadas
- Docker multi-stage (python:3.11-slim → python:3.11-alpine)

#### 🐍 harness-python-fastapi
**Template:** FastAPI async REST API
- FastAPI 0.109 + Python 3.11+
- SQLAlchemy async + Pydantic schemas
- 6 features planificadas
- Docker multi-stage (python:3.11-slim → python:3.11-alpine)

### Node.js

#### 🟢 harness-nodejs-express
**Template:** Express REST API con arquitectura tradicional
- Express 4 + Node.js 18+
- Knex.js (Query Builder) + PostgreSQL
- Validación con Joi + Logging con Winston
- 6 features planificadas
- Docker multi-stage (node:20-alpine → node:20-alpine)

### Go & Rust

#### 🔷 harness-go-arquitectura-tradicional
**Template:** Go REST API con Gin framework
- Go 1.21+ + Gin + GORM
- Zerolog logging + go-playground/validator
- 6 features planificadas
- Docker multi-stage (golang:1.21-alpine → alpine:latest)
- Binary final: ~20-30 MB

#### 🦀 harness-rust-arquitectura-tradicional
**Template:** Rust async REST API con Axum
- Rust 2021 Edition + Axum 0.7
- SQLx async + Tokio runtime + Tracing
- 6 features planificadas
- Docker multi-stage (rust:1.75-alpine → alpine:latest)
- Binary final: ~20-30 MB

---

## 🚀 Inicio Rápido

### Opción A: Clonar Solo un Template Específico (Recomendado)

Usa `git sparse-checkout` para descargar únicamente el template que necesitas:

```bash
# Ejemplo: Solo Java tradicional
git clone --filter=blob:none --sparse \
  https://github.com/oscarygutierrezg/harness-engineering-templates.git

cd harness-engineering-templates
git sparse-checkout set harness-java-spring-boot-arquitectura-tradicional

# Copiar template a tu proyecto
cp -r harness-java-spring-boot-arquitectura-tradicional ../mi-proyecto
cd ../mi-proyecto

# Limpiar referencia al monorepo
rm -rf .git
git init

# Parametrizar
./template-init.sh
```

**Templates disponibles para sparse-checkout:**
- `harness-java-spring-boot-arquitectura-tradicional`
- `harness-java-spring-boot-arquitectura-hexagonal`
- `harness-kotlin-spring-boot-arquitectura-tradicional`
- `harness-kotlin-spring-boot-arquitectura-hexagonal`
- `harness-python-flask`
- `harness-python-fastapi`
- `harness-nodejs-express`
- `harness-go-arquitectura-tradicional`
- `harness-rust-arquitectura-tradicional`

### Opción B: Clonar Todo el Monorepo

Si quieres explorar varios templates o compararlos:

```bash
# Clonar monorepo completo
git clone https://github.com/oscarygutierrezg/harness-engineering-templates.git

# Copiar el template que necesites
cp -r harness-engineering-templates/harness-python-fastapi mi-proyecto
cd mi-proyecto

# Limpiar y parametrizar
rm -rf .git
git init
./template-init.sh
```

---

## 🏗️ Estructura Común

Cada template incluye:

```
📁 .claude/                    # Configuración multi-agente
  ├── settings.json           # Hooks y permisos
  └── agents/
      ├── leader.md           # Orquestador
      ├── implementer.md      # Implementador
      └── reviewer.md         # Revisor

📁 docs/
  ├── architecture.md        # Arquitectura del proyecto
  ├── conventions.md         # Convenciones de código y tests
  └── verification.md        # Cómo verificar

📁 progress/
  ├── current.md             # Estado actual
  └── history.md             # Historial

📁 src/
  ├── main/(java|kotlin)/    # Código fuente
  │   └── com/example/notes/
  │       ├── (tradicional)
  │       │   ├── model/            # Entities con @Entity
  │       │   ├── repository/       # Spring Data JPA
  │       │   ├── service/          # Business logic
  │       │   ├── controller/       # REST endpoints
  │       │   └── exception/        # Exception handling
  │       ├── (hexagonal)
  │       │   ├── domain/           # Domain puro
  │       │   │   ├── model/        # POJOs/data classes
  │       │   │   ├── port/in/      # Use cases
  │       │   │   └── port/out/     # Repository ports
  │       │   ├── application/      # Use case implementations
  │       │   └── infrastructure/   # Adapters
  │       │       ├── adapter/in/rest/        # Controllers
  │       │       ├── adapter/out/persistence/ # JPA
  │       │       └── config/       # Spring config
  └── test/(java|kotlin)/    # Tests
      ├── unit/              # Tests unitarios (sin Spring)
      ├── integration/       # Tests de integración (@DataJpaTest)
      └── functional/        # Tests E2E (@SpringBootTest)

📄 AGENTS.md                  # Guía para agentes IA
📄 CHECKPOINTS.md             # Criterios de calidad
📄 CLAUDE.md                  # Instrucciones para Claude
📄 feature_list.json          # Lista de features
📄 init.sh                    # Script de verificación
📄 template-init.sh           # Script de parametrización ⚡
📄 template-reset.sh          # Reset a estado original
📄 TEMPLATE.md                # Guía de uso como template
📄 Dockerfile                 # Multi-stage build
📄 .dockerignore              # Exclusiones Docker
📄 DOCKER.md                  # Documentación Docker
```

---

## 📝 Después de Copiar un Template

```bash
# 1. Parametrizar (reemplaza placeholders)
./template-init.sh

# 2. Verificar instalación
./init.sh

# 3. Comenzar desarrollo según stack
```

**Spring Boot:**
```bash
mvn clean install
mvn spring-boot:run
```

**Python:**
```bash
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python src/main.py
```

**Node.js:**
```bash
npm install
npm run migrate
npm start
```

**Go:**
```bash
go mod download
go run .
```

**Rust:**
```bash
cargo build
cargo run
```

---

## 🎯 Feature-Driven Development

Cada template incluye `feature_list.json` con features predefinidas:

### Spring Boot Tradicional (6 features)
1. **domain_model** - Modelo de dominio con JPA
2. **repository_layer** - Repositorio con Spring Data JPA
3. **service_layer** - Servicio con lógica de negocio
4. **rest_controller** - Endpoints REST CRUD
5. **exception_handling** - Manejo global de excepciones
6. **search_endpoint** - Endpoint de búsqueda

### Spring Boot Hexagonal (11 features)
1. **domain_model** - Domain puro (sin @Entity)
2. **domain_ports** - Use cases (in) y Repository port (out)
3. **domain_exceptions** - Excepciones de dominio
4. **application_service** - Service implementa use cases
5. **infrastructure_jpa_entities** - JPA entities con mappers
6. **infrastructure_repository_adapter** - Adapter implementa port
7. **infrastructure_rest_controller** - Controller inyecta use cases
8. **infrastructure_exception_handler** - @ControllerAdvice

### Node.js Express (6 features)
1. **express_app_base** - Aplicación Express base con health check
2. **database_setup** - Knex + PostgreSQL + migraciones
3. **crud_endpoints** - Endpoints REST CRUD
4. **error_handling** - Manejo centralizado de errores
5. **validation** - Validación con Joi
6. **logging** - Logging estructurado con Winston

---

## 🏛️ Comparación de Arquitecturas

### Tradicional vs Hexagonal (Spring Boot)

| Aspecto | Tradicional | Hexagonal |
|---------|------------|-----------|
| **Estructura** | Capas horizontales | Dominio central + Adapters |
| **Domain Model** | @Entity con JPA | POJO/data class puro |
| **Repository** | Spring Data JPA directamente | Port (interface) + Adapter |
| **Service** | Inyecta Repository | Inyecta Repository Port |
| **Controller** | Inyecta Service | Inyecta Use Cases |
| **Dependencies** | Capa superior → inferior | Infraestructura → Domain |
| **Mappers (MapStruct)** | 1 tipo: Entity ↔ DTO | 2 tipos: Domain ↔ DTO, Domain ↔ JPA |
| **Testabilidad** | Moderada | Alta (domain sin frameworks) |
| **Complejidad** | Baja (6 features) | Media-Alta (11 features) |
| **Casos de uso** | Apps pequeñas/medianas | Apps enterprise/complejas |

### Comparación de Lenguajes/Frameworks

| Template | Tipo | Async | Build Time | Binary Size | Memoria |
|----------|------|-------|------------|-------------|---------|
| Java Spring Boot | JVM | Thread pools | ~30-60s | ~50-70 MB (JAR) | ~100-300 MB |
| Kotlin Spring Boot | JVM | Coroutines | ~30-60s | ~50-70 MB (JAR) | ~100-300 MB |
| Flask | Interpreted | Sync (WSGI) | N/A | N/A | ~50-100 MB |
| FastAPI | Interpreted | Native async | N/A | N/A | ~50-100 MB |
| Node.js + Express | Interpreted | Event loop (async) | N/A | N/A | ~50-100 MB |
| Go + Gin | Compiled | Goroutines | ~5-10s | ~15-30 MB | ~10-50 MB |
| Rust + Axum | Compiled | Tokio (async) | ~60-120s | ~5-15 MB | ~5-20 MB |

---

## 🔧 Sistema Agéntico

Cada template incluye un sistema multi-agente para desarrollo guiado por IA:

### Agentes disponibles

- **Leader** (`.claude/agents/leader.md`): Orquestador, planificación, coordinación
- **Implementer** (`.claude/agents/implementer.md`): Implementación de código
- **Reviewer** (`.claude/agents/reviewer.md`): Revisión de calidad

### Archivos de control

- `AGENTS.md`: Guía para agentes IA
- `CLAUDE.md`: Instrucciones específicas para Claude
- `CHECKPOINTS.md`: Criterios de calidad y verificación
- `feature_list.json`: Features pendientes/completadas
- `progress/current.md`: Estado actual de desarrollo
- `progress/history.md`: Historial de cambios

### Workflow típico

1. **Leader** lee `feature_list.json` y `progress/current.md`
2. **Leader** planifica la siguiente feature
3. **Implementer** escribe el código
4. **Reviewer** verifica calidad y tests
5. **Leader** actualiza `progress/` y marca feature como completada

---

## 🐳 Docker

Todos los templates incluyen soporte Docker optimizado:

### Características

✅ **Multi-stage builds** (builder + runtime)  
✅ **Imágenes Alpine** (tamaño mínimo)  
✅ **Health checks** integrados  
✅ **Layer caching** optimizado  
✅ **Documentación** completa en DOCKER.md  

### Tamaños aproximados

| Template | Builder | Runtime | Total |
|----------|---------|---------|-------|
| Java/Kotlin Spring Boot | ~600 MB | ~200 MB | ~200 MB |
| Python Flask/FastAPI | ~400 MB | ~100 MB | ~100 MB |
| Node.js + Express | ~200 MB | ~120-180 MB | ~150 MB |
| Go + Gin | ~300 MB | ~15 MB | ~20-30 MB ⚡ |
| Rust + Axum | ~1.5 GB | ~10 MB | ~20-30 MB ⚡ |

---

## 📚 MapStruct en Spring Boot

Los templates Spring Boot usan **MapStruct 1.5.5** para mapeo compile-time:

### Tradicional
- **1 tipo de mapper**: `Entity ↔ DTO`
- **Ubicación**: `mapper/`
- **Ejemplo**: `NoteMapper` convierte `Note` (JPA) ↔ `NoteDTO`

### Hexagonal
- **2 tipos de mappers**:
  1. **REST mapper**: `Domain ↔ DTO`
  2. **JPA mapper**: `Domain ↔ JPA Entity`
- **Propósito**: Domain puro sin anotaciones de frameworks

---

## 📋 Placeholders

Cada template usa placeholders que se reemplazan con `template-init.sh`:

| Template | Placeholders |
|----------|--------------|
| Spring Boot | `{{PROJECT_NAME}}`, `{{GROUP_ID}}`, `{{ARTIFACT_ID}}`, `{{PACKAGE_NAME}}`, `{{MAIN_CLASS}}` |
| Python | `{{PROJECT_NAME}}`, `{{PACKAGE_NAME}}` |
| Node.js | `{{PROJECT_NAME}}`, `{{PACKAGE_NAME}}` |
| Go | `{{PROJECT_NAME}}`, `{{MODULE_NAME}}` |
| Rust | `{{PROJECT_NAME}}`, `{{PACKAGE_NAME}}` |

---

## 🤝 Contribuir

1. Fork este repositorio
2. Crea un branch: `git checkout -b feature/nuevo-template`
3. Commit: `git commit -am 'Add nuevo template'`
4. Push: `git push origin feature/nuevo-template`
5. Abre un Pull Request

---

## 📄 Licencia

MIT License - ver archivo LICENSE para detalles.

---

## 🔗 Links Útiles

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [MapStruct Documentation](https://mapstruct.org/)
- [Flask Documentation](https://flask.palletsprojects.com/)
- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [Express Documentation](https://expressjs.com/)
- [Knex.js Documentation](https://knexjs.org/)
- [Gin Framework](https://gin-gonic.com/)
- [Axum Framework](https://github.com/tokio-rs/axum)

---

**💡 Tip:** Mantén una copia del monorepo original para crear múltiples proyectos desde diferentes templates.dvice
9. **infrastructure_config** - Configuración Spring
10. **search_endpoint** - Búsqueda con keyword
11. **functional_tests** - Tests E2E completos

## Comparación de Arquitecturas

### Arquitectura Tradicional vs Hexagonal

| Aspecto | Tradicional | Hexagonal |
|---------|------------|-----------|
| **Estructura** | Capas horizontales | Dominio central + Adapters |
| **Domain Model** | @Entity con JPA | POJO/data class puro |
| **Repository** | Spring Data JPA directamente | Port (interface) + Adapter |
| **Service** | Inyecta Repository | Inyecta Repository Port |
| **Controller** | Inyecta Service | Inyecta Use Cases |
| **Dependencies** | Capa superior → inferior | Infraestructura → Domain |
| **Mappers (MapStruct)** | 1 tipo: Entity ↔ DTO | 2 tipos: Domain ↔ DTO, Domain ↔ JPA |
| **Testabilidad** | Moderada | Alta (domain sin frameworks) |
| **Complejidad** | Baja (6 features) | Media-Alta (11 features) |
| **Casos de uso** | Apps pequeñas/medianas | Apps enterprise/complejas |

## MapStruct en los Proyectos

Todos los proyectos Spring Boot usan **MapStruct 1.5.5** para mapeo automático:

### Arquitectura Tradicional
- **1 tipo de mapper**: `Entity ↔ DTO`
- **Ubicación**: `mapper/` (junto a controllers/services)
- **Propósito**: Separar JPA entities de la API REST
- **Ejemplo**: `NoteMapper` convierte `Note` (JPA entity) ↔ `NoteDTO`

### Arquitectura Hexagonal
- **2 tipos de mappers**:
  1. **REST mapper** (`infrastructure/adapter/in/rest/mapper/`): `Domain ↔ DTO`
  2. **JPA mapper** (`infrastructure/adapter/out/persistence/mapper/`): `Domain ↔ JPA Entity`
- **Propósito**: Mantener domain puro sin anotaciones de frameworks
- **Ejemplo**: 
  - `NoteDtoMapper`: `Note` (domain) ↔ `NoteRequest/NoteResponse`
  - `NoteJpaMapper`: `Note` (domain) ↔ `NoteJpaEntity`

**Beneficios**:
- ✅ Código generado en compile-time (sin reflexión)
- ✅ Type-safe
- ✅ Sin boilerplate manual de conversión
- ✅ Performance óptimo

## Diferencias Clave: Java vs Kotlin

| Aspecto | Java | Kotlin |
|---------|------|--------|
| **Clases** | Classes tradicionales | Data classes |
| **Null Safety** | Optional<T> | Tipos nullable (?) |
| **Sintaxis** | Verbosa | Concisa e idiomática |
| **Main** | static void main | fun main |
| **Config Maven** | Compilador Java | Compilador Kotlin + plugins |
| **Tests** | JUnit + Mockito | JUnit + MockK |
| **Test naming** | givenX_whenY_thenZ | `` `given X, when Y, then Z` `` |

## Verificación

### Proyectos Tradicionales
✅ **harness-java-spring-boot-arquitectura-tradicional**
- Compilación exitosa
- Tests pasan
- 6 features implementadas

✅ **harness-kotlin-spring-boot-arquitectura-tradicional**
- Compilación exitosa
- Tests pasan
- 6 features implementadas

### Proyectos Hexagonales
✅ **harness-java-spring-boot-arquitectura-hexagonal**
- Compilación exitosa (16 archivos fuente)
- Tests básicos pasan
- Estructura completa implementada
- Documentación completa con tests AAA + Gherkin

✅ **harness-kotlin-spring-boot-arquitectura-hexagonal**
- Compilación exitosa
- Base completa lista
- Documentación completa con tests AAA + Gherkin
- Pendiente: implementar 11 features según feature_list.json

## Convenciones de Tests

Todos los proyectos siguen convenciones estrictas de tests:

### Tipos de Tests
1. **Unit Tests** (`test/unit/`) - Sin Spring context, con mocks (Mockito/MockK), < 100ms
2. **Integration Tests** (`test/integration/`) - Con @DataJpaTest o @WebMvcTest, 100-500ms
3. **Functional Tests** (`test/functional/`) - Con @SpringBootTest, E2E completo, 500ms-2s

### Nomenclatura: Lenguaje Gherkin
- **Java**: `givenX_whenY_thenZ()` (camelCase)
- **Kotlin**: `` `given X, when Y, then Z` `` (backticks con espacios)

**Ejemplo**:
```java
// Java
@Test
void givenValidNote_whenSave_thenReturnSavedNote() { }
```

```kotlin
// Kotlin
@Test
fun `given valid note, when save, then return saved note`() { }
```

### Estructura: Patrón AAA (Arrange, Act, Assert)
Cada test se divide en tres bloques:

```kotlin
@Test
fun `given valid data, when action, then result`() {
    // Arrange - Preparar datos y mocks
    val note = Note(...)
    
    // Act - Ejecutar acción
    val result = service.save(note)
    
    // Assert - Verificar resultados
    result shouldNotBe null
}
```

### Testcontainers
- Los tests de integración y funcionales usan **PostgreSQL en Docker** (no H2)
- Ambiente más cercano a producción
- **Requiere Docker corriendo**

## Próximos Pasos

### Para harness-kotlin-spring-boot-arquitectura-hexagonal
1. Implementar domain layer (features 1-3)
2. Implementar application layer (feature 4)
3. Implementar infrastructure layer (features 5-9)
4. Implementar búsqueda y tests E2E (features 10-11)
5. Ejecutar `mvn test` para validar

### Comandos Útiles
```bash
# Compilar
mvn clean compile

# Ejecutar tests
mvn test

# Tests de un tipo específico
mvn test -Dtest="**/*Test.java"          # Solo unit tests
mvn test -Dtest="**/*IntegrationTest*"   # Solo integration tests
mvn test -Dtest="**/*FunctionalTest*"    # Solo functional tests

# Ejecutar aplicación
mvn spring-boot:run

# Ver H2 console (tradicional)
# http://localhost:8080/h2-console
```

## Recursos

- [Spring Boot Documentation](https://docs.spring.io/spring-boot/docs/current/reference/html/)
- [Hexagonal Architecture](https://alistair.cockburn.us/hexagonal-architecture/)
- [Kotlin Spring Boot Guide](https://spring.io/guides/tutorials/spring-boot-kotlin/)
- [Testcontainers](https://testcontainers.com/)

---

**Harness Engineering** - Proyectos base para desarrollo ágil con IA
- ✅ Scripts init.sh funcionan correctamente

## Próximos Pasos

Para empezar a trabajar en features:

1. Abre un proyecto en VS Code o tu IDE
2. Claude actuará como **leader** (orquestador)
3. Lanza subagentes **implementer** para codificar
4. Lanza subagentes **reviewer** para validar
5. Las features se marcan como `done` una vez revisadas

Ver `AGENTS.md` en cada proyecto para más detalles.
