# Convenciones de código

## Nombres

- **Classes/Objects**: `PascalCase` (e.g., `NoteController`, `NoteService`, `Note`)
- **Funciones y variables**: `camelCase` (e.g., `findById`, `createdAt`)
- **Constantes**: `UPPER_SNAKE_CASE` o `camelCase` según contexto
- **Paquetes**: `lowercase` (e.g., `com.example.notes.domain.model`)

## Estructura de archivos

```
src/
├── main/
│   ├── kotlin/
│   │   └── com/example/notes/
│   │       ├── NotesApplication.kt         # Main con @SpringBootApplication
│   │       ├── domain/                     # Dominio puro (sin Spring/JPA)
│   │       │   ├── model/                  # Data classes de dominio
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
    └── kotlin/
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
- **Entities**: `Note`, `User` (data classes puras, sin @Entity)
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
```kotlin
@Mapper(componentModel = "spring")
interface NoteDtoMapper {
    fun toResponse(domain: Note): NoteResponse
    fun toDomain(request: NoteRequest): Note
    fun toResponseList(domains: List<Note>): List<NoteResponse>
}
```

### 2. Mappers Persistence (Domain ↔ JPA)
- **Ubicación**: `infrastructure/adapter/out/persistence/mapper/`
- **Propósito**: Convertir entre Domain model y JPA entities
- **Naming**: `{Entity}JpaMapper` (e.g., `NoteJpaMapper`)

**Ejemplo**:
```kotlin
@Mapper(componentModel = "spring")
interface NoteJpaMapper {
    fun toJpaEntity(domain: Note): NoteJpaEntity
    fun toDomain(entity: NoteJpaEntity): Note
    fun toDomainList(entities: List<NoteJpaEntity>): List<Note>
}
```

**Reglas**:
- Domain models NO tienen anotaciones de infraestructura (ni JPA ni Jackson)
- DTOs solo en adaptadores REST (request/response) - usar `data class`
- JPA entities solo en adaptadores de persistencia
- MapStruct genera implementación en compile-time (carpeta `target/generated-sources/`)
- Controllers trabajan con DTOs, Services con Domain models

## Estilo Kotlin

- **Data classes** para modelos: `data class Note(...)`
- **Expresiones over statements**: `fun getName() = name`
- **Null-safety**: usar `?`, `?.`, `?:`, `let`, evitar `!!`
- **Inmutabilidad**: prefiere `val` sobre `var`
- **String templates**: `"Note $id: $title"` en lugar de concatenación
- **When en lugar de if-else** para múltiples condiciones
- **Funciones de extensión** cuando mejoren la legibilidad
- **Trailing commas** en listas multilínea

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
- Usar null-safety en lugar de excepciones donde sea posible
- `@ControllerAdvice` en infrastructure para manejo centralizado
- Preferir tipos `Result` o `Either` para errores recuperables

## Tests

### Tipos de tests y ubicación

#### 1. Tests Unitarios (`test/kotlin/unit/`)
- **Propósito**: Verificar una sola unidad (clase/función) de forma aislada
- **Características**:
  - Sin contexto de Spring (`@SpringBootTest` NO se usa)
  - Usa **MockK** para mocks (`mockk<T>()`, `every`, `verify`)
  - NO usa Docker ni Testcontainers
  - Rápidos (< 100ms por test)
  - No acceden a BD, red, o sistema de archivos
- **Qué testear**:
  - Domain data classes
  - Domain exceptions
  - Application services (con repository port mockeado)
- **Convención de nombres**: `*Test.kt` (e.g., `NoteServiceTest.kt`)
- **Formato de métodos**: `` `given X, when Y, then Z` `` (backticks para legibilidad)

**Ejemplo completo**:
```kotlin
class NoteServiceTest {
    private val noteRepository = mockk<NoteRepository>()  // Port mockeado
    private val service = NoteService(noteRepository)
    
    @Test
    fun `given valid note data, when create note, then return saved note`() {
        // Arrange
        val title = "Test Title"
        val body = "Test Body"
        val savedNote = Note(
            id = 1L,
            title = title,
            body = body,
            createdAt = LocalDateTime.now(),
            updatedAt = LocalDateTime.now()
        )
        every { noteRepository.save(any()) } returns savedNote
        
        // Act
        val result = service.createNote(title, body)
        
        // Assert
        result shouldNotBe null
        result.title shouldBe title
        result.body shouldBe body
        verify(exactly = 1) { noteRepository.save(any()) }
    }
    
