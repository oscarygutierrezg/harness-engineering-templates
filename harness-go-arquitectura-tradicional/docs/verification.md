# Verificación del proyecto

## Checklist antes de considerar una feature "done"

### 1. Tests

- [ ] Tests unitarios escritos y pasando
- [ ] Tests de integración (si aplica)
- [ ] Tests funcionales (E2E) para endpoints nuevos
- [ ] Cobertura >= 80% en código nuevo
- [ ] `go test ./... -race` pasa sin errores

### 2. Código

- [ ] `gofmt` aplicado a todo el código
- [ ] `go vet` sin warnings
- [ ] `golint` o `staticcheck` sin issues críticos
- [ ] Sin código comentado o TODOs pendientes
- [ ] Documentación en comentarios de funciones públicas

### 3. Documentación

- [ ] README actualizado (si aplica)
- [ ] docs/architecture.md actualizado (si cambia estructura)
- [ ] docs/conventions.md actualizado (si hay nuevas reglas)
- [ ] progress/current.md refleja el estado

### 4. Ejecución

- [ ] `./init.sh` pasa sin errores
- [ ] `go build` compila sin errores
- [ ] `go test ./...` pasa completamente
- [ ] La app arranca: `go run main.go`

### 5. Seguridad

- [ ] No hay secrets hardcodeados
- [ ] Variables sensibles están en variables de entorno
- [ ] Validación de entrada implementada
- [ ] Context timeout configurado

## Comandos de verificación rápida

```bash
# Formateo
gofmt -w .

# Linting
go vet ./...
staticcheck ./...

# Tests
go test ./... -v
go test ./... -cover
go test ./... -race

# Build
go build -o bin/app

# Ejecutar
go run main.go
```

## Criterio de "done"

Una feature está **done** cuando:
1. Todos los tests pasan ✅
2. Código cumple convenciones ✅
3. Documentación actualizada ✅
4. Sin bloqueos técnicos ✅
5. Revisión de código completada ✅
6. Build exitoso sin warnings ✅
