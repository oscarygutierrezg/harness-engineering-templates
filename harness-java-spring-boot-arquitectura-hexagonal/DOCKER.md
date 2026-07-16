# Docker - Build y Deploy

## Construcción de imagen

```bash
# Build de la imagen
docker build -t mi-proyecto:latest .

# Build con nombre personalizado
docker build -t mycompany/mi-proyecto:1.0.0 .

# Build con caché optimizado
docker build --target builder -t mi-proyecto-builder .
docker build --cache-from mi-proyecto-builder -t mi-proyecto:latest .
```

## Ejecución local

```bash
# Ejecutar contenedor
docker run -p 8080:8080 mi-proyecto:latest

# Ejecutar con variables de entorno
docker run -p 8080:8080 \
  -e SPRING_PROFILES_ACTIVE=prod \
  -e DATABASE_URL=jdbc:postgresql://db:5432/mydb \
  mi-proyecto:latest

# Ejecutar en modo detached
docker run -d -p 8080:8080 --name mi-app mi-proyecto:latest

# Ver logs
docker logs -f mi-app

# Detener contenedor
docker stop mi-app
docker rm mi-app
```

## Docker Compose (ejemplo)

Crea un archivo `docker-compose.yml`:

```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "8080:8080"
    environment:
      - SPRING_PROFILES_ACTIVE=prod
      - SPRING_DATASOURCE_URL=jdbc:postgresql://db:5432/mydb
      - SPRING_DATASOURCE_USERNAME=postgres
      - SPRING_DATASOURCE_PASSWORD=postgres
    depends_on:
      - db
    healthcheck:
      test: ["CMD", "wget", "--spider", "http://localhost:8080/actuator/health"]
      interval: 30s
      timeout: 3s
      retries: 3
  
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

Ejecutar con Docker Compose:

```bash
# Iniciar servicios
docker-compose up -d

# Ver logs
docker-compose logs -f app

# Detener servicios
docker-compose down

# Detener y eliminar volúmenes
docker-compose down -v
```

## Características del Dockerfile

### ✅ Multi-stage build
- **Stage 1 (builder)**: Compila con Maven + JDK 21
- **Stage 2 (runtime)**: Ejecuta con JRE 21 Alpine (imagen ligera)

### ✅ Seguridad
- Usuario no-root (`spring:spring`)
- Imagen Alpine (superficie de ataque reducida)

### ✅ Optimización
- Solo copia el JAR final (no todo el target/)
- `-DskipTests` para builds rápidos (ejecutar tests en CI)

### ✅ Health check
- Endpoint: `/actuator/health`
- Intervalo: 30s
- Timeout: 3s

### ✅ Compatible con Java y Kotlin
- Funciona automáticamente con ambos lenguajes
- Maven maneja la compilación de Kotlin transparentemente

## Tamaño de imagen

```bash
# Ver tamaño de imagen
docker images mi-proyecto:latest

# Imagen aproximada:
# - Con Alpine JRE 21: ~200-250 MB
# - Con Debian JRE 21: ~350-400 MB
```

## Variables de entorno importantes

```bash
# Profile de Spring
-e SPRING_PROFILES_ACTIVE=prod

# Base de datos
-e SPRING_DATASOURCE_URL=jdbc:postgresql://host:5432/db
-e SPRING_DATASOURCE_USERNAME=user
-e SPRING_DATASOURCE_PASSWORD=pass

# Puerto (si quieres cambiar el default 8080)
-e SERVER_PORT=9090

# JVM tuning (descomentar ENTRYPOINT alternativo en Dockerfile)
# -XX:MaxRAMPercentage=75.0
```

## Push a registry

```bash
# Docker Hub
docker tag mi-proyecto:latest username/mi-proyecto:1.0.0
docker push username/mi-proyecto:1.0.0

# GitHub Container Registry
docker tag mi-proyecto:latest ghcr.io/username/mi-proyecto:1.0.0
docker push ghcr.io/username/mi-proyecto:1.0.0

# AWS ECR
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin 123456789.dkr.ecr.us-east-1.amazonaws.com
docker tag mi-proyecto:latest 123456789.dkr.ecr.us-east-1.amazonaws.com/mi-proyecto:1.0.0
docker push 123456789.dkr.ecr.us-east-1.amazonaws.com/mi-proyecto:1.0.0
```

## Troubleshooting

### Problema: Health check falla
```bash
# Verificar que actuator esté habilitado en pom.xml
# Debería tener: spring-boot-starter-actuator

# Verificar endpoint manualmente
docker exec -it mi-app wget -qO- http://localhost:8080/actuator/health
```

### Problema: Imagen muy grande
```bash
# Limpiar capas no usadas
docker image prune

# Multi-stage build ya optimiza el tamaño
# Para más optimización, considera:
# - Usar jlink para crear JRE custom
# - Usar GraalVM native image
```

### Problema: Build lento
```bash
# Usar buildkit para paralelizar
DOCKER_BUILDKIT=1 docker build -t mi-proyecto .

# Cachear dependencias Maven (agregar antes de COPY src)
# COPY pom.xml .
# RUN mvn dependency:go-offline
# COPY src ./src
```
