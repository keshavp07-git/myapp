# Stage 1: Install dependencies
FROM node:20-alpine AS build

WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev


# Stage 2: Run application
FROM node:20-alpine

WORKDIR /app

COPY --from=build /app/node_modules ./node_modules
COPY --chown=node:node src ./src

# Run as non-root user
USER node

EXPOSE 3000

CMD ["node", "src/server.js"]