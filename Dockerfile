# Stage 1: install dependencies
FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json ./
# mkdir: npm creates no node_modules when there are no dependencies
RUN npm ci --omit=dev && mkdir -p node_modules

# Stage 2: runtime
FROM node:20-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY --from=build /app/node_modules ./node_modules
COPY src ./src
USER node
EXPOSE 3000
CMD ["node", "src/server.js"]