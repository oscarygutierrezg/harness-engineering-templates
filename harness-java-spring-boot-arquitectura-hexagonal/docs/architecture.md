# Arquitectura Hexagonal (Ports & Adapters)

## Visión general

Este proyecto implementa una **API REST de notas** usando **Arquitectura Hexagonal** (también conocida como Ports & Adapters), construida con **Spring Boot 3.3** y **Java 21**.

La arquitectura hexagonal separa el código en tres capas principales:

```
┌──────────────────────────────────────────────┐
│           Infrastructure Layer                │
│  (Adapters - Framework & Technology)         │
│                                               │
│  REST API (Input)    JPA Repos (Output)      │
│  DTOs + Mappers      JPA + Mappers           │
│  Controllers         Database Adapters        │
└────────────┬─────────────────┬────────────────┘
             │                 │
     Driving Ports      Driven Ports
             │                 │
┌────────────┴─────────────────┴────────────────┐
│          Application Layer                    │
│       (Use Cases - Orchestration)             │
│                                               │
│  CreateNoteUseCase, FindNoteUseCase, etc.    │
└────────────────────┬──────────────────────────┘
                     │
┌────────────────────┴──────────────────────────┐
│            Domain Layer                       │
│    (Business Logic - Pure Java)               │
│                                               │
│  Note (Entity)    Business Rules              │
└───────────────────────────────────────────────┘
```

## Principios fundamentales

### 1. Dependencias hacia adentro
- **Infrastructure** depende de **Application**
- **Application** depende de **Domain**
- **Domain** NO depende de nada (sin Spring, sin JPA)

### 2. Ports & Adapters
- **Ports**: Interfaces que definen contratos (in/out)
- **Adapters**: Implementaciones concretas (REST, JPA, CLI, etc.)

### 3. Inversión de dependencias
- El dominio define las interfaces (ports)
- La infraestructura implementa esas interfaces

## Estructura del proyecto

```
src/main/java/com/example/notes/
├── domain/
│   ├── model/
│   │   └── Note.java              # Entidad de dominio (POJO puro)
│   ├── port/
│   │   ├── in/                    # Driving ports (casos de uso)
│   │   │   ├── CreateNoteUseCase.java
│   │   │   ├── FindNoteUseCase.java
│   │   │   ├── UpdateNoteUseCase.java
│   │   │   ├── DeleteNoteUseCase.java
│   │   │   └── SearchNoteUseCase.java
│   │   └── out/                   # Driven ports (persistencia)
│   │       └── NoteRepository.java
│   └── exception/
│       └── NoteNotFoundException.java
├── application/
│   └── service/
│       └── NoteService.java       # Implementa use cases, usa repository
└── infrastructure/
    ├── adapter/
    │   ├── in/
    │   │   └── rest/
    │   │       ├── dto/           # Request/Response DTOs
    │   │       │   ├── NoteRequest.java
    │   │       │   └── NoteResponse.java
    │   │       ├── mapper/        # MapStruct: Domain ↔ DTO
    │   │       │   └── NoteDtoMapper.java
    │   │       ├── controller/
    │   │       │   └── NoteController.java        # REST adapter
    │   │       └── exception/
    │   │           └── GlobalExceptionHandler.java
    │   └── out/
    │       └── persistence/
    │           ├── entity/
    │           │   └── NoteJpaEntity.java         # JPA entity
    │           ├── mapper/        # MapStruct: Domain ↔ JPA
    │           │   └── NoteJpaMapper.java
    │           ├── repository/
    │           │   └── NoteJpaRepository.java     # Spring Data
    │           └── NoteRepositoryAdapter.java # Implementa port
    └── config/
        └── BeanConfiguration.java             # Wire everything
```

## Capas detalladas

### Domain Layer (Centro del hexágono)

**Paquete**: `com.example.notes.domain`

#### Características:
- **Sin dependencias externas**: No Spring, no JPA, solo Java puro
- **Independiente de frameworks**: Lógica de negocio pura
- **Fácil de testear**: Unit tests sin contexto Spring

#### Componentes:

**1. Model** (`domain.model`)
```java
// POJO puro, sin @Entity
public class Note {
    private Long id;
    private String title;
    private String body;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // Lógica de negocio si aplica
}
```

**2. Driving Ports** (`domain.port.in`)
```java
// Interfaces de casos de uso
public interface CreateNoteUseCase {
    Note createNote(String title, String body);
}
```

**3. Driven Ports** (`domain.port.out`)
```java
// Interfaces para persistencia
public interface NoteRepository {
    Note save(Note note);
    Optional<Note> findById(Long id);
    List<Note> findAll();
    void deleteById(Long id);
    List<Note> searchByKeyword(String keyword);
}
```

### Application Layer (Casos de uso)

**Paquete**: `com.example.notes.application`

#### Características:
- Implementa los **driving ports** (use cases)
- Usa los **driven ports** (repository)
- Contiene lógica de orquestación
- Puede usar anotaciones Spring (`@Service`)

