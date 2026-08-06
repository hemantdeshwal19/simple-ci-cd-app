FROM node:20-alpine

WORKDIR /app

COPY package*.json ./

# Install production dependencies only — removes all dev vuln surface
RUN npm ci --omit=dev

COPY app/ ./app/

EXPOSE 3000

CMD ["node", "app/server.js"]
