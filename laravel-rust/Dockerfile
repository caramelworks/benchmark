FROM rust:1.100-bookworm AS builder

# Install Node.js (needed by Laravel Rust for frontend build)
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y nodejs git \
    && rm -rf /var/lib/apt/lists/*

# Install Laravel CLI
RUN curl -fsSL https://laravel.com/install.sh | sh
ENV PATH="/root/.laravel/bin:${PATH}"

WORKDIR /build

# Create new Laravel Rust project
RUN laravel new app --rust

WORKDIR /build/app

# Replace api routes with our benchmark route
COPY routes.rs /build/app/src/routes/api.rs

# Use SQLite to avoid needing postgres
RUN sed -i 's/database-postgres/database-sqlite/' Cargo.toml \
    && sed -i 's/DB_CONNECTION=postgres/DB_CONNECTION=sqlite/' .env \
    && sed -i 's|DATABASE_URL=.*|DATABASE_URL=sqlite://storage/app/database.sqlite?mode=rwc|' .env

# Build release (this takes a while)
RUN cargo build --release

# --- Runtime ---
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y ca-certificates libssl3 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=builder /build/app/target/release/app /app/server
COPY --from=builder /build/app/.env /app/.env

# Adjust .env for container
RUN sed -i 's/APP_ENV=local/APP_ENV=production/' /app/.env \
    && sed -i 's/APP_DEBUG=true/APP_DEBUG=false/' /app/.env

EXPOSE 8000

CMD ["/app/server", "--host", "0.0.0.0", "--port", "8000"]
