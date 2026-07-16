# Verificación de cambios

## Checklist antes de marcar feature como `done`

### 1. Compilación limpia
```bash
mvn clean compile
```
- ✅ Sin errores de compilación
- ✅ Sin warnings críticos

### 2. Tests pasando
```bash
mvn test
```
- ✅ Todos los tests en verde
- ✅ Cobertura mínima: 80% en domain y application layers

### 3. Código sigue convenciones

#### Domain Layer
- ✅ Entidades son POJOs puros (sin @Entity, sin Spring)
- ✅ Use cases son interfaces simples
- ✅ Repository ports son interfaces en domain
- ✅ Sin dependencias de infrastructure

#### Application Layer
- ✅ Services implementan use cases
- ✅ Constructor injection (no @Autowired)
- ✅ Usa domain ports (no implementaciones directas)

#### Infrastructure Layer
- ✅ JPA entities separadas de domain models
- ✅ Mappers toDomain() y fromDomain()
- ✅ Adapters implementan domain ports
- ✅ Controllers inyectan use cases (no services)

### 4. Tests adecuados

#### Unit Tests (domain + application)
- ✅ Sin @SpringBootTest
- ✅ Usa mocks para dependencies
- ✅ Fast (< 100ms cada test)

#### Integration Tests (infrastructure)
- ✅ Usa @DataJpaTest o @WebMvcTest
- ✅ Contexto Spring mínimo
- ✅ Testa solo el adapter

#### Functional Tests (end-to-end)
- ✅ @SpringBootTest con RANDOM_PORT
- ✅ Testa flujo completo
- ✅ Usa TestRestTemplate o REST Assured

### 5. Documentación actualizada

- ✅ README.md refleja nuevas features
- ✅ docs/architecture.md actualizado si cambia estructura
- ✅ Comentarios en código complejo
- ✅ feature_list.json actualizado

### 6. Arquitectura hexagonal respetada

```bash
# Verificar dependencias
mvn dependency:tree
```

Verificar que:
- ✅ Domain NO importa infrastructure ni application
- ✅ Application solo importa domain
- ✅ Infrastructure puede importar ambas

### 7. Endpoints funcionan

Si es feature de REST API:
```bash
# Iniciar app
mvn spring-boot:run

# Probar endpoints (en otra terminal)
curl http://localhost:8080/api/notes
```

- ✅ Endpoints responden correctamente
- ✅ Status codes apropiados (200, 201, 404, etc.)
- ✅ JSON bien formado
- ✅ Validaciones funcionan

### 8. Base de datos

- ✅ Migraciones aplicadas (si aplica)
- ✅ Schema correcto en H2
- ✅ Seeds de datos funcionan

### 9. Manejo de errores

- ✅ Excepciones de dominio se lanzan apropiadamente
- ✅ GlobalExceptionHandler captura y formatea errores
- ✅ Mensajes de error son claros

### 10. Performance básica

- ✅ Queries N+1 evitadas
- ✅ Índices en campos de búsqueda
- ✅ Sin memory leaks obvios

## Comandos útiles

### Verificación rápida
```bash
# Todo en uno
./init.sh && mvn clean test
```

### Ejecutar solo tests rápidos (unit)
```bash
mvn test -Dtest="*Test" -DfailIfNoTests=false
```

### Ejecutar solo integration tests
```bash
mvn test -Dtest="*IntegrationTest" -DfailIfNoTests=false
```

### Ejecutar solo functional tests
```bash
mvn test -Dtest="*FunctionalTest" -DfailIfNoTests=false
```

### Ver cobertura
```bash
mvn jacoco:report
# Ver en: target/site/jacoco/index.html
```

### Verificar dependencias circulares
```bash
mvn dependency:analyze
```

## Debugging

### Ver logs de tests
```bash
mvn test -X
```

### Ejecutar un solo test
```bash
mvn test -Dtest=NoteServiceTest
```

### Debugear application
```bash
mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=5005"
```

## Red flags 🚩

Indicadores de que algo está mal:

- 🚩 Domain importa Spring o JPA
- 🚩 Controllers tienen lógica de negocio
- 🚩 Tests requieren base de datos real
- 🚩 JPA entities usadas como domain models
- 🚩 Use cases no son interfaces
- 🚩 Adapters no implementan ports
- 🚩 Field injection (@Autowired)
- 🚩 Tests sin asserts
- 🚩 Código comentado
- 🚩 Warnings de compilación ignorados

## Criterios de aceptación

Una feature está **DONE** cuando:

1. ✅ Código compila sin errores
2. ✅ Todos los tests pasan
3. ✅ Sigue arquitectura hexagonal estrictamente
4. ✅ Tiene tests en las 3 capas (unit, integration, functional)
5. ✅ Documentación actualizada
6. ✅ Sin red flags
7. ✅ Revisado por reviewer agent

## Template de validación

Copiar y llenar antes de marcar `done`:

```markdown
## Feature: [nombre]

### Compilación
- [ ] mvn clean compile ✅

### Tests
- [ ] Unit tests: X pasando
- [ ] Integration tests: X pasando
- [ ] Functional tests: X pasando
- [ ] Cobertura: X%

### Arquitectura
- [ ] Domain sin dependencias ✅
- [ ] Ports definidos ✅
- [ ] Adapters implementados ✅

### Funcionalidad
- [ ] Endpoints funcionan ✅
- [ ] Validaciones OK ✅
- [ ] Errores manejados ✅

### Reviewer
- [ ] Aprobado por reviewer agent
```
