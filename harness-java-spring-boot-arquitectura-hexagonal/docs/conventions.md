# Convenciones de código

## Nombres

- **Clases**: `PascalCase` (e.g., `NoteController`, `NoteService`, `Note`)
- **Métodos y variables**: `camelCase` (e.g., `findById`, `createdAt`)
- **Constantes**: `UPPER_SNAKE_CASE` (e.g., `MAX_TITLE_LENGTH`)
- **Paquetes**: `lowercase` (e.g., `com.example.notes.domain.model`)

## Estructura de archivos

```
src/
├── main/
│   ├── java/
│   │   └── com/example/notes/
│   │       ├── NotesApplication.java       # Main con @SpringBootApplication
│   │       ├── domain/                     # Dominio puro (sin Spring/JPA)
│   │       │   ├── model/                  # Entidades de dominio (POJOs)
│   │       │   ├── port/
│   │       │   │   ├── in/                 # Use cases (driving ports)
│   │       │   │   └── out/                # Repository ports (driven)
│   │       │   └── exception/              # Excepciones de dominio
│   │       ├── application/                # Casos de uso
│   │       │   └── service/                # Implementa use cases
│   │       └── infrastructure/             # Adaptadores
│   │           ├── adapter/
│   │           │   ├── in/rest/            # Controllers REST
│   │           │   │   ├── dto/            # DTOs (request/response)
│   │           │   │   ├── mapper/         # MapStruct mappers (Domain ↔ DTO)
│   │           │   │   └── controller/     # Controllers
│   │           │   └── out/persistence/    # JPA adapters
│   │           │       ├── entity/         # JPA entities
│   │           │       ├── mapper/         # MapStruct mappers (Domain ↔ JPA)
│   │           │       ├── repository/     # Spring Data repositories
│   │           │       └── adapter/        # Repository adapters
│   │           └── config/                 # Spring config
│   └── resources/
│       └── application.properties
└── test/
    └── java/
        ├── unit/                           # Tests unitarios (sin Spring)
        │   └── com/example/notes/
        │       ├── domain/model/
        │       ├── domain/exception/
        │       ├── application/service/
        │       └── infrastructure/adapter/*/mapper/
        ├── integration/                    # Tests de integración
        │   └── com/example/notes/
        │       └── infrastructure/adapter/out/persistence/
        └── functional/                     # Tests funcionales (E2E)
            └── com/example/notes/
```

## Nomenclatura específica de arquitectura hexagonal

### Domain Layer
- **Entities**: `Note`, `User` (sustantivos puros, sin @Entity)
- **Use cases**: `CreateNoteUseCase`, `FindNoteUseCase` (interfaces)
- **Repository ports**: `NoteRepository` (interfaz en domain, sin JPA)
- **Exceptions**: `NoteNotFoundException`, `InvalidNoteException`

### Application Layer
- **Services**: `NoteService` (implementa use cases)

### Infrastructure Layer
- **Controllers**: `NoteController` (adaptador REST)
- **DTOs**: `NoteRequest`, `NoteResponse` (request/response en REST)
- **Mappers**: `NoteDtoMapper` (Domain ↔ DTO), `NoteJpaMapper` (Domain ↔ JPA Entity)
- **JPA Entities**: `NoteJpaEntity` (sufijo para distinguir de domain)
- **JPA Repositories**: `NoteJpaRepository` (Spring Data)
- **Adapters**: `NoteRepositoryAdapter` (implementa port)
- **Config**: `BeanConfiguration`

## Mappers con MapStruct

En arquitectura hexagonal, se necesitan 2 tipos de mappers:

### 1. Mappers REST (Domain ↔ DTO)
- **Ubicación**: `infrastructure/adapter/in/rest/mapper/`
- **Propósito**: Convertir entre Domain model y DTOs REST
- **Naming**: `{Entity}DtoMapper` (e.g., `NoteDtoMapper`)

**Ejemplo**:
```java
@Mapper(componentModel = "spring")
public interface NoteDtoMapper {
    NoteResponse toResponse(Note domain);
    Note toDomain(NoteRequest request);
    List<NoteResponse> toResponseList(List<Note> domains);
}
```

