# Verificación del proyecto

## Checklist antes de considerar una feature "done"

### 1. Tests

- [ ] Tests unitarios escritos y pasando
- [ ] Tests de integración contra PostgreSQL real (si toca `models/`)
- [ ] Tests funcionales (E2E con supertest) para endpoints nuevos
- [ ] Cobertura >= 80% en código nuevo

### 2. Código

- [ ] Sin código comentado o TODOs pendientes
- [ ] Código formateado con `prettier`
- [ ] Sin errores de `eslint`
- [ ] Sin `console.log()` de debug

### 3. Base de datos

- [ ] Toda tabla/columna nueva tiene su migración en `migrations/`
- [ ] La migración tiene su `down()` simétrico (rollback funciona)
- [ ] `knex migrate:latest` corre sin errores en un entorno limpio

### 4. Documentación

- [ ] README actualizado (si aplica)
- [ ] docs/architecture.md actualizado (si cambia estructura)
- [ ] docs/conventions.md actualizado (si hay nuevas reglas)
- [ ] progress/current.md refleja el estado

### 5. Ejecución

- [ ] `./init.sh` pasa sin errores
- [ ] `npm test` pasa completamente
- [ ] No hay warnings de dependencias obsoletas relevantes
- [ ] La app arranca sin errores: `npm start`

### 6. Seguridad

- [ ] No hay secrets hardcodeados
- [ ] Variables sensibles están en `.env`
- [ ] `.env` está en `.gitignore`
- [ ] Validación de entrada implementada (Joi) en todos los endpoints de escritura
- [ ] Queries construidas con Knex (parámetros bindeados), nunca concatenación de strings SQL

## Comandos de verificación rápida

```bash
# Tests
npm test -- --coverage

# Formato y lint
npx prettier --check src/ tests/
npx eslint src/ tests/

# Migraciones
npx knex migrate:latest
npx knex migrate:rollback

# Arrancar app
npm start
```

## Criterio de "done"

Una feature está **done** cuando:
1. Todos los tests pasan ✅
2. Código cumple convenciones ✅
3. Migraciones aplican y revierten sin error ✅
4. Documentación actualizada ✅
5. Sin bloqueos técnicos ✅
6. Revisión de código completada ✅
