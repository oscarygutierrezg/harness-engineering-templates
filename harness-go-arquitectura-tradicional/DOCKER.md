# Docker — Go

Soporte Docker con multi-stage builds para optimizar el tamaño de la imagen.

## 📦 Construcción

```bash
docker build -t mi-app-go:latest .
```

## 🚀 Ejecución

```bash
# Básico
docker run -p 8080:8080 mi-app-go:latest

# Con variables de entorno
docker run -p 8080:8080 \
  -e DATABASE_URL=postgres://user:pass@host/db \
  -e PORT=8080 \
  mi-app-go:latest
```

## 🐳 Docker Compose

```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "8080:8080"
    environment:
      - DATABASE_URL=postgres://postgres:postgres@db:5432/mydb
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
- **Builder (golang:1.21-alpine)**: ~300 MB (solo build)
- **Runtime (alpine:latest)**: ~15-20 MB
- **Binary Go**: ~5-10 MB
- **Total final**: ~20-30 MB ⚡

### Optimizaciones
- Multi-stage build
- CGO_ENABLED=0 (static binary)
- Alpine Linux (imagen mínima)
- Health check incluido

## 🔍 Health Check

```bash
docker ps
docker inspect --format='{{json .State.Health}}' <container_id>
```

## 🛠️ Build para producción

```bash
docker build \
  --build-arg GO_VERSION=1.21 \
  -t mi-app-go:prod \
  .
```

## 📝 Logs

```bash
docker logs <container_id>
docker logs -f <container_id>
```
