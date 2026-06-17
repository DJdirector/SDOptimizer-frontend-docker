# --- Builder stage ---
FROM node:22-alpine AS builder

# VITE_API_URL is baked into the static bundle at build time.
# Pass it with: docker build --build-arg VITE_API_URL=http://your-backend:8000 .
ARG VITE_API_URL=http://localhost:8000
ENV VITE_API_URL=${VITE_API_URL}

WORKDIR /app

# Copy lockfile and manifest first to leverage layer caching.
COPY package.json package-lock.json ./

# Reproducible install from the lockfile.
RUN npm ci

# Copy the rest of the source.
COPY . .

# Type-check + compile.
RUN npm run build

# --- Runtime stage --- 
FROM nginx:1.27-alpine AS runtime

# Remove the default nginx static content.
RUN rm -rf /usr/share/nginx/html/*

# Copy the compiled bundle from the builder.
COPY --from=builder /app/dist /usr/share/nginx/html

# Nginx config: serve the SPA and handle client-side routing correctly.
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