### 2. Mappers Persistence (Domain ↔ JPA)
- **Ubicación**: `infrastructure/adapter/out/persistence/mapper/`
- **Propósito**: Convertir entre Domain model y JPA entities
- **Naming**: `{Entity}JpaMapper` (e.g., `NoteJpaMapper`)

**Ejemplo**:
```java
@Mapper(componentModel = "spring")
public interface NoteJpaMapper {
    NoteJpaEntity toJpaEntity(Note domain);
    Note toDomain(NoteJpaEntity entity);
    List<Note> toDomainList(List<NoteJpaEntity> entities);
}
```

**Reglas**:
- Domain models NO tienen anotaciones de infraestructura (ni JPA ni Jackson)
- DTOs solo en adaptadores REST (request/response)
- JPA entities solo en adaptadores de persistencia
- MapStruct genera implementación en compile-time (carpeta `target/generated-sources/`)
- Controllers trabajan con DTOs, Services con Domain models

## Anotaciones

- **Domain**: SIN anotaciones de Spring ni JPA
- **Application Service**: `@Service`
- **Mapper**: `@Mapper(componentModel = "spring")`
- **Adapter (Repository)**: `@Component`
- **Controller**: `@RestController`, `@RequestMapping("/api/notes")`
- **Configuration**: `@Configuration`
- **Tests**: `@SpringBootTest`, `@WebMvcTest`, `@DataJpaTest`

## Manejo de errores

- Excepciones de dominio en `domain.exception`
- Lanzar excepciones checked solo para errores recuperables
- Usar `Optional<T>` en lugar de retornar `null`
- `@ControllerAdvice` en infrastructure para manejo centralizado

## Tests

### Tipos de tests y ubicación

#### 1. Tests Unitarios (`test/java/unit/`)
- **Propósito**: Verificar una sola unidad (clase/método) de forma aislada
- **Características**:
  - Sin contexto de Spring (`@SpringBootTest` NO se usa)
  - Usa **Mockito** para dependencias (`@Mock`, `@InjectMocks`)
  - NO usa Docker ni Testcontainers
  - Rápidos (< 100ms por test)
  - No acceden a BD, red, o sistema de archivos
- **Qué testear**:
  - Domain entities (POJOs puros)
  - Domain exceptions
  - Application services (con repository port mockeado)
- **Convención de nombres**: `*Test.java` (e.g., `NoteServiceTest.java`)
- **Formato de métodos**: `givenX_whenY_thenZ()`

**Ejemplo completo**:
```java
@ExtendWith(MockitoExtension.class)
class NoteServiceTest {
    @Mock
    private NoteRepository noteRepository;  // Port mockeado
    
    @InjectMocks
    private NoteService service;
    
    @Test
    void givenValidNoteData_whenCreateNote_thenReturnSavedNote() {
        // Arrange
        String title = "Test Title";
        String body = "Test Body";
        Note savedNote = new Note(1L, title, body, LocalDateTime.now(), LocalDateTime.now());
        when(noteRepository.save(any(Note.class))).thenReturn(savedNote);
        
        // Act
        Note result = service.createNote(title, body);
        
        // Assert
        assertNotNull(result);
        assertEquals(title, result.getTitle());
        assertEquals(body, result.getBody());
        verify(noteRepository, times(1)).save(any(Note.class));
    }
    
    @Test
    void givenEmptyTitle_whenCreateNote_thenThrowIllegalArgumentException() {
        // Arrange
        String emptyTitle = "";
        String body = "Test Body";
        
        // Act & Assert
        assertThrows(IllegalArgumentException.class, () -> {
            service.createNote(emptyTitle, body);
        });
        verify(noteRepository, never()).save(any());
    }
}
```

#### 2. Tests de Integración (`test/java/integration/`)
- **Propósito**: Verificar interacción entre adaptadores y frameworks reales
- **Características**:
  - Usa contexto parcial de Spring (`@DataJpaTest`, `@WebMvcTest`)
  - Usa **Testcontainers** para BD PostgreSQL real en Docker
  - NO usa H2 in-memory (ambiente más cercano a producción)
  - Moderados (100-500ms por test)
  - **Requiere Docker corriendo**
