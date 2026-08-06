FROM node:20-alpine

# Upgrade all Alpine packages to get latest security patches
RUN apk upgrade --no-cache

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY app/ ./app/

EXPOSE 3000

CMD ["node", "app/server.js"]
