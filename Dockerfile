# Stage 1: Build the React frontend
FROM node:18-alpine AS build

WORKDIR /app

# Copy package files
COPY frontend/package.json frontend/package-lock.json ./

# Install dependencies
RUN npm install

# Copy the rest of the frontend code
COPY frontend/ ./

# Set empty backend URL so API calls use relative paths (not needed for static)
ENV REACT_APP_BACKEND_URL=""

# Build the production bundle
RUN npm run build

# Stage 2: Serve with a lightweight Node.js server
FROM node:18-alpine AS production

WORKDIR /app

# Install serve globally
RUN npm install -g serve@14

# Copy build output from stage 1
COPY --from=build /app/build ./build

# Railway sets PORT automatically
ENV PORT=3000

EXPOSE 3000

# Serve the static build with SPA fallback
CMD sh -c "serve -s build -l tcp://0.0.0.0:$PORT"
