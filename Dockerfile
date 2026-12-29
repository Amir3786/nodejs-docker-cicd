# Stage 1: Build the application and install production dependencies
FROM node:26-alpine3.25 AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY app.js ./


# Stage 2: Create a minimal production image without npm
FROM alpine:3.25 AS runtime

# Update Alpine packages and install required runtime libraries
RUN apk upgrade --no-cache \
    && apk add --no-cache libstdc++ libatomic dumb-init \
    && addgroup -g 1000 node \
    && adduser -u 1000 -G node -s /bin/sh -D node \
    && mkdir -p /app \
    && chown node:node /app

WORKDIR /app

# Copy only the Node.js runtime and application files
COPY --from=builder /usr/local/bin/node /usr/local/bin/
COPY --from=builder /usr/local/bin/docker-entrypoint.sh /usr/local/bin/
COPY --from=builder --chown=node:node /app/node_modules ./node_modules
COPY --from=builder --chown=node:node /app/app.js ./app.js

# Start the application with a non-root user
ENV NODE_ENV=production
USER node

EXPOSE 3000

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["dumb-init", "node", "app.js"]
