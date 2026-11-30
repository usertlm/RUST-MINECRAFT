# Built from the repository root: docker build -f crates/rust-minecraft-telemetry-server/Dockerfile .
FROM rust:1-slim AS build
WORKDIR /src
# The root manifest only for the shared crate's workspace settings (edition, lints).
COPY Cargo.toml Cargo.toml
COPY crates/rust-minecraft-telemetry crates/rust-minecraft-telemetry
COPY crates/rust-minecraft-telemetry-server crates/rust-minecraft-telemetry-server
RUN cargo build --release --locked --manifest-path crates/rust-minecraft-telemetry-server/Cargo.toml

FROM debian:stable-slim
COPY --from=build /src/crates/rust-minecraft-telemetry-server/target/release/rust-minecraft-telemetry-server /usr/local/bin/
ENV RUST_MINECRAFT_TELEMETRY_DB=/data/telemetry.sqlite3 RUST_MINECRAFT_TELEMETRY_TRUST_PROXY=1
CMD ["rust-minecraft-telemetry-server"]
