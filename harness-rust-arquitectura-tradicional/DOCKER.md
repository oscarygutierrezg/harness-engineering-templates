# Docker — Rust

Soporte Docker con multi-stage builds y caching de dependencias.

## 📦 Construcción

```bash
docker build -t mi-app-rust:latest .
```

## 🚀 Ejecución

```bash
# Básico
docker run -p 8000:8000 mi-app-rust:latest

# Con variables de entorno
docker run -p 8000:8000 \
  -e DATABASE_URL=postgres://user:pass@host/db \
  -e RUST_LOG=info \
  mi-app-rust:latest
```

## 🐳 Docker Compose

```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "8000:8000"
    environment:
      - DATABASE_URL=postgres://postgres:postgres@db:5432/mydb
      - RUST_LOG=debug
    depends_on:
      - db

  db:
    image: postgres:15-alpine
    environment:
      - POSTGRES_DB=mydb
      - POSTGRES_USER=postgres
      - POSTGRES_PASSWORD=postgres
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```

## 📊 Información de la imagen

### Tamaño aproximado
- **Builder (rust:1.75-alpine)**: ~1.5 GB (solo build)
- **Runtime (alpine:latest)**: ~10 MB
- **Binary Rust**: ~5-15 MB
- **Total final**: ~20-30 MB ⚡

### Optimizaciones
- Multi-stage build con caching de dependencias
- Alpine Linux (imagen mínima)
- Release build optimizado
- Health check incluido
- Layer caching para dependencies

## 🔍 Health Check

```bash
docker ps
docker inspect --format='{{json .State.Health}}' <container_id>
```

## 🛠️ Build para producción

```bash
# Build optimizado
docker build \
  --build-arg RUSTFLAGS="-C target-cpu=native" \
  -t mi-app-rust:prod \
  .

# Con optimizaciones de tamaño
docker build \
  --build-arg RUSTFLAGS="-C strip=symbols" \
  -t mi-app-rust:small \
  .
```

## ⚡ Performance

El binary de Rust es extremadamente rápido y eficiente:
- Startup time: < 100ms
- Memory footprint: ~2-5 MB base
- CPU usage: mínimo en idle

## 📝 Logs

```bash
docker logs <container_id>
docker logs -f <container_id>

# Con formato estructurado (tracing)
docker logs <container_id> | jq
```

## 🧪 Testing en Docker

```bash
# Build imagen de test
docker build -t mi-app-rust:test --target builder .

# Ejecutar tests
docker run --rm mi-app-rust:test cargo test --release
```
