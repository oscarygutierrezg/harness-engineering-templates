# Arquitectura

## Visión general

Este proyecto es una API REST construida con **Spring Boot 3.3** y **Java 21**.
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
- Entidades JPA que mapean a tablas de base de datos
- Anotaciones: `@Entity`, `@Id`, `@GeneratedValue`
- Solo lógica de dominio, sin dependencias de infraestructura

### 2. DTO (`com.example.notes.dto`)
- Data Transfer Objects expuestos en la API REST
- SIN anotaciones JPA (son POJOs puros o records)
- Representan el contrato de la API

### 3. Mapper (`com.example.notes.mapper`)
- Interfaces MapStruct para convertir Entity ↔ DTO
- Generación automática en compile-time
- Anotación: `@Mapper(componentModel = "spring")`

### 4. Repository (`com.example.notes.repository`)
- Interfaces que extienden `JpaRepository<T, ID>`
- Spring Data JPA genera las implementaciones automáticamente
- Solo métodos de acceso a datos, sin lógica de negocio

### 5. Service (`com.example.notes.service`)
- Clases anotadas con `@Service`
- Contiene la lógica de negocio
- Trabaja con Entities internamente
- Usa Mapper para convertir a/desde DTOs
- Puede lanzar excepciones de dominio (e.g., `NoteNotFoundException`)

### 6. Controller (`com.example.notes.controller`)
- Clases anotadas con `@RestController`
- Expone endpoints HTTP (GET, POST, PUT, DELETE)
- Recibe y devuelve DTOs (nunca Entities)
- Devuelve `ResponseEntity<T>` con status codes apropiados
- NO contiene lógica de negocio, solo orquestación

### 7. Exception (`com.example.notes.exception`)
- Excepciones custom del dominio
- `@ControllerAdvice` para manejo global de errores
Controllers trabajan solo con DTOs**: nunca exponen Entities directamente
- **Mappers gestionan conversión Entity/DTO**: usar MapStruct, no conversión manual
- **Sin lógica de negocio en Controllers**: solo validación básica y delegación
- **Service es stateless**: no mantiene estado entre llamadas
- **Service trabaja con Entities internamente**: conversión a DTO al final

- **Sin lógica de negocio en Controllers**: solo validación básica y delegación
- **Service es stateless**: no mantiene estado entre llamadas
- **Repository solo accede a datos**: sin transformaciones complejas
- **Excepciones checked solo para errores recuperables**
- **Usa Optional<T> para valores opcionales** en Service