- **Qué testear**:
  - Repository adapters con JPA
  - Mappers entre domain y JPA entities
  - Controllers con MockMvc
- **Convención de nombres**: `*IntegrationTest.java`
- **Formato de métodos**: `givenX_whenY_thenZ()`

**Ejemplo completo**:
```java
@DataJpaTest
@Testcontainers
class NoteRepositoryAdapterIntegrationTest {
    @Container
    static PostgreSQLContainer<?> postgres = new PostgreSQLContainer<>("postgres:15-alpine");
    
    @Autowired
    private NoteJpaRepository jpaRepository;
    
    private NoteRepositoryAdapter adapter;
    
    @BeforeEach
    void setUp() {
        adapter = new NoteRepositoryAdapter(jpaRepository);
    }
    
    @Test
    void givenValidNote_whenSave_thenReturnSavedNoteWithId() {
        // Arrange
        Note domainNote = new Note(null, "Test", "Body", LocalDateTime.now(), LocalDateTime.now());
        
        // Act
        Note savedNote = adapter.save(domainNote);
        
        // Assert
        assertNotNull(savedNote.getId());
        assertEquals("Test", savedNote.getTitle());
        
        // Verify in DB
        Optional<NoteJpaEntity> jpaEntity = jpaRepository.findById(savedNote.getId());
        assertTrue(jpaEntity.isPresent());
        assertEquals("Test", jpaEntity.get().getTitle());
    }
    
    @Test
    void givenNotesInDatabase_whenSearchByKeyword_thenReturnMatchingNotes() {
        // Arrange
        adapter.save(new Note(null, "Java Tutorial", "Learn Java", LocalDateTime.now(), LocalDateTime.now()));
        adapter.save(new Note(null, "Spring Boot", "Spring framework", LocalDateTime.now(), LocalDateTime.now()));
        
        // Act
        List<Note> results = adapter.searchByKeyword("java");
        
        // Assert
        assertEquals(1, results.size());
        assertEquals("Java Tutorial", results.get(0).getTitle());
    }
}
```

#### 3. Tests Funcionales (`test/java/functional/`)
- **Propósito**: Verificar flujos completos end-to-end desde HTTP hasta BD
- **Características**:
  - Contexto completo de Spring (`@SpringBootTest(webEnvironment = RANDOM_PORT)`)
  - Usa `@AutoConfigureMockMvc` o `TestRestTemplate`
  - Usa **Testcontainers** para BD PostgreSQL
  - Lentos (500ms-2s por test)
  - Simulan requests HTTP reales
  - **Requiere Docker corriendo**
- **Qué testear**:
  - Flujos completos: HTTP → Controller → Service → Repository → BD
  - Validación de status codes, headers, JSON response
  - Manejo de errores end-to-end
- **Convención de nombres**: `*FunctionalTest.java`
- **Formato de métodos**: `givenX_whenY_thenZ()`

**Ejemplo completo**:
```java
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@AutoConfigureMockMvc
@Testcontainers
class NoteControllerFunctionalTest {
    @Container
    static PostgreSQLContainer<?> postgres = new PostgreSQLContainer<>("postgres:15-alpine");
    
    @Autowired
    private MockMvc mockMvc;
    
    @Test
    void givenValidNoteData_whenPostNote_thenReturnCreatedNote() throws Exception {
        // Arrange
        String noteJson = """
            {
                "title": "Test Note",
                "body": "Test Body"
            }
            """;
        
        // Act & Assert
        mockMvc.perform(post("/api/notes")
                .contentType(MediaType.APPLICATION_JSON)
                .content(noteJson))
            .andExpect(status().isCreated())
            .andExpect(jsonPath("$.id").exists())
            .andExpect(jsonPath("$.title").value("Test Note"))
            .andExpect(jsonPath("$.body").value("Test Body"));
    }
    
    @Test
    void givenNonExistentId_whenGetNote_thenReturn404() throws Exception {
        // Act & Assert
        mockMvc.perform(get("/api/notes/999"))
            .andExpect(status().isNotFound())
            .andExpect(jsonPath("$.error").value("Not Found"));
    }
    
    @Test
    void givenCompleteFlow_whenCreateAndRetrieveNote_thenSuccess() throws Exception {
        // Arrange
        String createJson = """
            {
                "title": "Flow Test",
                "body": "Testing complete flow"
            }
            """;
        
        // Act: Create note
        String createResponse = mockMvc.perform(post("/api/notes")
                .contentType(MediaType.APPLICATION_JSON)
                .content(createJson))
            .andExpect(status().isCreated())
            .andReturn()
            .getResponse()
            .getContentAsString();
        
        // Extract ID from response
        Long noteId = JsonPath.read(createResponse, "$.id");
        
        // Act: Retrieve note
        mockMvc.perform(get("/api/notes/" + noteId))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.title").value("Flow Test"))
            .andExpect(jsonPath("$.body").value("Testing complete flow"));
    }
}
```

