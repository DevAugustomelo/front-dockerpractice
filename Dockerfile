# Build stage
FROM node:20-alpine AS builder

WORKDIR /app

# Install dependencies based on package-lock.json for reproducible builds
COPY package*.json ./
RUN npm ci

# Copy source and build app
COPY . .
RUN npm run build

# Production stage
FROM nginx:stable-alpine

# Use custom nginx config and copy built files
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
