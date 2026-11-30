# RustMinecraft

Minecraft: Java Edition 26.3 reimplemented in Rust. A native client and server
rendered with `wgpu`/Vulkan, generated from your own copy of the game, and
checked against vanilla by hundreds of differential parity harnesses.

> Not an official Minecraft product. Not approved by or associated with Mojang
> or Microsoft. This repository contains no Minecraft code, assets or data: the
> game runs from your own legally obtained copy of Minecraft Java Edition 26.3.

## What works

- **Native client** with single-player (integrated server), LAN play, and a
  dedicated server (`--dedicated`).
- **Vanilla gameplay**: world generation, block behaviour, redstone, mobs and
  their AI, items and inventory, crafting, recipes, commands, the HUD, and
  vanilla-format world saves (Anvil/`level.dat`).
- **Protocol-compatible** with vanilla 26.3 clients and servers.
- **Resource packs and shader packs** (OptiFine/Iris-style packs).
- **Sandboxed WebAssembly mods** with an SDK and `cargo rust-minecraft-mod`.
- **Play with Friends**: invite codes, an encrypted tunnel, and a relay.

## Requirements

- Rust 1.85+
- Python 3.10+ (development tools only)
- A **Java 25** JDK (one-time resource preparation)
- **Minecraft: Java Edition 26.3**, played once in the official launcher
  (Prism Launcher / MultiMC also work)
- A GPU with **Vulkan** (Linux and Windows) or Apple Silicon (macOS)

## Building

1. Prepare the game resources from your own Minecraft install:

   ```sh
   cargo run --release -p rust-minecraft-prepare -- --prepare --server-jar <path-to-server.jar>
   ```

   If your `.minecraft` folder is not in the default location, pass
   `--minecraft-dir <path>` (or set `RUST_MINECRAFT_MINECRAFT_DIR`).

2. Build the client (the `fast` profile is optimized but quick to link):

   ```sh
   cargo build --profile fast -p rust-minecraft-client
   ```

The binary is written to `target/fast/rust-minecraft-client.exe`.

## Running

- **Windows**: double-click `launch.bat`, or run:

  ```bat
  target\fast\rust-minecraft-client.exe --resources .local\rust-minecraft-client\26.3
  ```

- **Single-player (Linux/macOS)**:

  ```sh
  cargo run --profile fast -p rust-minecraft-client -- --resources .local/rust-minecraft-client/26.3 --world MyWorld
  ```

- **Dedicated server**:

  ```sh
  cargo run --profile fast -p rust-minecraft-client -- --dedicated
  ```

## Controls

See `docs/native-client.md` for the full list. Briefly:

| Key | Action |
|-----|--------|
| `W A S D` | Move |
| Mouse | Look |
| Space / Shift / Ctrl | Jump / sneak / sprint |
| `F` | Toggle flight |
| Left / right click | Break / place block |
| `E` | Inventory |
| `Esc` | Pause menu |
| `T` | Chat |

## Repository layout

| Path | Purpose |
|------|---------|
| `crates/rust-minecraft-client` | The game (client + dedicated server) |
| `crates/rust-minecraft-world` | World data, NBT, regions, worldgen, redstone, entities |
| `crates/rust-minecraft-core` | Simulation primitives (RNG, math, noise, positions) |
| `crates/rust-minecraft-protocol` | Network protocol |
| `crates/rust-minecraft-assets` | Block/item models, atlases |
| `crates/rust-minecraft-prepare` | Builds `.local/` from your Minecraft install |
| `crates/rust-minecraft-server` | Dedicated server CLI + supervisor |
| `crates/rust-minecraft-mods` | WebAssembly mod runtime + SDK |
| `launcher/` | GPUI desktop launcher |

## Acknowledgments

Special thanks to [Horizon](https://codeberg.org/Svartskogen/horizon) and its
authors. This project draws heavily on Horizon's architecture, its
vanilla-parity testing approach, and its design — we are grateful for the ideas
and the groundwork that made this reimplementation possible.

## License

MIT. See `LICENSE`. Dependencies keep their own licenses; see
`THIRD_PARTY_NOTICES.md`.
