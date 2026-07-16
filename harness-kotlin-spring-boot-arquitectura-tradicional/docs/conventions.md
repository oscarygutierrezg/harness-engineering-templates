# Convenciones de código

## Nombres

- **Classes/Objects**: `PascalCase` (e.g., `NoteController`, `NoteService`)
- **Funciones y variables**: `camelCase` (e.g., `findById`, `createdAt`)
- **Constantes**: `UPPER_SNAKE_CASE` o `camelCase` según contexto
- **Paquetes**: `lowercase` (e.g., `com.example.notes.model`)

## Estructura de archivos

```
src/
├── main/
│   ├── kotlin/
│   │   └── com/example/notes/
│   │       ├── NotesApplication.kt       # Main con @SpringBootApplication
│   │       ├── model/                    # Entities JPA
│   │       ├── dto/                      # Data Transfer Objects
│   │       ├── mapper/                   # MapStruct mappers
│   │       ├── repository/               # Spring Data repositories
│   │       ├── service/                  # Business logic
│   │       ├── controller/               # REST controllers
│   │       └── exception/                # Custom exceptions
│   └── resources/
│       └── application.properties
└── test/
    └── kotlin/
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
```kotlin
@Mapper(componentModel = "spring")
interface NoteMapper {
    fun toDTO(entity: Note): NoteDTO
    fun toEntity(dto: NoteDTO): Note
    fun toDTOList(entities: List<Note>): List<NoteDTO>
}
```

**Uso en Service**:
```kotlin
@Service
class NoteService(
    private val repository: NoteRepository,
    private val mapper: NoteMapper
) {
    fun findById(id: Long): NoteDTO {
        val entity = repository.findById(id)
            .orElseThrow { NoteNotFoundException(id) }
        return mapper.toDTO(entity)
    }
}
```

**Reglas**:
- DTOs no contienen anotaciones JPA (`@Entity`, `@Column`, etc.)
- Usar `data class` para DTOs (son POJOs puros)
- Entities no se exponen directamente en controllers
- Mappers se inyectan como cualquier otro bean de Spring
- MapStruct genera implementación en compile-time (carpeta `target/generated-sources/`)

## Estilo Kotlin

- **Data classes** para modelos: `data class Note(...)`
- **Expresiones over statements**: `fun getName() = name`
- **Null-safety**: usar `?`, `?.`, `?:`, `let`, evitar `!!`
- **Inmutabilidad**: prefiere `val` sobre `var`
- **String templates**: `"Note $id: $title"` en lugar de concatenación
- **When en lugar de if-else** para múltiples condiciones
- **Funciones de extensión** cuando mejoren la legibilidad

## Anotaciones

- **Entity**: `@Entity`, `@Table(name = "notes")`
- **Repository**: interface que extiende `JpaRepository`
- **Service**: `@Service`
- **Controller**: `@RestController`, `@RequestMapping("/api/notes")`
- **Tests**: `@SpringBootTest`, `@WebMvcTest`, `@DataJpaTest`

## Manejo de errores

- Usar null-safety en lugar de excepciones donde sea posible
- `@ControllerAdvice` para manejo centralizado
- Excepciones custom para errores de dominio

## Tests

### Tipos de tests y ubicación

#### 1. Tests Unitarios (`test/kotlin/unit/`)
- **Propósito**: Verificar una sola unidad (clase/función) de forma aislada
- **Características**:
  - Sin contexto de Spring
  - Usa **MockK** para mocks (`mockk<T>()`, `every`, `verify`)
  - NO usa Docker ni Testcontainers
  - Rápidos (< 100ms por test)
  - No acceden a BD, red, o sistema de archivos
- **Ejemplos**:
  - Lógica de negocio en Service (con Repository mockeado)
  - Validaciones en data classes
  - Funciones de extensión
- **Convención de nombres**: `*Test.kt` (e.g., `NoteServiceTest.kt`)
- **Formato de métodos**: `` `given X, when Y, then Z` ``

**Ejemplo completo**:
```kotlin
class NoteServiceTest {
    private val repository = mockk<NoteRepository>()
    private val service = NoteService(repository)
    
    @Test
    fun `given valid note id, when find by id, then return note`() {
        // Arrange
        val noteId = 1L
        val expectedNote = Note(id = noteId, title = "Title", body = "Body")
        every { repository.findById(noteId) } returns Optional.of(expectedNote)
        
        // Act
        val result = service.findById(noteId)
        
        // Assert
        result shouldNotBe null
        result.id shouldBe noteId
        result.title shouldBe "Title"
        verify(exactly = 1) { repository.findById(noteId) }
    }
    