    @Test
    fun `given empty title, when create note, then throw illegal argument exception`() {
        // Arrange
        val emptyTitle = ""
        val body = "Test Body"
        
        // Act & Assert
        shouldThrow<IllegalArgumentException> {
            service.createNote(emptyTitle, body)
        }
        verify(exactly = 0) { noteRepository.save(any()) }
    }
    
    @Test
    fun `given non existent id, when find by id, then throw not found exception`() {
        // Arrange
        val noteId = 999L
        every { noteRepository.findById(noteId) } returns null
        
        // Act & Assert
        shouldThrow<NoteNotFoundException> {
            service.findById(noteId)
        }
    }
}
```

#### 2. Tests de Integración (`test/kotlin/integration/`)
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
- **Convención de nombres**: `*IntegrationTest.kt`
- **Formato de métodos**: `` `given X, when Y, then Z` ``

**Ejemplo completo**:
```kotlin
@DataJpaTest
@Testcontainers
class NoteRepositoryAdapterIntegrationTest {
    companion object {
        @Container
        val postgres = PostgreSQLContainer("postgres:15-alpine")
    }
    
    @Autowired
    lateinit var jpaRepository: NoteJpaRepository
    
    private lateinit var adapter: NoteRepositoryAdapter
    
    @BeforeEach
    fun setUp() {
        adapter = NoteRepositoryAdapter(jpaRepository)
    }
    
    @Test
    fun `given valid note, when save, then return saved note with id`() {
        // Arrange
        val domainNote = Note(
            id = null,
            title = "Test",
            body = "Body",
            createdAt = LocalDateTime.now(),
            updatedAt = LocalDateTime.now()
        )
        
        // Act
        val savedNote = adapter.save(domainNote)
        
        // Assert
        savedNote.id shouldNotBe null
        savedNote.title shouldBe "Test"
        
        // Verify in DB
        val jpaEntity = jpaRepository.findById(savedNote.id!!)
        jpaEntity.isPresent shouldBe true
        jpaEntity.get().title shouldBe "Test"
    }
    
    @Test
    fun `given notes in database, when search by keyword, then return matching notes`() {
        // Arrange
        adapter.save(Note(null, "Java Tutorial", "Learn Java", LocalDateTime.now(), LocalDateTime.now()))
        adapter.save(Note(null, "Spring Boot", "Spring framework", LocalDateTime.now(), LocalDateTime.now()))
        
        // Act
        val results = adapter.searchByKeyword("java")
        
        // Assert
        results.size shouldBe 1
        results[0].title shouldBe "Java Tutorial"
    }
    
    @Test
    fun `given note with special characters, when save and retrieve, then preserve data`() {
        // Arrange
        val specialNote = Note(
            id = null,
            title = "Test: Símbolos €$£",
            body = "Body with\nnewlines\tand tabs",
            createdAt = LocalDateTime.now(),
            updatedAt = LocalDateTime.now()
        )
        
        // Act
        val saved = adapter.save(specialNote)
        val retrieved = adapter.findById(saved.id!!)
        
        // Assert
        retrieved shouldNotBe null
        retrieved?.title shouldBe "Test: Símbolos €$£"
        retrieved?.body shouldContain "newlines"
    }
}
```

#### 3. Tests Funcionales (`test/kotlin/functional/`)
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
- **Convención de nombres**: `*FunctionalTest.kt`
- **Formato de métodos**: `` `given X, when Y, then Z` ``

**Ejemplo completo**:
```kotlin
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@AutoConfigureMockMvc
@Testcontainers
class NoteControllerFunctionalTest {
    companion object {
        @Container
        val postgres = PostgreSQLContainer("postgres:15-alpine")
    }
    
    @Autowired
    lateinit var mockMvc: MockMvc
    
    @Test
    fun `given valid note data, when post note, then return created note`() {
        // Arrange
        val noteJson = """
            {
                "title": "Test Note",
                "body": "Test Body"
            }
        """.trimIndent()
        
        // Act & Assert
        mockMvc.perform(
            post("/api/notes")
                .contentType(MediaType.APPLICATION_JSON)
                .content(noteJson)
        )
            .andExpect(status().isCreated)
            .andExpect(jsonPath("$.id").exists())
            .andExpect(jsonPath("$.title").value("Test Note"))
            .andExpect(jsonPath("$.body").value("Test Body"))
    }
    
