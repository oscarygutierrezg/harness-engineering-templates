# Convenciones de código — Go

## Estilo

- **gofmt**: Formateo automático (ejecutar siempre)
- **golint / staticcheck**: Linters recomendados
- **Effective Go**: Guía oficial de estilo
- **Line length**: Preferir < 120 caracteres

## Nomenclatura

- **Archivos**: `snake_case.go`
- **Paquetes**: lowercase, singular (ej: `handler`, `service`)
- **Structs/Interfaces**: `PascalCase`
- **Funciones/variables**: `camelCase` (privado) o `PascalCase` (público)
- **Constantes**: `PascalCase` o `UPPER_SNAKE_CASE`

## Organización de imports

```go
import (
    // Standard library
    "context"
    "fmt"
    "net/http"

    // External dependencies
    "github.com/gin-gonic/gin"
    "gorm.io/gorm"

    // Local packages
    "{{MODULE_NAME}}/src/models"
    "{{MODULE_NAME}}/src/services"
)
```

## Manejo de errores

- Siempre verificar errores: `if err != nil`
- Propagar errores hacia arriba con contexto: `fmt.Errorf("...: %w", err)`
- Usar errores custom para casos de negocio
- No usar `panic` excepto en init o errores irrecuperables

## Interfaces

- Definir interfaces en el paquete consumidor
- Interfaces pequeñas (1-3 métodos)
- Ejemplo: `type ItemRepository interface { ... }`

## Testing

- **Unit tests**: `_test.go` en el mismo paquete
- **Table-driven tests**: Usar slices de test cases
- **Mocks**: Interfaces + implementaciones mock
- **Coverage**: Apuntar a >= 80%

## Context

- Siempre pasar `context.Context` como primer parámetro en I/O
- Respetar cancelaciones: `ctx.Done()`
- Propagar context en toda la cadena de llamadas

## Configuración

- Variables de entorno con valores por defecto
- Struct de config centralizada
- No hardcodear secrets

## Commits

- Formato: `tipo: descripción breve`
- Tipos: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`
- Ejemplo: `feat: agregar endpoint de creación de items`
