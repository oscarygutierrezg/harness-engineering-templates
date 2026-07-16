# Notes API - Kotlin + Spring Boot + Arquitectura Hexagonal

API REST para gestión de notas, construida con **Spring Boot 3.3**, **Kotlin 1.9.24**, **MapStruct** y **Arquitectura Hexagonal** (Ports & Adapters).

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
│  │ (Data Class) │    │  Business Rules         │   │
│  └──────────────┘    └─────────────────────────┘   │
└─────────────────────────────────────────────────────┘
```

## 🎯 Features de Kotlin + Hexagonal

Este proyecto combina:

### Kotlin idiomático
- **Data classes** para modelos de dominio
- **Null-safety** (`?`, `?.`, `?:`)
- **Expresiones** sobre statements
- **String templates**
- **Extension functions**
- **Smart casts**

### Arquitectura hexagonal
- **Domain puro**: Sin Spring, sin JPA
- **Ports**: Interfaces de use cases y repositories
- **Adapters**: Implementaciones en infrastructure
- **Inversión de dependencias**: Domain define contratos

Ver `docs/architecture.md` para detalles completos.

## 🤖 Harness Engineering

Este repo está configurado para trabajo multi-agente:

- **Leader**: Orquesta y divide tareas
- **Implementer**: Escribe código Kotlin idiomático + tests
- **Reviewer**: Valida cambios

### Workflow

1. Claude líder lee `feature_list.json`
2. Lanza subagente implementer para feature pendiente
3. Implementer escribe código respetando arquitectura hexagonal
4. Lanza subagente reviewer para validación
5. Si aprueba → feature marcada como `done`

Ver `AGENTS.md` para detalles completos.

## 📚 Documentación

- `AGENTS.md` - Guía para agentes de IA
- `docs/architecture.md` - Arquitectura hexagonal con Kotlin
- `docs/conventions.md` - Convenciones de código Kotlin
- `docs/verification.md` - Cómo verificar cambios
- `CHECKPOINTS.md` - Criterios de calidad
- `feature_list.json` - Lista de features

## 🧪 Tests

```bash
mvn test
```

Los tests cubren todas las capas en Kotlin:
- **Unit tests**: Domain y use cases (sin Spring)
- **Integration tests**: Adapters con contexto mínimo
- **Functional tests**: End-to-end completo

## 📝 Progreso

Ver `feature_list.json` para estado de features:
- `pending`: por hacer
- `in_progress`: en desarrollo
- `done`: completada
