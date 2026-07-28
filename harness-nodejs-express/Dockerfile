# Base stage
FROM node:20-alpine AS base

WORKDIR /app

# Builder stage — instala dependencias de producción
FROM base AS builder

COPY package*.json ./
RUN npm ci --omit=dev

# Runtime stage — imagen final ligera
FROM node:20-alpine

WORKDIR /app

# Herramientas mínimas para el health check
RUN apk add --no-cache curl

# Copiar dependencias ya instaladas
COPY --from=builder /app/node_modules ./node_modules

# Copiar código de la aplicación
COPY package*.json ./
COPY knexfile.js ./
COPY migrations/ ./migrations/
COPY src/ ./src/

ENV NODE_ENV=production

# Exponer puerto
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:3000/health || exit 1

# Ejecutar aplicación
CMD ["node", "src/server.js"]
