FROM node:24-bookworm-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends openssl && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run generate && npm run build
FROM build AS migration
USER node
CMD ["npm", "run", "db:migrate"]
FROM build AS runtime
RUN npm prune --omit=dev
ENV NODE_ENV=production
USER node
CMD ["node", "dist/server.js"]
