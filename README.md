Step 1: Create a Next.js app (local)

npx create-next-app@latest nextjs-cloudrun-demo
cd nextjs-cloudrun-demo
npm run dev



FROM node:18-alpine AS builder
WORKDIR /app

RUN echo "🚀 Build started"
RUN node -v && npm -v

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

RUN echo "🎉 Build completed"

FROM node:18-alpine
WORKDIR /app

ENV NODE_ENV=production
RUN echo "🟢 Runtime image started"

COPY --from=builder /app ./

EXPOSE 8080
CMD ["npm","run","start","--","-p","8080"]
