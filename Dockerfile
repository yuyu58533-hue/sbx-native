FROM node:20-bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/*
COPY nodejs/package.json ./
RUN npm install --omit=dev
COPY nodejs/index.js ./
ENV FILE_PATH=/tmp/.npm
CMD ["node", "index.js"]
