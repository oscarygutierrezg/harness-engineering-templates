# Docker — FastAPI

Este proyecto incluye soporte Docker con multi-stage builds para optimizar el tamaño de la imagen.

## 📦 Construcción de imagen

### Build básico

```bash
docker build -t mi-app-fastapi:latest .
```

### Build con etiquetas

```bash
docker build -t mi-app-fastapi:1.0.0 -t mi-app-fastapi:latest .
```

## 🚀 Ejecución

### Modo básico

```bash
docker run -p 8000:8000 mi-app-fastapi:latest
```

### Con variables de entorno

```bash
docker run -p 8000:8000 \
  -e DATABASE_URL=postgresql+asyncpg://user:pass@host/db \
  mi-app-fastapi:latest
```

### Con volumen (desarrollo)

```bash
docker run -p 8000:8000 \
  -v $(pwd)/src:/app/src \
  mi-app-fastapi:latest
```

## 🐳 Docker Compose

Ejemplo de `docker-compose.yml`:

```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "8000:8000"
    environment:
      - DATABASE_URL=postgresql+asyncpg://postgres:postgres@db:5432/mydb
    depends_on:
      - db
    volumes:
      - ./src:/app/src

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

- **Base Python Alpine**: ~50 MB
- **Con dependencias**: ~150-200 MB
- **Final (multi-stage)**: ~150-200 MB

### Stages

1. **base**: Python 3.11 Alpine + dependencias del sistema
2. **builder**: Instalación de paquetes Python
3. **runtime**: Imagen final ligera con solo lo necesario

## 🔍 Health Check

La imagen incluye un health check:

```bash
# Verificar estado del contenedor
docker ps

# Ver logs del health check
docker inspect --format='{{json .State.Health}}' <container_id>
```

## 🚀 Features de FastAPI en Docker

### Documentación OpenAPI

Accesible en:
- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc

### Modo desarrollo con auto-reload

```bash
docker run -p 8000:8000 \
  -v $(pwd)/src:/app/src \
  -e RELOAD=true \
  mi-app-fastapi \
  uvicorn src.main:app --host 0.0.0.0 --port 8000 --reload
```

## 🛠️ Optimizaciones

### Cache de layers

```bash
# Build con cache
docker build -t mi-app-fastapi .

# Build sin cache (forzar rebuild)
docker build --no-cache -t mi-app-fastapi .
```

### Build para producción

```bash
docker build \
  --build-arg WORKERS=4 \
  -t mi-app-fastapi:prod \
  .
```

Luego ejecutar con múltiples workers:

```bash
docker run -p 8000:8000 mi-app-fastapi:prod \
  uvicorn src.main:app --host 0.0.0.0 --port 8000 --workers 4
```

## 🔐 Buenas prácticas

- ✅ Multi-stage build para reducir tamaño
- ✅ `.dockerignore` para excluir archivos innecesarios
- ✅ Health check configurado
- ✅ Usuario non-root (opcional, agregar si es necesario)
- ✅ Variables de entorno para configuración
- ✅ Alpine Linux para imagen ligera
- ✅ Uvicorn como servidor ASGI

## 🧪 Testing en Docker

```bash
# Build imagen de test
docker build -t mi-app-fastapi:test --target builder .

# Ejecutar tests
docker run --rm mi-app-fastapi:test pytest tests/ -v
```

## 📝 Logs

```bash
# Ver logs del contenedor
docker logs <container_id>

# Seguir logs en tiempo real
docker logs -f <container_id>
```

## 🌐 Networking

```bash
# Crear network
docker network create app-network

# Ejecutar con network custom
docker run --network app-network -p 8000:8000 mi-app-fastapi
```

## ⚡ Performance

### Gunicorn + Uvicorn workers (producción)

Agregar a `requirements.txt`:
```
gunicorn==21.2.0
```

Ejecutar:
```bash
docker run -p 8000:8000 mi-app-fastapi \
  gunicorn src.main:app \
  --workers 4 \
  --worker-class uvicorn.workers.UvicornWorker \
  --bind 0.0.0.0:8000
```

## 🔄 Actualizaciones

```bash
# Rebuild después de cambios
docker build -t mi-app-fastapi:latest .

# Recrear contenedor
docker stop <container_id>
docker rm <container_id>
docker run -p 8000:8000 mi-app-fastapi:latest
```