### Reglas generales de tests

#### Nomenclatura: Lenguaje Gherkin (Given/When/Then)
Los nombres de métodos de test deben seguir el patrón del **lenguaje Gherkin** usando Given/When/Then:

```java
@Test
void givenValidNoteId_whenFindById_thenReturnNote() {
    // test
}

@Test
void givenNonExistentId_whenFindById_thenThrowNotFoundException() {
    // test
}

@Test
void givenNullTitle_whenCreateNote_thenThrowValidationException() {
    // test
}
```

**Formato Gherkin**: `given[Precondición]_when[Acción]_then[ResultadoEsperado]`
- **Given**: Estado inicial o precondiciones (contexto)
- **When**: Acción que se ejecuta (evento)
- **Then**: Resultado esperado (outcome)

Este formato proviene de **BDD (Behavior-Driven Development)** y el lenguaje Gherkin usado en Cucumber.

#### Estructura: Patrón AAA (Arrange, Act, Assert)
Cada test debe estructurarse en tres bloques claramente separados:

```java
@Test
void givenValidNote_whenSave_thenReturnSavedNote() {
    // Arrange - Preparar datos y mocks
    Note note = new Note("Title", "Body");
    when(repository.save(any(Note.class))).thenReturn(note);
    
    // Act - Ejecutar la acción
    Note result = service.save(note);
    
    // Assert - Verificar resultados
    assertNotNull(result);
    assertEquals("Title", result.getTitle());
    verify(repository, times(1)).save(note);
}
```

**Bloques obligatorios**:
1. **Arrange**: Setup de datos, mocks, precondiciones
2. **Act**: Llamada al método bajo test (UNA sola acción)
3. **Assert**: Verificaciones con `assert*()` y `verify()`

Separar visualmente con comentarios o líneas en blanco.

## Application Layer

### Services

```java
// ✅ Correcto: Implementa use cases, inyecta ports
@Service
public class NoteService implements CreateNoteUseCase, FindNoteUseCase {
    
    private final NoteRepository noteRepository;
    
    // Constructor injection (preferido)
    public NoteService(NoteRepository noteRepository) {
        this.noteRepository = noteRepository;
    }
    
    @Override
    public Note createNote(String title, String body) {
        // Validaciones
        if (title == null || title.isBlank()) {
            throw new InvalidNoteException("Title cannot be empty");
        }
        
        // Lógica de negocio
        Note note = new Note(null, title, body, LocalDateTime.now(), null);
        return noteRepository.save(note);
    }
}

// ❌ Incorrecto: Field injection
@Service
public class NoteService {
    @Autowired  // ❌ NO
    private NoteRepository noteRepository;
}
```

## Infrastructure Layer

### REST Controllers

```java
// ✅ Correcto: Inyecta use cases específicos
@RestController
@RequestMapping("/api/notes")
public class NoteController {
    
    private final CreateNoteUseCase createNoteUseCase;
    private final FindNoteUseCase findNoteUseCase;
    
    public NoteController(CreateNoteUseCase createNoteUseCase,
                          FindNoteUseCase findNoteUseCase) {
        this.createNoteUseCase = createNoteUseCase;
        this.findNoteUseCase = findNoteUseCase;
    }
    
    @PostMapping
    public ResponseEntity<Note> create(@RequestBody CreateNoteRequest request) {
        Note note = createNoteUseCase.createNote(request.title(), request.body());
        return ResponseEntity.status(HttpStatus.CREATED).body(note);
    }
}

// ❌ Incorrecto: Inyectar service directamente
@RestController
public class NoteController {
    private final NoteService noteService;  // ❌ Mejor usar use cases
}
```

