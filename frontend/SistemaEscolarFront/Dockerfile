FROM node:22-alpine AS build
WORKDIR /app

COPY --from=oven/bun:1-alpine /usr/local/bin/bun /usr/local/bin/bun

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

COPY . .
RUN ./node_modules/.bin/ng build

FROM nginx:alpine AS final
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist/SistemaEscolarFront/browser /usr/share/nginx/html
EXPOSE 80
