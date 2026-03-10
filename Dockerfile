# Stage dépendances communes
FROM node:20-alpine AS deps

WORKDIR /app

COPY package*.json ./
RUN npm ci --ignore-scripts

# Stage de développement (hot reload)
FROM deps AS dev

WORKDIR /app
COPY . .

EXPOSE 9000
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "9000"]

# Stage de build
FROM deps AS build

# Copier les sources puis builder via la CLI locale du projet
COPY . .
RUN npm run build

# Stage de production avec Nginx
FROM nginx:stable-alpine AS production

COPY --from=build /app/dist/spa /usr/share/nginx/html

# Configuration Nginx pour SPA
RUN echo 'server { \
    listen 80; \
    location / { \
        root /usr/share/nginx/html; \
        try_files $uri $uri/ /index.html; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"] 
