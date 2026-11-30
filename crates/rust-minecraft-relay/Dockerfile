# The Play with friends relay, for anyone to run (docs/play-with-friends.md, "Running your own relay").
# Build context: the repository root (the workspace's manifests and lockfile):
#   docker build -f crates/rust-minecraft-relay/Dockerfile -t rust-minecraft-relay .
FROM rust:1-slim-bookworm AS build
WORKDIR /src
COPY . .
RUN cargo build --release --locked -p rust-minecraft-relay \
    && cp target/release/rust-minecraft-relay /rust-minecraft-relay

FROM debian:bookworm-slim
COPY --from=build /rust-minecraft-relay /usr/local/bin/rust-minecraft-relay
ENV PORT=7000
EXPOSE 7000
USER nobody
CMD ["rust-minecraft-relay"]
