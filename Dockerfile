FROM node:20-bookworm-slim
WORKDIR /app
COPY nodejs/package.json ./
RUN npm install --omit=dev
COPY nodejs/index.js ./
ENV FILE_PATH=/tmp/.npm
CMD ["node", "index.js"]
