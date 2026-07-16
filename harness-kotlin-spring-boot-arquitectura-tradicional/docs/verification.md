# Verificación

## Comandos esenciales

### 1. Compilar
```bash
mvn clean compile
```
Debe terminar con `BUILD SUCCESS`.

### 2. Ejecutar tests
```bash
# Todos los tests
mvn test

# Solo tests unitarios
mvn test -Dtest="**/*Test"

# Solo tests de integración
mvn test -Dtest="**/*IntegrationTest"

# Solo tests funcionales
mvn test -Dtest="**/*FunctionalTest"

# Test específico
mvn test -Dtest="NoteServiceTest"
```
Todos los tests deben pasar. Ningún test debe ser ignorado.

### 3. Ejecutar la aplicación
```bash
mvn spring-boot:run
```
La aplicación debe arrancar en `http://localhost:8080`.

### 4. Verificación completa
```bash
./init.sh
```
Ejecuta todas las verificaciones. Debe terminar con exit code 0.

## Criterios de éxito

- ✅ Compilación sin warnings ni errores
- ✅ Todos los tests pasan (coverage > 80% deseable)
- ✅ La aplicación arranca sin errores
- ✅ Endpoints responden con status codes correctos
- ✅ No hay `println()` en código de producción
- ✅ No hay TODOs sin contexto
- ✅ Todas las features `done` tienen tests

## Tests por capa

### Tests Unitarios (`test/kotlin/unit/`)
- **Model**: Validaciones, métodos de data classes
- **Service**: Lógica de negocio con dependencies mockeadas usando MockK
- **Util**: Funciones de extensión, helpers
- **Características**: Sin Spring context, ultra-rápidos
- **Ejemplo**:
  ```kotlin
  class NoteServiceTest {
      private val repository = mockk<NoteRepository>()
      private val service = NoteService(repository)
      
      @Test
      fun `should return note when id exists`() {
          // given, when, then
      }
  }
  ```

### Tests de Integración (`test/kotlin/integration/`)
- **Repository**: Queries custom con `@DataJpaTest`
- **Service**: Transacciones con BD real
- **Características**: Contexto parcial de Spring, BD H2 in-memory
- **Ejemplo**:
  ```kotlin
  @DataJpaTest
  class NoteRepositoryIntegrationTest {
      @Autowired lateinit var repository: NoteRepository
      
      @Test
      fun `should find notes by title containing`() {
          // test con BD real
      }
  }
  ```

### Tests Funcionales (`test/kotlin/functional/`)
- **Controller**: Endpoints completos, validación HTTP
- **Características**: Contexto completo de Spring
- **Ejemplo**:
  ```kotlin
  @SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
  @AutoConfigureMockMvc
  class NoteControllerFunctionalTest {
      @Autowired lateinit var mockMvc: MockMvc
      
      @Test
      fun `should create and retrieve note`() {
          // POST /api/notes -> GET /api/notes/{id}
      }
  }
  ```

## Base de datos H2

En tests, usa H2 en modo in-memory. Configuración en
`src/test/resources/application.properties`:

```properties
spring.datasource.url=jdbc:h2:mem:testdb
spring.jpa.hibernate.ddl-auto=create-drop
```
