FROM node:20-alpine

WORKDIR /app

ENV NODE_ENV=production \
    PORT=8080 \
    NPM_CONFIG_REGISTRY=https://registry.npmjs.org/ \
    NPM_CONFIG_AUDIT=false \
    NPM_CONFIG_FUND=false \
    NPM_CONFIG_PROGRESS=false

# Zeabur ZIP uploads may omit or strip dotfiles in the Docker build context.
# Do not COPY .npmrc here; set npm registry explicitly by ENV/RUN instead.
COPY package.json package-lock.json ./
RUN npm config set registry https://registry.npmjs.org/ \
    && npm ci --omit=dev --no-audit --no-fund \
    && node -e "require('express'); require('cors'); require('morgan'); require('multer'); require('xlsx'); require('googleapis'); require('dotenv'); console.log('runtime dependencies ok')" \
    && npm cache clean --force

COPY . .

EXPOSE 8080
CMD ["node", "server.js"]
