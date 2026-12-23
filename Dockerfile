# syntax=docker/dockerfile:1

# Build stage: compiles the binary using the official Rust toolchain.
FROM rust:1-slim AS builder

# Extra tooling for the interactive playground (not included in the runtime image).
RUN rustup component add clippy rustfmt

WORKDIR /app

# Copy manifests first so dependency builds can be cached separately.
COPY Cargo.toml Cargo.lock* ./
COPY src ./src

RUN cargo build --release

# Runtime stage: minimal image containing only the compiled binary.
FROM debian:bookworm-slim AS runtime

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /app/target/release/learning-rust /usr/local/bin/learning-rust

CMD ["learning-rust"]
