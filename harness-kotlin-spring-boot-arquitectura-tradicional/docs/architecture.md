# Arquitectura

## Visión general

Este proyecto es una API REST construida con **Spring Boot 3.3** y **Kotlin**.
Sigue una arquitectura en capas estándar:

```
Controller → Service → Repository → Database (H2)
     ↓          ↓
    DTO      Entity
     ↕
  Mapper (MapStruct)
```

## Capas

### 1. Model (`com.example.notes.model`)
- Data classes con anotaciones JPA
- Uso de null-safety de Kotlin (`?`, `!!`, `?:`)
- Anotaciones: `@Entity`, `@Id`, `@GeneratedValue`

### 2. DTO (`com.example.notes.dto`)
- Data classes expuestas en la API REST
- SIN anotaciones JPA (son POJOs puros)
- Representan el contrato de la API

### 3. Mapper (`com.example.notes.mapper`)
- Interfaces MapStruct para convertir Entity ↔ DTO
- Generación automática en compile-time
- Anotación: `@Mapper(componentModel = "spring")`

### 4. Repository (`com.example.notes.repository`)
- Interfaces que extienden `JpaRepository<T, ID>`
- Spring Data JPA genera implementaciones automáticamente
- Solo métodos de acceso a datos

### 5. Service (`com.example.notes.service`)
- Classes anotadas con `@Service`
- Lógica de negocio escrita en estilo Kotlin idiomático
- Trabaja con Entities internamente
- Usa Mapper para convertir a/desde DTOs
- Uso de funciones de extensión donde sea apropiado
- Excepciones de dominio (e.g., `NoteNotFoundException`)

### 6. Controller (`com.example.notes.controller`)
- Classes anotadas con `@RestController`
- Endpoints HTTP (GET, POST, PUT, DELETE)
- Recibe y devuelve DTOs (nunca Entities)
- Uso de `ResponseEntity<T>` y status codes
- Estilo Kotlin idiomático (expresiones, when, etc.)

### 7. Exception (`com.example.notes.exception`)
- Excepciones custom
- `@ControllerAdvice` para manejo global

## Reglas Kotlin

- **Controllers trabajan solo con DTOs**: nunca exponen Entities directamente
- **Mappers gestionan conversión Entity/DTO**: usar MapStruct, no conversión manual
- **Usa data classes** para modelos simples y DTOs
- **Null-safety**: prefiere `?:` y `let` sobre `!!`
- **Funciones de una línea**: usa expresiones cuando sea posible
- **Inmutabilidad**: prefiere `val` sobre `var`
- **Service sin estado**: no mantener estado entre llamadas
- **Service trabaja con Entities internamente**: conversión a DTO al final