    @Test
    fun `given non existent id, when find by id, then throw not found exception`() {
        // Arrange
        val noteId = 999L
        every { repository.findById(noteId) } returns Optional.empty()
        
        // Act & Assert
        shouldThrow<NoteNotFoundException> {
            service.findById(noteId)
        }
    }
}
```

#### 2. Tests de Integración (`test/kotlin/integration/`)
- **Propósito**: Verificar interacción entre componentes reales
- **Características**:
  - Contexto parcial de Spring (`@DataJpaTest`, `@WebMvcTest`)
  - Usa **Testcontainers** para BD PostgreSQL real
  - NO usa H2 in-memory
  - Moderados (100-500ms por test)
  - **Requiere Docker corriendo**
- **Ejemplos**:
  - Repository con queries custom
  - Service con Repository real
- **Convención de nombres**: `*IntegrationTest.kt`
- **Formato de métodos**: `` `given X, when Y, then Z` ``

**Ejemplo completo**:
```kotlin
@DataJpaTest
@Testcontainers
class NoteRepositoryIntegrationTest {
    companion object {
        @Container
        val postgres = PostgreSQLContainer("postgres:15-alpine")
    }
    
    @Autowired
    lateinit var repository: NoteRepository
    
    @Test
    fun `given notes in database, when find by title containing, then return matching notes`() {
        // Arrange
        val note1 = Note(title = "Kotlin Tutorial", body = "Learn Kotlin")
        val note2 = Note(title = "Spring Boot Guide", body = "Spring framework")
        repository.saveAll(listOf(note1, note2))
        
        // Act
        val results = repository.findByTitleContainingIgnoreCase("kotlin")
        
        // Assert
        results.size shouldBe 1
        results[0].title shouldBe "Kotlin Tutorial"
    }
}
```

#### 3. Tests Funcionales (`test/kotlin/functional/`)
- **Propósito**: Flujos completos end-to-end
- **Características**:
  - `@SpringBootTest(webEnvironment = RANDOM_PORT)`
  - `@AutoConfigureMockMvc` o `TestRestTemplate`
  - Usa **Testcontainers** para BD PostgreSQL
  - Lentos (500ms-2s por test)
  - Requests HTTP completas
  - **Requiere Docker corriendo**
- **Ejemplos**:
  - Flujo POST → BD → GET
  - Validación de responses JSON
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
    fun `given valid note data, when post note, then return created with location`() {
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
            .andExpect(header().exists("Location"))
            .andExpect(jsonPath("$.title").value("Test Note"))
    }
}
```

### Reglas generales de tests

#### Nomenclatura: Lenguaje Gherkin (Given/When/Then) con backticks
Los nombres de métodos de test deben seguir el patrón del **lenguaje Gherkin** usando backticks de Kotlin:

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

**Formato Gherkin**: `` `given [precondición], when [acción], then [resultado]` ``
- **Given**: Estado inicial o precondiciones (contexto)
- **When**: Acción que se ejecuta (evento)
- **Then**: Resultado esperado (outcome)
- Usar comas para separar las cláusulas
- Minúsculas, lenguaje natural

Este formato proviene de **BDD (Behavior-Driven Development)** y el lenguaje Gherkin usado en Cucumber.

#### Estructura: Patrón AAA (Arrange, Act, Assert)
Cada test debe estructurarse en tres bloques, preferiblemente usando comentarios Kotlin:

```kotlin
@Test
fun `given valid note, when save, then return saved note`() {
    // Arrange - Preparar datos y mocks
    val note = Note(title = "Title", body = "Body")
    every { repository.save(any()) } returns note
    
    // Act - Ejecutar la acción
    val result = service.save(note)
    
    // Assert - Verificar resultados
    result shouldNotBe null
    result.title shouldBe "Title"
    verify(exactly = 1) { repository.save(note) }
}
```

**Bloques obligatorios**:
1. **Arrange**: Setup de datos, mocks, precondiciones
2. **Act**: Llamada al método bajo test (UNA sola acción)
3. **Assert**: Verificaciones con assertions y verify

Usar scope functions de Kotlin donde mejore legibilidad (`apply`, `let`, `with`).

## Formato

- Indentación: 4 espacios
- Líneas máx 120 caracteres
- Sin `println()` en código de producción
- Usar trailing commas en listas multi-línea
