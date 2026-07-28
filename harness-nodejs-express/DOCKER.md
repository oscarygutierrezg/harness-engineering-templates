# Docker — Node.js/Express

Este proyecto incluye soporte Docker con multi-stage builds para optimizar el tamaño de la imagen.

## 📦 Construcción de imagen

### Build básico

```bash
docker build -t mi-app-express:latest .
```

### Build con etiquetas

```bash
docker build -t mi-app-express:1.0.0 -t mi-app-express:latest .
```

## 🚀 Ejecución

### Modo básico

```bash
docker run -p 3000:3000 mi-app-express:latest
```

### Con variables de entorno

```bash
docker run -p 3000:3000 \
  -e NODE_ENV=production \
  -e DATABASE_URL=postgresql://user:pass@host/db \
  mi-app-express:latest
```

### Con volumen (desarrollo)

```bash
docker run -p 3000:3000 \
  -v $(pwd)/src:/app/src \
  mi-app-express:latest
```

## 🐳 Docker Compose

Ejemplo de `docker-compose.yml`:

```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - DATABASE_URL=postgresql://postgres:postgres@db:5432/mydb
      - DB_HOST=db
      - DB_PORT=5432
      - DB_USER=postgres
      - DB_PASSWORD=postgres
      - DB_NAME=mydb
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

- **Base Node Alpine**: ~50-60 MB
- **Con dependencias**: ~150-200 MB
- **Final (multi-stage)**: ~120-180 MB

### Stages

1. **base**: Node 20 Alpine
2. **builder**: Instalación de dependencias de producción (`npm ci --omit=dev`)
3. **runtime**: Imagen final ligera con solo `node_modules`, `src/`, `migrations/` y `knexfile.js`

## 🔍 Health Check

La imagen incluye un health check:

```bash
# Verificar estado del contenedor
docker ps

# Ver logs del health check
docker inspect --format='{{json .State.Health}}' <container_id>
```

## 🗄️ Migraciones en Docker

Las migraciones no se ejecutan automáticamente al arrancar el contenedor
(para evitar condiciones de carrera con réplicas). Ejecútalas explícitamente:

```bash
docker run --rm \
  -e DATABASE_URL=postgresql://user:pass@host/db \
  mi-app-express:latest \
  npx knex migrate:latest
```

## 🛠️ Optimizaciones

### Cache de layers

```bash
# Build con cache
docker build -t mi-app-express .

# Build sin cache (forzar rebuild)
docker build --no-cache -t mi-app-express .
```

### Build para producción

```bash
docker build \
  --build-arg NODE_ENV=production \
  -t mi-app-express:prod \
  .
```

## 🔐 Buenas prácticas

- ✅ Multi-stage build para reducir tamaño
- ✅ `.dockerignore` para excluir archivos innecesarios (`node_modules`, tests, docs)
- ✅ Health check configurado
- ✅ `npm ci --omit=dev` para instalaciones reproducibles sin devDependencies
- ✅ Variables de entorno para configuración (nunca secrets hardcodeados)
- ✅ Alpine Linux para imagen ligera

## 🧪 Testing en Docker

```bash
# Build imagen con devDependencies para test
docker build -t mi-app-express:test --target builder .

# Ejecutar tests
docker run --rm mi-app-express:test npm test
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
docker run --network app-network -p 3000:3000 mi-app-express
```

## 🔄 Actualizaciones

```bash
# Rebuild después de cambios
docker build -t mi-app-express:latest .

# Recrear contenedor
docker stop <container_id>
docker rm <container_id>
docker run -p 3000:3000 mi-app-express:latest
```
