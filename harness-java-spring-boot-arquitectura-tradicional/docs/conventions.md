# Convenciones de código

## Nombres

- **Clases**: `PascalCase` (e.g., `NoteController`, `NoteService`)
- **Métodos y variables**: `camelCase` (e.g., `findById`, `createdAt`)
- **Constantes**: `UPPER_SNAKE_CASE` (e.g., `MAX_TITLE_LENGTH`)
- **Paquetes**: `lowercase` (e.g., `com.example.notes.model`)

## Estructura de archivos

```
src/
├── main/
│   ├── java/
│   │   └── com/example/notes/
│   │       ├── NotesApplication.java    # Main class con @SpringBootApplication
│   │       ├── model/                   # Entities JPA
│   │       ├── dto/                     # Data Transfer Objects
│   │       ├── mapper/                  # MapStruct mappers
│   │       ├── repository/              # Spring Data repositories
│   │       ├── service/                 # Business logic
│   │       ├── controller/              # REST controllers
│   │       └── exception/               # Custom exceptions
│   └── resources/
│       └── application.properties        # Configuración de Spring
└── test/
    └── java/
        ├── unit/                         # Tests unitarios
        │   └── com/example/notes/
        │       ├── model/
        │       ├── mapper/
        │       ├── service/
        │       └── util/
        ├── integration/                  # Tests de integración
        │   └── com/example/notes/
        │       ├── repository/
        │       └── service/
        └── functional/                   # Tests funcionales (E2E)
            └── com/example/notes/
                └── controller/
```

## Mappers con MapStruct

- **Para qué**: Convertir entre Entity (JPA) y DTO (API)
- **Ubicación**: Paquete `mapper/`
- **Naming**: `{Entity}Mapper` (e.g., `NoteMapper`)
- **Configuración**: `@Mapper(componentModel = "spring")`

**Ejemplo**:
```java
@Mapper(componentModel = "spring")
public interface NoteMapper {
    NoteDTO toDTO(Note entity);
    Note toEntity(NoteDTO dto);
    List<NoteDTO> toDTOList(List<Note> entities);
}
```

**Uso en Service**:
```java
@Service
public class NoteService {
    private final NoteRepository repository;
    private final NoteMapper mapper;
    
    public NoteDTO findById(Long id) {
        Note entity = repository.findById(id)
            .orElseThrow(() -> new NoteNotFoundException(id));
        return mapper.toDTO(entity);
    }
}
```

**Reglas**:
- DTOs no contienen anotaciones JPA (`@Entity`, `@Column`, etc.)
- Entities no se exponen directamente en controllers
- Mappers se inyectan como cualquier otro bean de Spring
- MapStruct genera implementación en compile-time (carpeta `target/generated-sources/`)

## Anotaciones

- **Entity**: `@Entity`, `@Table(name = "notes")`
- **Repository**: `@Repository` (opcional, JpaRepository lo implica)
- **Service**: `@Service`
- **Controller**: `@RestController`, `@RequestMapping("/api/notes")`
- **Tests**: `@SpringBootTest`, `@WebMvcTest`, `@DataJpaTest`

## Manejo de errores

- Lanzar excepciones checked solo para errores recuperables
- Usar `Optional<T>` en lugar de retornar `null`
- `@ControllerAdvice` centraliza manejo de excepciones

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
- **Ejemplos**:
  - Lógica de negocio en Service (con Repository mockeado)
  - Validaciones en Model
  - Utilidades y helpers
- **Convención de nombres**: `*Test.java` (e.g., `NoteServiceTest.java`)
- **Formato de métodos**: `givenX_whenY_thenZ()`

**Ejemplo completo**:
```java
@ExtendWith(MockitoExtension.class)
class NoteServiceTest {
    @Mock
    private NoteRepository repository;
    
    @InjectMocks
    private NoteService service;
    
    @Test
    void givenValidNoteId_whenFindById_thenReturnNote() {
        // Arrange
        Long noteId = 1L;
        Note expectedNote = new Note(noteId, "Title", "Body");
        when(repository.findById(noteId)).thenReturn(Optional.of(expectedNote));
        
        // Act
        Note result = service.findById(noteId);
        
        // Assert
        assertNotNull(result);
        assertEquals(noteId, result.getId());
        assertEquals("Title", result.getTitle());
        verify(repository, times(1)).findById(noteId);
    }
}
```

#### 2. Tests de Integración (`test/java/integration/`)
- **Propósito**: Verificar interacción entre componentes reales
- **Características**:
  - Usa contexto parcial de Spring (`@DataJpaTest`, `@WebMvcTest`)
  - Usa **Testcontainers** para BD PostgreSQL real en Docker
  - NO usa H2 in-memory (ambiente más cercano a producción)
  - Moderados (100-500ms por test)
  - **Requiere Docker corriendo**
- **Ejemplos**:
  - Repository con queries custom contra PostgreSQL
  - Service con Repository real + transacciones
- **Convención de nombres**: `*IntegrationTest.java`
- **Formato de métodos**: `givenX_whenY_thenZ()`

**Ejemplo completo**:
```java
@DataJpaTest
@Testcontainers
class NoteRepositoryIntegrationTest {
    @Container
    static PostgreSQLContainer<?> postgres = new PostgreSQLContainer<>("postgres:15-alpine");
    
    @Autowired
    private NoteRepository repository;
    
    @Test
    void givenNotesInDatabase_whenFindByTitleContaining_thenReturnMatchingNotes() {
        // Arrange
        Note note1 = new Note("Java Tutorial", "Learn Java");
        Note note2 = new Note("Spring Boot Guide", "Spring framework");
        repository.saveAll(List.of(note1, note2));
        
        // Act
        List<Note> results = repository.findByTitleContainingIgnoreCase("java");
        
        // Assert
        assertEquals(1, results.size());
        assertEquals("Java Tutorial", results.get(0).getTitle());
    }
}
```

#### 3. Tests Funcionales (`test/java/functional/`)
- **Propósito**: Verificar flujos completos end-to-end desde el Controller
- **Características**:
  - Contexto completo de Spring (`@SpringBootTest(webEnvironment = RANDOM_PORT)`)
  - Usa `@AutoConfigureMockMvc` o `TestRestTemplate`
  - Usa **Testcontainers** para BD PostgreSQL
  - Lentos (500ms-2s por test)
  - Simulan requests HTTP reales
  - **Requiere Docker corriendo**
- **Ejemplos**:
  - Flujo completo: POST /api/notes → BD → GET /api/notes/{id}
  - Validación de status codes, headers, JSON response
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
    void givenValidNoteData_whenPostNote_thenReturnCreatedWithLocation() throws Exception {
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
            .andExpect(header().exists("Location"))
            .andExpect(jsonPath("$.title").value("Test Note"));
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

## Formato

- Indentación: 4 espacios
- Llaves en la misma línea (K&R style)
- Líneas máx 120 caracteres
- Sin `System.out.println()` en código de producción
