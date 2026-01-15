FROM rust:latest AS builder
WORKDIR /app
COPY Cargo.toml .
COPY src ./src
COPY migrations ./migrations
RUN cargo build --release

FROM debian:stable-slim
RUN apt-get update && apt-get install -y ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=builder /app/target/release/rust-postgres-keploy /usr/local/bin/app
ENV APP_PORT=8080
CMD ["app"]

