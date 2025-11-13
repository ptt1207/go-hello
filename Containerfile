#--- Stage 1: Building the applocation ---
FROM node:20 AS builder
WORKDIR /app
COPY . .
RUN npm install && npm run build

#--- Stage 2: Serve the application  ---
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html




