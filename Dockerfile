# syntax=docker/dockerfile:1

FROM node:26-alpine

ENV NODE_ENV=production
WORKDIR /app

# Install dependencies first so this layer is cached when only source changes.
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --ignore-scripts && npm cache clean --force

COPY index.js ./

# Run as the unprivileged user that ships with the official Node image.
USER node

ENTRYPOINT ["node", "index.js"]
