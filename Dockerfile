FROM node:20-alpine AS build

WORKDIR /app

COPY frontend/package.json frontend/yarn.lock ./
RUN npm install --legacy-peer-deps

COPY frontend/ .
RUN npm run build

FROM node:20-alpine
RUN npm install -g serve
WORKDIR /app
COPY --from=build /app/build ./build

CMD ["sh", "-c", "serve -s build -p ${PORT:-3000}"]
