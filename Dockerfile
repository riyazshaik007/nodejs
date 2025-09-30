# Stage 1: Build stage
FROM node:18-alpine AS build

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json first (better caching)
COPY package*.json ./

# Install dependencies
RUN npm install --production

# Copy rest of the code
COPY . .

# Stage 2: Run stage
FROM node:18-alpine

WORKDIR /app

# Copy only the built app from stage 1
COPY --from=build /app .

# Expose app port
EXPOSE 3000

# Start app
CMD ["npm", "start"]
