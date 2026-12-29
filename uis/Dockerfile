FROM node:22-alpine

WORKDIR /app

COPY package*.json ./
COPY uis/talent-pipeline-tracker/package*.json ./website/
COPY uis/backoffice/package*.json ./backoffice/

WORKDIR /app/website
RUN npm ci

WORKDIR /app/backoffice
RUN npm ci

WORKDIR /app
COPY uis/talent-pipeline-tracker ./website/
COPY uis/backoffice ./backoffice/
COPY uis/start.sh /app/start.sh

RUN chmod +x /app/start.sh

CMD ["sh", "/app/start.sh"]