#### Ejemplo:
```java
@Service
public class NoteService implements CreateNoteUseCase, FindNoteUseCase {
    
    private final NoteRepository noteRepository; // driven port
    
    public NoteService(NoteRepository noteRepository) {
        this.noteRepository = noteRepository;
    }
    
    @Override
    public Note createNote(String title, String body) {
        Note note = new Note(null, title, body, LocalDateTime.now(), null);
        return noteRepository.save(note);
    }
    
    @Override
    public Optional<Note> findById(Long id) {
        return noteRepository.findById(id);
    }
}
```

### Infrastructure Layer (Adaptadores)

**Paquete**: `com.example.notes.infrastructure`

#### Input Adapters (Driving - `adapter.in`)

**REST Adapter** (`adapter.in.rest`)

1. **DTOs** (`dto/`):
```java
public record NoteRequest(String title, String body) {}
public record NoteResponse(Long id, String title, String body, LocalDateTime createdAt) {}
```

2. **Mapper** (`mapper/`):
```java
@Mapper(componentModel = "spring")
public interface NoteDtoMapper {
    NoteResponse toResponse(Note domain);
    Note toDomain(NoteRequest request);
    List<NoteResponse> toResponseList(List<Note> domains);
}
```

3. **Controller** (`controller/`):
```java
@RestController
@RequestMapping("/api/notes")
public class NoteController {
    
    private final CreateNoteUseCase createNoteUseCase;
    private final FindNoteUseCase findNoteUseCase;
    private final NoteDtoMapper mapper;
    
    @PostMapping
    public ResponseEntity<NoteResponse> create(@RequestBody NoteRequest request) {
        Note domain = mapper.toDomain(request);
        Note created = createNoteUseCase.createNote(domain.getTitle(), domain.getBody());
        return ResponseEntity.ok(mapper.toResponse(created));
    }
}
```

#### Output Adapters (Driven - `adapter.out`)

**JPA Adapter** (`adapter.out.persistence`)

1. **JPA Entity** (`entity/`):
```java
@Entity
@Table(name = "notes")
public class NoteJpaEntity {
    @Id @GeneratedValue
    private Long id;
    private String title;
    private String body;
    // NO mapping methods - usar MapStruct
}
```

2. **Spring Data Repository**:
```java
2. **Spring Data Repository** (`repository/`):
```java
public interface NoteJpaRepository extends JpaRepository<NoteJpaEntity, Long> {
    List<NoteJpaEntity> findByTitleContainingIgnoreCase(String keyword);
}
```

3. **Mapper** (`mapper/`):
```java
@Mapper(componentModel = "spring")
public interface NoteJpaMapper {
    NoteJpaEntity toJpaEntity(Note domain);
    Note toDomain(NoteJpaEntity entity);
    List<Note> toDomainList(List<NoteJpaEntity> entities);
}
```

4. **Adapter** (`adapter/` - implementa port):
```java
@Component
public class NoteRepositoryAdapter implements NoteRepository {
    
    private final NoteJpaRepository jpaRepository;
    private final NoteJpaMapper mapper;
    
    public NoteRepositoryAdapter(NoteJpaRepository jpaRepository, NoteJpaMapper mapper) {
        this.jpaRepository = jpaRepository;
        this.mapper = mapper;
    }
    
    @Override
    public Note save(Note note) {
        NoteJpaEntity entity = mapper.toJpaEntity(note);
        NoteJpaEntity saved = jpaRepository.save(entity);
        return mapper.toDomain(saved);
    }
    
    // Implementa otros métodos...
}
```

## Flujo de datos (con MapStruct)

```
HTTP Request (JSON)
    ↓
NoteController (REST Adapter)
    ↓ NoteDtoMapper.toDomain()
Domain Model (Note)
    ↓
CreateNoteUseCase (Interface in Domain)
    ↓
NoteService (Application - implements use case)
    ↓
NoteRepository (Interface in Domain)
    ↓
NoteRepositoryAdapter (Infrastructure - implements port)
    ↓
NoteJpaRepository (Spring Data)
    ↓
H2 Database
```

## Ventajas de esta arquitectura

1. **Testability**: Domain y Application se testean sin Spring
2. **Flexibilidad**: Cambiar de JPA a MongoDB solo afecta Infrastructure
3. **Mantenibilidad**: Lógica de negocio aislada de frameworks
4. **SOLID**: Inversión de dependencias, Single Responsibility
5. **Clean Architecture**: Arquitectura limpia y desacoplada

## Reglas estrictas

1. **Domain NO importa nada de Infrastructure o Application**
2. **Domain solo define interfaces (ports), no implementaciones**
3. **Application implementa use cases usando domain ports**
4. **Infrastructure implementa adapters y configura Spring**
5. **Mappers convierten entre domain models y JPA entities**
6. **Use cases son interfaces simples con métodos específicos**
7. **No lógica de negocio en Controllers o Adapters**

## Testing strategy

- **Unit tests**: Domain (sin Spring)
- **Integration tests**: Adapters con `@DataJpaTest` o `@WebMvcTest`
- **Functional tests**: End-to-end con `@SpringBootTest`
