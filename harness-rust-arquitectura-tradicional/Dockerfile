# Builder stage
FROM rust:1.75-alpine AS builder

WORKDIR /app

# Install build dependencies
RUN apk add --no-cache musl-dev

# Copy manifests
COPY Cargo.toml Cargo.lock* ./

# Create dummy source to cache dependencies
RUN mkdir src && \
    echo "fn main() {}" > src/main.rs && \
    cargo build --release && \
    rm -rf src

# Copy real source code
COPY src ./src

# Build for release (rebuild only app code)
RUN touch src/main.rs && \
    cargo build --release

# Runtime stage
FROM alpine:latest

RUN apk --no-cache add ca-certificates libgcc

WORKDIR /root/

# Copy binary from builder
COPY --from=builder /app/target/release/{{PACKAGE_NAME}} ./app

# Expose port
EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:8000/health || exit 1

# Run
CMD ["./app"]
