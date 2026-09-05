# =============================================================================
# TransitTrack API — Dockerfile multi-stage (AdonisJS 6 + Node.js)
#
# Stage 1: Install dependencies + build TypeScript
# Stage 2: Production image with only compiled JS + prod deps
# =============================================================================

# --------------- Stage 1: Build ---------------
FROM node:20-alpine AS builder

WORKDIR /app

# Copy dependency manifests first for layer caching
COPY package.json package-lock.json ./

# Install all dependencies (including devDependencies for build)
RUN npm ci

# Copy source code
COPY . .

# Build AdonisJS (compiles TS → JS into /app/build)
RUN node ace build --ignore-ts-errors

# --------------- Stage 2: Production ---------------
FROM node:20-alpine AS production

# Security: run as non-root user
RUN addgroup -S app && adduser -S app -G app

WORKDIR /app

# Copy built output from builder stage
COPY --from=builder /app/build ./

# Install production dependencies only
RUN npm ci --omit=dev

# Change ownership to non-root user
RUN chown -R app:app /app
USER app

# Expose API port
EXPOSE 3333

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:3333/health || exit 1

# Start the server
CMD ["node", "bin/server.js"]
