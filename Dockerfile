FROM node:24-alpine AS builder
WORKDIR /app

RUN echo "=== BUILD STAGE STARTED ==="
RUN node -v && npm -v

# 🔍 This shows files copied from Cloud Build /workspace
# (Docker context = repo root)
RUN echo "=== Listing Docker build context (workspace) ===" \
 && ls -la /

COPY package*.json ./

RUN echo "=== After copying package.json ===" \
 && ls -la /app

RUN npm install

COPY . .

RUN echo "=== After copying full source ===" \
 && ls -la /app

# 🔨 Build Next.js
RUN npm run build

# 🔍 Verify build output
RUN echo "=== After next build ===" \
 && ls -la /app \
 && echo "=== .next folder ===" \
 && ls -la /app/.next || echo ".next not found"

RUN echo "=== BUILD STAGE COMPLETED ==="


# ---------- Runtime stage ----------
FROM node:24-alpine
WORKDIR /app

ENV NODE_ENV=production

RUN echo "=== RUNTIME IMAGE STARTED ==="

# 🔍 Before copy (should be empty)
RUN echo "=== Runtime /app BEFORE copy ===" \
 && ls -la /app

# 📦 Copy build artifacts from builder stage
COPY --from=builder /app ./

# 🔍 After copy (this proves build files exist in final image)
RUN echo "=== Runtime /app AFTER copy ===" \
 && ls -la /app \
 && echo "=== Runtime .next folder ===" \
 && ls -la /app/.next || echo ".next not found"

EXPOSE 8080

CMD ["npm","run","start","--","-p","8080"]

RUN echo "Application started"
