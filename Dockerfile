# --- Client build stage ---
FROM node:22-bookworm-slim AS client-build
WORKDIR /app/client
ENV NG_CLI_ANALYTICS=false
COPY homepilot-client/package*.json ./
RUN npm ci
COPY homepilot-client/ ./
RUN npm run build

# --- Server build stage ---
FROM node:22-bookworm-slim AS server-build
WORKDIR /app/server
COPY homepilot-server/package*.json ./
RUN npm ci
COPY homepilot-server/ ./
RUN npm run build

# --- Runtime stage ---
FROM node:22-bookworm-slim AS runtime
WORKDIR /app
ENV NODE_ENV=production
COPY homepilot-server/package*.json ./
RUN npm ci --omit=dev
COPY --from=server-build /app/server/dist ./dist
COPY --from=server-build /app/server/*.traineddata ./
COPY --from=client-build /app/client/dist/homepilot-client/browser ./public
RUN mkdir -p uploads
EXPOSE 5050
CMD ["node", "dist/server.js"]
