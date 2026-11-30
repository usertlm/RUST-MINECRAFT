# rust-minecraft-server in a container (docs/server.md, section 3). Build context: the repository root:
#   docker build -f packaging/server/Dockerfile -t rust-minecraft-server .
#
# The image holds none of Minecraft's files. Prepare them on the host from your own Minecraft 26.3
# (rust-minecraft-prepare --prepare, see packaging/PLAY.txt) and mount the folder it writes, read-only:
#   docker run -d --name rust-minecraft -p 25565:25565 --stop-timeout 180 \
#     -v rust-minecraft-data:/data \
#     -v /path/to/.local/rust-minecraft-client/26.3:/opt/rust-minecraft/.local/rust-minecraft-client/26.3:ro \
#     -e RUST_MINECRAFT_EULA=true -e RUST_MINECRAFT_WHITELIST=true -e RUST_MINECRAFT_PLAYERS=Alex,Steve -e RUST_MINECRAFT_OP=Alex \
#     rust-minecraft-server
#
# RUST_MINECRAFT_EULA=true accepts the Minecraft EULA (https://aka.ms/MinecraftEULA) for this server. The first
# start writes /data/server.toml from RUST_MINECRAFT_* (EULA, WORLD, SEED, PORT, WHITELIST, PLAYERS, OP); later
# starts use the file. Manage it with `docker exec rust-minecraft rust-minecraft-server status|cmd|backup|logs ...`.
FROM rust:1-slim-bookworm AS build
WORKDIR /src
COPY . .
# The server build of the game (no sound, no controllers: it needs neither ALSA nor udev) as rust-minecraft-engine.
RUN cargo build --release --locked -p rust-minecraft-client --no-default-features --bin rust-minecraft-client \
    && cargo build --release --locked -p rust-minecraft-server --bin rust-minecraft-server \
    && mkdir /out && cp target/release/rust-minecraft-client /out/rust-minecraft-engine && cp target/release/rust-minecraft-server /out/

FROM debian:bookworm-slim
RUN useradd --system --home-dir /data --shell /usr/sbin/nologin rust-minecraft \
    && mkdir -p /data /opt/rust-minecraft/.local/rust-minecraft-client \
    && chown rust-minecraft:rust-minecraft /data
COPY --from=build /out/ /opt/rust-minecraft/
ENV PATH=/opt/rust-minecraft:$PATH \
    RUST_MINECRAFT_NO_AUDIO=1
WORKDIR /data
VOLUME /data
EXPOSE 25565
USER rust-minecraft
# SIGTERM makes rust-minecraft-server stop the game cleanly (it saves first): give it --stop-timeout 180.
CMD ["sh", "-c", "test -f server.toml || rust-minecraft-server init --yes || exit 1; exec rust-minecraft-server run"]
