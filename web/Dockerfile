# =============================================================================
# TransitTrack Web — Dockerfile multi-stage (Nuxt 3 SSR)
#
# Stage 1: Install dependencies + build Nuxt
# Stage 2: Minimal production image with .output only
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

# Build Nuxt (generates .output/)
RUN npx nuxi build

# --------------- Stage 2: Production ---------------
FROM node:20-alpine AS production

# Security: run as non-root user
RUN addgroup -S app && adduser -S app -G app

WORKDIR /app

# Copy only the Nuxt server output (self-contained)
COPY --from=builder /app/.output ./.output

# Change ownership to non-root user
RUN chown -R app:app /app
USER app

# Expose web port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:3000/ || exit 1

# Start the Nitro server
CMD ["node", ".output/server/index.mjs"]
