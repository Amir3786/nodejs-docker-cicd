
# Step 1: Use Node.js 22 Alpine as the base image
FROM node:22-alpine

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy package files first
COPY package*.json ./

# Step 4: Install production dependencies only
RUN npm ci --omit=dev

# Step 5: Copy application source code
COPY --chown=node:node app.js ./

# Step 6: Run the application as a non-root user
USER node

# Step 7: Document the application port
EXPOSE 3000

# Step 8: Start the application
CMD ["node", "app.js"]
