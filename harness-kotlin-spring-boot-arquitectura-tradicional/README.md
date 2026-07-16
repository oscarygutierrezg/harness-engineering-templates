# Notes API - Kotlin + Spring Boot

API REST para gestión de notas, construida con **Spring Boot 3.3**, **Kotlin 1.9.24** y **MapStruct** para mapeo Entity/DTO.

Este proyecto sirve como ejemplo didáctico de **Harness Engineering**: un enfoque
de desarrollo multi-agente donde Claude Code actúa como orquestador que delega
implementación y revisión a subagentes especializados.

## 🚀 Quick Start

### Requisitos
- Java 21
- Maven 3.9+

### Ejecución

```bash
# Verificar entorno
./init.sh

# Compilar
mvn clean compile

# Ejecutar tests
mvn test

# Iniciar aplicación
mvn spring-boot:run
```

La API estará disponible en `http://localhost:8080/api/notes`.

## 📋 Endpoints

| Método | Ruta | Descripción |
|--------|------|-------------|
| GET | `/api/notes` | Lista todas las notas |
| POST | `/api/notes` | Crea una nueva nota |
| GET | `/api/notes/{id}` | Obtiene nota por ID |
| PUT | `/api/notes/{id}` | Actualiza una nota |
| DELETE | `/api/notes/{id}` | Elimina una nota |
| GET | `/api/notes/search?q=keyword` | Busca notas por título o contenido |

## 🏗️ Arquitectura

```
Controller → Service → Repository → H2 Database
```

- **Model**: Data classes con anotaciones JPA
- **Repository**: Spring Data JPA
- **Service**: Lógica de negocio en Kotlin idiomático
- **Controller**: Endpoints REST
- **Exception**: Manejo global de errores

## 🎯 Features de Kotlin

Este proyecto aprovecha características idiomáticas de Kotlin:

- **Data classes** para modelos
- **Null-safety** (`?`, `?.`, `?:`, `let`)
- **Expresiones** sobre statements
- **String templates**
- **Trailing commas** en listas
- **Funciones de extensión**

## 🤖 Harness Engineering

Este repo está configurado para trabajo multi-agente:

- **Leader** (`.claude/agents/leader.md`): Orquesta y divide tareas
- **Implementer** (`.claude/agents/implementer.md`): Escribe código y tests
- **Reviewer** (`.claude/agents/reviewer.md`): Valida cambios

### Workflow

1. Claude líder lee `feature_list.json`
2. Lanza subagente implementer para feature pendiente
3. Implementer escribe código + tests en Kotlin idiomático
4. Lanza subagente reviewer para validación
5. Si aprueba → feature marcada como `done`

Ver `AGENTS.md` para detalles completos.

## 📚 Documentación

- `AGENTS.md` - Guía para agentes de IA
- `docs/architecture.md` - Arquitectura del proyecto
- `docs/conventions.md` - Convenciones de código Kotlin
- `docs/verification.md` - Cómo verificar cambios
- `CHECKPOINTS.md` - Criterios de calidad
- `feature_list.json` - Lista de features

## 🧪 Tests

```bash
mvn test
```

Los tests usan H2 in-memory y están escritos en Kotlin:
- Model tests
- Repository tests (`@DataJpaTest`)
- Service tests (`@SpringBootTest`)
- Controller tests (`@WebMvcTest`)

## 📝 Progreso

Ver `feature_list.json` para estado de features:
- `pending`: por hacer
- `in_progress`: en desarrollo
- `done`: completada
- `blocked`: bloqueada

## 🔧 Configuración

Base de datos H2 en memoria configurada en `application.properties`:

```properties
spring.datasource.url=jdbc:h2:mem:notesdb
spring.h2.console.enabled=true
```

Consola H2 disponible en `http://localhost:8080/h2-console`.
