FROM node:20-slim

# ffmpeg is required for every sticker conversion (fluent-ffmpeg shells out to it)
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund
COPY . .
CMD ["npm", "start"]
