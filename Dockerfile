FROM node:20-bookworm-slim
WORKDIR /app
COPY nodejs/package.json ./
RUN npm install --omit=dev
COPY nodejs/index.js ./
CMD ["node", "index.js"]
