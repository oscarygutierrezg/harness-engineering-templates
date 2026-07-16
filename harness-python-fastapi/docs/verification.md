# Verificación del proyecto

## Checklist antes de considerar una feature "done"

### 1. Tests

- [ ] Tests unitarios escritos y pasando
- [ ] Tests de integración (si aplica)
- [ ] Tests funcionales (E2E con httpx) para endpoints nuevos
- [ ] Cobertura >= 80% en código nuevo

### 2. Código

- [ ] Type hints en TODAS las funciones (obligatorio para FastAPI)
- [ ] Docstrings en funciones/clases públicas
- [ ] Sin código comentado o TODOs pendientes
- [ ] Código formateado con `black`
- [ ] Imports ordenados con `isort`
- [ ] Async/await usado correctamente

### 3. Documentación

- [ ] README actualizado (si aplica)
- [ ] docs/architecture.md actualizado (si cambia estructura)
- [ ] docs/conventions.md actualizado (si hay nuevas reglas)
- [ ] progress/current.md refleja el estado
- [ ] OpenAPI docs accesibles en `/docs` y `/redoc`

### 4. Ejecución

- [ ] `./init.sh` pasa sin errores
- [ ] `pytest tests/` pasa completamente
- [ ] No hay warnings de deprecación
- [ ] La app arranca: `uvicorn src.main:app --reload`

### 5. Seguridad

- [ ] No hay secrets hardcodeados
- [ ] Variables sensibles están en `.env`
- [ ] `.env` está en `.gitignore`
- [ ] Validación automática de entrada (Pydantic)

## Comandos de verificación rápida

```bash
# Tests
pytest tests/ -v --cov=src --cov-report=term-missing

# Formato
black src/ tests/ --check
isort src/ tests/ --check-only

# Type checking (opcional pero recomendado)
mypy src/

# Arrancar app
uvicorn src.main:app --reload --host 0.0.0.0 --port 8000
```

## Criterio de "done"

Una feature está **done** cuando:
1. Todos los tests pasan ✅
2. Código cumple convenciones ✅
3. Documentación actualizada ✅
4. Sin bloqueos técnicos ✅
5. Revisión de código completada ✅
6. OpenAPI docs generadas correctamente ✅
