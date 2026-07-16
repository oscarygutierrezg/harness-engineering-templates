# Notes API - Java + Spring Boot + Arquitectura Hexagonal

API REST para gestión de notas, construida con **Spring Boot 3.3**, **Java 21**, **MapStruct** y **Arquitectura Hexagonal** (Ports & Adapters).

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

## 🏗️ Arquitectura Hexagonal

```
┌─────────────────────────────────────────────────────┐
│                   Infrastructure                     │
│  ┌──────────────┐              ┌─────────────────┐  │
│  │ REST Adapter │              │  JPA Adapter    │  │
│  │ (Controller) │              │ (Repository)    │  │
│  └──────┬───────┘              └────────┬────────┘  │
│         │                               │           │
│         │  Driving (Input)              │ Driven    │
│         │  Port                         │ (Output)  │
│         │                               │ Port      │
└─────────┼───────────────────────────────┼───────────┘
          │                               │
          ▼                               ▼
┌─────────────────────────────────────────────────────┐
│                  Application Layer                   │
│         (Use Cases - Business Logic)                 │
│  ┌───────────────────────────────────────────────┐  │
│  │  CreateNoteUseCase, FindNoteUseCase, etc.    │  │
│  └───────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────┐
│                   Domain Layer                       │
│  ┌──────────────┐    ┌─────────────────────────┐   │
│  │    Note      │    │  Domain Services        │   │
│  │   (Entity)   │    │  Business Rules         │   │
│  └──────────────┘    └─────────────────────────┘   │
└─────────────────────────────────────────────────────┘
```

### Capas

1. **Domain** (Núcleo): Entidades, value objects, reglas de negocio puras
2. **Application**: Casos de uso (orquestación de lógica de negocio)
3. **Infrastructure**: Adaptadores REST, JPA, configuración Spring

Ver `docs/architecture.md` para detalles completos.

## 🤖 Harness Engineering

Este repo está configurado para trabajo multi-agente:

- **Leader** (`.claude/agents/leader.md`): Orquesta y divide tareas
- **Implementer** (`.claude/agents/implementer.md`): Escribe código y tests
- **Reviewer** (`.claude/agents/reviewer.md`): Valida cambios

### Workflow

1. Claude líder lee `feature_list.json`
2. Lanza subagente implementer para feature pendiente
3. Implementer escribe código + tests
4. Lanza subagente reviewer para validación
5. Si aprueba → feature marcada como `done`

Ver `AGENTS.md` para detalles completos.

## 📚 Documentación

- `AGENTS.md` - Guía para agentes de IA
- `docs/architecture.md` - Arquitectura hexagonal del proyecto
- `docs/conventions.md` - Convenciones de código
- `docs/verification.md` - Cómo verificar cambios
- `CHECKPOINTS.md` - Criterios de calidad
- `feature_list.json` - Lista de features

## 🧪 Tests

```bash
mvn test
```

Los tests cubren todas las capas:
- **Unit tests**: Domain entities y use cases
- **Integration tests**: Adaptadores con @DataJpaTest
- **Functional tests**: End-to-end con @SpringBootTest

## 📝 Progreso

Ver `feature_list.json` para estado de features:
- `pending`: por hacer
- `in_progress`: en desarrollo
- `done`: completada
