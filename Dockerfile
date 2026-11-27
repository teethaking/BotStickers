FROM node:20-slim

# ffmpeg is required for every sticker conversion (fluent-ffmpeg shells out to it)
# yt-dlp is required for #s <link> downloads (TikTok / Facebook / X)
# python3 is required by yt-dlp itself (its shebang calls /usr/bin/env python3)
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg curl ca-certificates python3 && rm -rf /var/lib/apt/lists/*   && curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp   && chmod +x /usr/local/bin/yt-dlp

WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund
COPY . .
CMD ["npm", "start"]
