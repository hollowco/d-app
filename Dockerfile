FROM node:20-alpine AS builder

ENV APP_DIR=/var/www/app

WORKDIR ${APP_DIR}

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

FROM node:20.10.0-bullseye-slim

ENV APP_DIR=/var/www/app

WORKDIR ${APP_DIR}

COPY --from=builder ${APP_DIR}/dist ./dist
COPY ./package*.json .
RUN npm ci --omit=dev

COPY ./.env ./.env
COPY ./docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh

EXPOSE 3000

ENTRYPOINT ["docker-entrypoint.sh"]