    @Test
    fun `given non existent id, when get note, then return 404`() {
        // Act & Assert
        mockMvc.perform(get("/api/notes/999"))
            .andExpect(status().isNotFound)
            .andExpect(jsonPath("$.error").value("Not Found"))
    }
    
    @Test
    fun `given complete flow, when create and retrieve note, then success`() {
        // Arrange
        val createJson = """
            {
                "title": "Flow Test",
                "body": "Testing complete flow"
            }
        """.trimIndent()
        
        // Act: Create note
        val createResponse = mockMvc.perform(
            post("/api/notes")
                .contentType(MediaType.APPLICATION_JSON)
                .content(createJson)
        )
            .andExpect(status().isCreated)
            .andReturn()
            .response
            .contentAsString
        
        // Extract ID from response
        val noteId = JsonPath.read<Int>(createResponse, "$.id")
        
        // Act: Retrieve note
        mockMvc.perform(get("/api/notes/$noteId"))
            .andExpect(status().isOk)
            .andExpect(jsonPath("$.title").value("Flow Test"))
            .andExpect(jsonPath("$.body").value("Testing complete flow"))
    }
    
    @Test
    fun `given empty title, when post note, then return 400 bad request`() {
        // Arrange
        val invalidJson = """
            {
                "title": "",
                "body": "Test Body"
            }
        """.trimIndent()
        
        // Act & Assert
        mockMvc.perform(
            post("/api/notes")
                .contentType(MediaType.APPLICATION_JSON)
                .content(invalidJson)
        )
            .andExpect(status().isBadRequest)
            .andExpect(jsonPath("$.error").value("Bad Request"))
    }
}
```

### Reglas generales de tests

#### Nomenclatura: Lenguaje Gherkin (Given/When/Then)
Los nombres de métodos de test deben seguir el patrón del **lenguaje Gherkin** usando Given/When/Then:

```kotlin
@Test
fun `given valid note id, when find by id, then return note`() {
    // test
}

@Test
fun `given non existent id, when find by id, then throw not found exception`() {
    // test
}

@Test
fun `given null title, when create note, then throw validation exception`() {
    // test
}
```

**Formato Gherkin**: `` `given [Precondición], when [Acción], then [ResultadoEsperado]` ``
- **Given**: Estado inicial o precondiciones (contexto)
- **When**: Acción que se ejecuta (evento)
- **Then**: Resultado esperado (outcome)

Este formato proviene de **BDD (Behavior-Driven Development)** y el lenguaje Gherkin usado en Cucumber.

**En Kotlin** se usa **backticks** para permitir espacios en nombres de funciones, haciendo los tests más legibles.

#### Estructura: Patrón AAA (Arrange, Act, Assert)
Cada test debe estructurarse en tres bloques claramente separados:

```kotlin
@Test
fun `given valid note, when save, then return saved note`() {
    // Arrange - Preparar datos y mocks
    val note = Note(null, "Title", "Body", LocalDateTime.now(), LocalDateTime.now())
    every { repository.save(any()) } returns note.copy(id = 1L)
    
    // Act - Ejecutar la acción
    val result = service.save(note)
    
    // Assert - Verificar resultados
    result shouldNotBe null
    result.title shouldBe "Title"
    verify(exactly = 1) { repository.save(any()) }
}
```

**Bloques obligatorios**:
1. **Arrange**: Setup de datos, mocks, precondiciones
2. **Act**: Llamada al método bajo test (UNA sola acción)
3. **Assert**: Verificaciones con `shouldBe`, `shouldNotBe`, `verify()`

Separar visualmente con comentarios o líneas en blanco.

#### Assertions en Kotlin
Preferir **Kotest matchers** o similares sobre JUnit assertions:

```kotlin
// ✅ Correcto: Estilo Kotlin idiomático
result shouldNotBe null
result.title shouldBe "Test"
result.id shouldBeGreaterThan 0L
results shouldHaveSize 3
exception.message shouldContain "not found"

// ❌ Evitar: Estilo Java
assertEquals("Test", result.title)
assertTrue(result.id > 0)
```

## Formato

- Indentación: 4 espacios
- Líneas máx 120 caracteres
- Sin `println()` en código de producción (usar logger)
- Usar trailing commas en listas multilínea
- Preferir expresiones sobre statements

## Logging

```kotlin
// ✅ Correcto
private val logger = LoggerFactory.getLogger(NoteService::class.java)

logger.info("Creating note with title: $title")
logger.error("Failed to find note with id: $id", exception)

// ❌ Evitar
println("Creating note")  // NO en producción
```