### JPA Entities

```java
// ✅ Correcto: JPA entity separada de domain
@Entity
@Table(name = "notes")
public class NoteJpaEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false)
    private String title;
    
    @Column(columnDefinition = "TEXT")
    private String body;
    
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // Mappers
    public Note toDomain() {
        return new Note(id, title, body, createdAt, updatedAt);
    }
    
    public static NoteJpaEntity fromDomain(Note note) {
        NoteJpaEntity entity = new NoteJpaEntity();
        entity.id = note.getId();
        entity.title = note.getTitle();
        entity.body = note.getBody();
        entity.createdAt = note.getCreatedAt();
        entity.updatedAt = note.getUpdatedAt();
        return entity;
    }
}
```

### Repository Adapters

```java
// ✅ Correcto: Implementa domain port, usa JPA internamente
@Component
public class NoteRepositoryAdapter implements NoteRepository {
    
    private final NoteJpaRepository jpaRepository;
    
    public NoteRepositoryAdapter(NoteJpaRepository jpaRepository) {
        this.jpaRepository = jpaRepository;
    }
    
    @Override
    public Note save(Note note) {
        NoteJpaEntity entity = NoteJpaEntity.fromDomain(note);
        NoteJpaEntity saved = jpaRepository.save(entity);
        return saved.toDomain();
    }
    
    @Override
    public Optional<Note> findById(Long id) {
        return jpaRepository.findById(id)
            .map(NoteJpaEntity::toDomain);
    }
}
```

## Tests

### Unit Tests (Domain & Application)

```java
// ✅ Correcto: Test sin Spring context
class NoteServiceTest {
    
    private NoteRepository noteRepository;
    private NoteService noteService;
    
    @BeforeEach
    void setUp() {
        noteRepository = Mockito.mock(NoteRepository.class);
        noteService = new NoteService(noteRepository);
    }
    
    @Test
    void shouldCreateNoteSuccessfully() {
        // Test puro sin @SpringBootTest
    }
}
```

### Integration Tests (Infrastructure)

```java
// ✅ Correcto: Test de adapter con contexto mínimo
@DataJpaTest
class NoteRepositoryAdapterTest {
    
    @Autowired
    private NoteJpaRepository jpaRepository;
    
    private NoteRepositoryAdapter adapter;
    
    @BeforeEach
    void setUp() {
        adapter = new NoteRepositoryAdapter(jpaRepository);
    }
    
    @Test
    void shouldSaveAndRetrieveNote() {
        // Test de persistencia
    }
}
```

### Functional Tests (End-to-End)

```java
// ✅ Correcto: Test completo con @SpringBootTest
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class NoteControllerFunctionalTest {
    
    @Autowired
    private TestRestTemplate restTemplate;
    
    @Test
    void shouldCreateNoteViaRestApi() {
        // Test end-to-end
    }
}
```

## Anotaciones

- `@Component`: Repository adapters
- `@Service`: Application services
- `@RestController`: REST controllers
- `@Configuration`: Config classes
- NO usar `@Autowired` (preferir constructor injection)
- NO poner anotaciones Spring en domain layer

## Excepciones

- **Checked exceptions**: Solo para errores recuperables
- **Unchecked exceptions**: Para violaciones de reglas de negocio
- Excepciones de dominio en `domain.exception`
- Global exception handler en `infrastructure.adapter.in.rest`

## Logging

- Usar SLF4J: `private static final Logger log = LoggerFactory.getLogger()`
- Niveles: ERROR (errores), WARN (advertencias), INFO (flujo), DEBUG (detalles)
- NO loggear excepciones que ya se manejan globalmente

## Code Style

- **Métodos cortos**: máximo 20 líneas
- **Clases cohesivas**: Single Responsibility
- **Evitar null**: usar `Optional<T>`
- **Inmutabilidad**: preferir final en variables
- **Records**: usar para DTOs y value objects (Java 21)
