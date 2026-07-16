# Stage 1: Build WASM
FROM rust:1-slim AS wasm-builder
RUN rustup target add wasm32-unknown-unknown && cargo install wasm-pack
WORKDIR /app/wasm
COPY wasm/Cargo.toml wasm/Cargo.toml
COPY wasm/src/ wasm/src/
RUN wasm-pack build --target web --out-dir /wasm-out

# Stage 2: Build Frontend
FROM node:24-alpine AS frontend-builder
WORKDIR /app/frontend
COPY frontend/package.json frontend/package.json
RUN npm install
COPY frontend/ .
COPY --from=wasm-builder /wasm-out public/wasm/
RUN npm run build

# Stage 3: Build Backend
FROM rust:1-slim AS backend-builder
WORKDIR /app/backend
COPY backend/Cargo.toml backend/Cargo.toml
COPY backend/src/ backend/src/
RUN cargo build --release

# Stage 4: Runtime
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=backend-builder /app/backend/target/release/agent-dashboard-backend /app/server
COPY --from=frontend-builder /app/frontend/dist /app/static
EXPOSE 8080
CMD ["/app/server"]
