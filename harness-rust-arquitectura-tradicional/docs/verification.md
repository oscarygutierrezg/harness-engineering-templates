# Verificación del proyecto

## Checklist antes de considerar una feature "done"

### 1. Tests

- [ ] Tests unitarios escritos y pasando
- [ ] Tests de integración async (si aplica)
- [ ] Tests funcionales (E2E) para endpoints nuevos
- [ ] Cobertura >= 80% en código nuevo
- [ ] `cargo test` pasa completamente

### 2. Código

- [ ] `cargo fmt` aplicado
- [ ] `cargo clippy` sin warnings
- [ ] `cargo check` pasa sin errores
- [ ] Sin código comentado o TODOs pendientes
- [ ] Documentación en comentarios de funciones públicas (`///`)

### 3. Documentación

- [ ] README actualizado (si aplica)
- [ ] docs/architecture.md actualizado (si cambia estructura)
- [ ] docs/conventions.md actualizado (si hay nuevas reglas)
- [ ] progress/current.md refleja el estado

### 4. Ejecución

- [ ] `./init.sh` pasa sin errores
- [ ] `cargo build` compila sin errores
- [ ] `cargo test` pasa completamente
- [ ] La app arranca: `cargo run`

### 5. Seguridad

- [ ] No hay secrets hardcodeados
- [ ] Variables sensibles en `.env`
- [ ] `.env` está en `.gitignore`
- [ ] Validación de entrada implementada
- [ ] Sin `unwrap()` o `expect()` en producción

## Comandos de verificación rápida

```bash
# Formateo
cargo fmt

# Linting
cargo clippy -- -D warnings

# Tests
cargo test
cargo test -- --nocapture

# Coverage (requiere tarpaulin)
cargo tarpaulin --out Html

# Build
cargo build --release

# Ejecutar
cargo run
```

## Criterio de "done"

Una feature está **done** cuando:
1. Todos los tests pasan ✅
2. Código cumple convenciones ✅
3. Documentación actualizada ✅
4. Sin bloqueos técnicos ✅
5. Revisión de código completada ✅
6. Build release exitoso ✅
7. Sin clippy warnings ✅
