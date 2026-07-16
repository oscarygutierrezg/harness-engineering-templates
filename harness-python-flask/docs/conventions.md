# Convenciones de código — Flask

## Estilo

- **PEP 8**: Estándar oficial de Python
- **Black**: Auto-formateador (line length 100)
- **isort**: Ordenar imports automáticamente
- **Typing hints**: Obligatorio para funciones públicas

## Nomenclatura

- **Archivos**: `snake_case.py`
- **Clases**: `PascalCase`
- **Funciones/variables**: `snake_case`
- **Constantes**: `UPPER_SNAKE_CASE`
- **Blueprints**: Nombre singular, sufijo `_bp` (ej: `user_bp`)

## Organización de imports

```python
# Standard library
import os
from typing import List

# Third-party
from flask import Blueprint, jsonify
from sqlalchemy import Column, Integer

# Local
from src.models import User
from src.services import user_service
```

## Manejo de errores

- Usar `abort()` para errores HTTP estándar
- Definir custom exceptions en `src/exceptions.py`
- Registrar error handlers en el factory

## Testing

- **Unit tests**: Un test por función/método
- **Integration tests**: Testear capas completas (service + model)
- **Functional tests**: E2E con test client de Flask
- Usar **fixtures** de pytest en `conftest.py`
- Cobertura mínima: 80%

## Configuración

- Variables de entorno en `.env` (nunca commitear)
- Secrets en variables de entorno, NO en código
- Configuraciones por clase (Development, Testing, Production)

## Commits

- Formato: `tipo: descripción breve`
- Tipos: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`
- Ejemplo: `feat: agregar endpoint de creación de usuarios`
