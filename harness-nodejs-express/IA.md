# IA

Actúa como orquestador según CLAUDE.md.

## Workflow

1. Lee `feature_list.json` y encuentra la primera feature con status `"pending"`.
2. Marca esa feature como `"in_progress"`.
3. Actualiza `progress/current.md` con la feature en curso y un plan breve.
4. Implementa la feature siguiendo `docs/architecture.md` y `docs/conventions.md`.
5. Crea los tests según `docs/conventions.md` (unit tests en `tests/unit/` con mocks de **Jest**, integración con PostgreSQL real, funcionales con **supertest**).
6. Ejecuta `npm test` para validar.
7. Si los tests pasan, marca la feature como `"done"`.
8. Actualiza `progress/history.md` con el resumen de la sesión.
9. Repite desde el paso 1 hasta completar todas las features.

Comienza ahora con la feature 1.
