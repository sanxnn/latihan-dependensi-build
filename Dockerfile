FROM node:20.20.2-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --no-audit --no-fund
COPY index.js index.test.js eslint.config.js ./
COPY scripts ./scripts
RUN npm run lint && npm test && npm run build && npm prune --omit=dev --no-audit
FROM node:20.20.2-alpine
WORKDIR /app
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist
USER node
EXPOSE 3000
CMD ["node","dist/index.js"]
