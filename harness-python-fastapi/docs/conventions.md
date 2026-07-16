# Convenciones de código — FastAPI

## Estilo

- **PEP 8**: Estándar oficial de Python
- **Black**: Auto-formateador (line length 100)
- **isort**: Ordenar imports automáticamente
- **Type hints OBLIGATORIOS**: FastAPI los requiere

## Nomenclatura

- **Archivos**: `snake_case.py`
- **Clases**: `PascalCase`
- **Funciones/variables**: `snake_case`
- **Constantes**: `UPPER_SNAKE_CASE`
- **Routers**: Nombre plural, sin sufijo (ej: `users.py` para `/api/users`)

## Organización de imports

```python
# Standard library
import os
from typing import List

# Third-party
from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession

# Local
from src.models import User
from src.schemas import UserCreate, UserResponse
from src.services import user_service
from src.dependencies import get_db
```

## Async/await

- **Siempre** usar `async def` para endpoints
- **Siempre** usar `await` para operaciones IO (DB, HTTP, archivos)
- Sessions de DB deben ser async: `AsyncSession`

## Schemas (Pydantic)

- Un schema por operación: `UserCreate`, `UserUpdate`, `UserResponse`
- Heredar de `BaseModel`
- Usar `ConfigDict` para configuración (ej: `from_attributes=True`)

## Manejo de errores

- Usar `HTTPException` para errores estándar
- Status codes semánticos: 400 (bad request), 404 (not found), 422 (validation)
- Exception handlers custom si es necesario

## Testing

- **Unit tests**: Un test por función/método
- **Integration tests**: Testear capas completas (service + model)
- **Functional tests**: E2E con `httpx.AsyncClient`
- Usar **fixtures async** de pytest en `conftest.py`
- Cobertura mínima: 80%

## Dependency Injection

- Definir dependencies en `dependencies.py`
- Usar `Depends()` en path operations
- Ejemplo: `db: AsyncSession = Depends(get_db)`

## Configuración

- Usar `pydantic-settings` para configuración
- Variables de entorno tipadas
- Secrets en variables de entorno, NO en código

## Commits

- Formato: `tipo: descripción breve`
- Tipos: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`
- Ejemplo: `feat: agregar endpoint async de creación de usuarios`
