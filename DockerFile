FROM node:24-alpine AS builder
WORKDIR /app

RUN echo "Build started"
RUN node -v && npm -v

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

RUN echo "Build completed"

FROM node:24-alpine
WORKDIR /app

ENV NODE_ENV=production
RUN echo "Runtime image started"

COPY --from=builder /app ./

EXPOSE 8080
CMD ["npm","run","start","--","-p","8080"]

RUN echo "Application started"
