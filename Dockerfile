FROM node:22.23.5-alpine3.24 AS dev-env

RUN apk add --no-cache \
  build-base pkgconf \
  openssl-dev icu-dev \
  cargo \
  && mkdir -p /workspace /home/node/.cargo/registry /home/node/.cargo/git /home/node/target \
  && chown -R node:node /workspace /home/node/.cargo /home/node/target

USER node
WORKDIR /workspace

ENV PATH="/home/node/.cargo/bin:${PATH}"
RUN cargo install just --version 1.58.0 --locked \
  && cargo install sea-orm-cli@^2.0 --locked

ENV DOCKERIZED=1

ENV FRONTEND_HOST="0.0.0.0"
ENV BACKEND_HOST="0.0.0.0"
ENV ENGINE_HOST="0.0.0.0"
ENV DATABASE_HOST="db"

EXPOSE 3000 3001 4200
CMD ["/bin/sh"]
