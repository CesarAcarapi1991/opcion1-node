# -------- STAGE 1: Build --------
FROM node:18-alpine AS builder

# Crear directorio de trabajo
WORKDIR /app

# Copiar archivos necesarios
COPY package*.json ./

# Instalar solo dependencias necesarias para build
RUN npm install --only=production

# Copiar el resto del código
COPY . .

# -------- STAGE 2: Producción --------
FROM node:18-alpine

# Crear usuario no-root
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Crear directorio de trabajo
WORKDIR /app

# Copiar solo lo necesario desde el builder
COPY --from=builder /app /app

# Usar solo dependencias de producción
ENV NODE_ENV=production

# Puerto configurable (por defecto 3000)
ENV PORT=3000

# Exponer el puerto (documentado)
EXPOSE 3000

# Metadata
LABEL maintainer="Cesar Alejandro Acarapi Calderon"
LABEL org.opencontainers.image.source="https://github.com/CesarAcarapi1991/opcion1-node.git"
LABEL org.opencontainers.image.description="Aplicación Node.js con Express optimizada para producción"

# Healthcheck (opcional pero recomendado)
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:$PORT/ || exit 1

# Cambiar a usuario no-root
USER appuser

# Comando de inicio
CMD ["node", "index.js"]