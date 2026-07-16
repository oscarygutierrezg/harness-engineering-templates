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
mvn test -Dtest="**/*Test.java"

# Solo tests de integración
mvn test -Dtest="**/*IntegrationTest.java"

# Solo tests funcionales
mvn test -Dtest="**/*FunctionalTest.java"

# Test específico
mvn test -Dtest="NoteServiceTest"
```
Todos los tests deben pasar. Ningún test debe ser ignorado (`@Disabled`).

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
- ✅ No hay `System.out.println()` en código de producción
- ✅ No hay TODOs sin contexto
- ✅ Todas las features `done` tienen tests

## Tests por capa

### Tests Unitarios (`test/java/unit/`)
- **Model**: Validaciones, getters/setters, métodos de utilidad
- **Service**: Lógica de negocio con dependencies mockeadas
- **Util**: Helpers, conversores, validadores
- **Características**: Sin Spring context, ultra-rápidos
- **Ejemplo**:
  ```java
  @ExtendWith(MockitoExtension.class)
  class NoteServiceTest {
      @Mock private NoteRepository repository;
      @InjectMocks private NoteService service;
      
      @Test
      void shouldReturnNoteWhenIdExists() {
          // arrange, act, assert
      }
  }
  ```

### Tests de Integración (`test/java/integration/`)
- **Repository**: Queries custom, validaciones JPA con `@DataJpaTest`
- **Service**: Transacciones, interacción con BD real
- **Características**: Contexto parcial de Spring, BD H2 in-memory
- **Ejemplo**:
  ```java
  @DataJpaTest
  class NoteRepositoryIntegrationTest {
      @Autowired private NoteRepository repository;
      
      @Test
      void shouldFindNotesByTitleContaining() {
          // test con BD real
      }
  }
  ```

### Tests Funcionales (`test/java/functional/`)
- **Controller**: Endpoints completos, validación de HTTP responses
- **Características**: Contexto completo de Spring, `@WebMvcTest` o `@SpringBootTest`
- **Ejemplo**:
  ```java
  @SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
  @AutoConfigureMockMvc
  class NoteControllerFunctionalTest {
      @Autowired private MockMvc mockMvc;
      
      @Test
      void shouldCreateAndRetrieveNote() throws Exception {
          // POST /api/notes -> GET /api/notes/{id}
      }
  }
  ```

## Base de datos H2

En tests, usa H2 en modo in-memory. La configuración está en
`src/test/resources/application.properties`:

```properties
spring.datasource.url=jdbc:h2:mem:testdb
spring.jpa.hibernate.ddl-auto=create-drop
```
