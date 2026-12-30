FROM node:22-alpine

WORKDIR /app/website
COPY talent-pipeline-tracker/package*.json ./
RUN npm ci

WORKDIR /app/backoffice
COPY backoffice/package*.json ./
RUN npm ci

WORKDIR /app
COPY talent-pipeline-tracker ./website/
COPY backoffice ./backoffice/
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

CMD ["sh", "/app/start.sh"]
