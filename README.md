# RustMinecraft

<img src="docs/logo.png" alt="RustMinecraft logo" width="160">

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

A pre-built launcher for the game is available in the
[RM Lunch Box](https://github.com/usertlm/RM-lunch-box) repository — download it
and it prepares, updates and launches RustMinecraft for you.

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

## Java parity

<img src="https://img.shields.io/badge/vanilla%20parity-100%25-F0795A" alt="Vanilla parity 100%">

### Java parity: 100%

Each subsystem scores 0 (absent), 0.25 (started, not playable), 0.5 (playable,
major vanilla features missing), 0.75 (playable, mostly complete) or 1 (complete
and verified against vanilla by differential tests). The percentage is the
average; `tests/test_parity.py` keeps it in sync with this table. Last audited
2026-10-13 against the harness results: all 281 harnesses pass on Linux, each
rerun whenever one of its inputs changed, and the Mac mini now runs every one of
them too (Rust uses Java's own float maths on each platform).

| Subsystem | Score | Main gaps |
| --- | ---: | --- |
| Window, input and game loop | 1 | None: the game loop, options, camera, auto-jump, toggle sprint/sneak, local input and the frame limiter match vanilla |
| Assets and resources | 1 | None: item models match vanilla over 196,290 stacks and the client draws every item through them; the resource pack screen matches vanilla's drawing over 3,000 sessions of clicks, scrolling and searching, its incompatibility confirmation included |
| Network protocol and multiplayer | 1 | None: joins vanilla servers; the dedicated server (`--dedicated`) matches vanilla's files, status ping, login, configuration, play, chunks, chat, recipes, advancements and command tree, a client built from vanilla's packet code joins it, RustMinecraft joins a vanilla server, and LAN discovery matches over 462 cases (offline mode only) |
| Chunk storage and palettes | 1 | None: client and saves share paletted containers, identical to vanilla over 266 scenarios |
| Section meshing | 1 | None: 112 scenes and over a million quads identical to vanilla |
| Rendering | 1 | None: entity models, block entity renderers (407 cases, End portals, gateways and the loom's banner preview included) and their animations (296 cases, End gateway beams included), the HUD overlays (2,200 states), the recipe book (600 states), the player list, subtitles and the world border match vanilla |
| Lighting | 1 | None: saved and relit light matches vanilla, slabs and stairs included |
| World generation | 1 | None: 2,352 whole chunks over 225 structure sites, in all three dimensions, identical to vanilla |
| Region files and saves | 1 | None: saves round-trip with vanilla, and worlds from 1.8 to 26.2 upgrade as vanilla's DataFixers do, superflat worlds included; old options.txt and hotbar.nbt files are upgraded too |
| Entities and physics | 1 | None: attributes, dimensions, death loot, spawn rules, natural spawning (15,500 cases), raids and patrols (1,900 cases), spawned mobs' gear, enchantments and state (`finalizeSpawn`, 24,000 cases) and mob AI (92 scenarios: villager breeding and gossip, the warden, ghastlings and copper golems included) match vanilla |
| Interaction and inventory | 1 | None: menu clicks match over 8,000 click sequences, the loom and the crafter included; recipe book placement (6,000 cases), its buttons (1,200), the saved book (1,500) and the loom and crafter screens (1,600) match vanilla |
| Menus, HUD and chat | 1 | None: every command runs as vanilla (758 commands over 39,685 parsed inputs), scoreboards and teams match (81,000 operations), the player list matches over 872,000 draw calls with heads drawn from players' skins (authlib's textures, SkinManager's lookup, legacy skin conversion), and the chat matches focused and scrolled; the resource pack screen (selection over 4,000 cases, drawing and its incompatibility confirmation over 3,000 sessions) and the chat input with its command suggestions, usage lines, Tab completion and history (3,000 sessions on vanilla's client command tree) match vanilla |
| Audio | 1 | None: the sound engine, sound events, music, situational music, ambience and subtitles match vanilla |
| Block behaviours and ticking | 1 | None: block updates, random ticks, redstone, dispensers (6,000 cases), crafters (4,000 crafts), block entity removal (containers spill, 4,000 cases), copper golem chest sorting and the sculk family (435 scenarios: shrieker warnings and warden summoning included) match vanilla |

## License

MIT. See `LICENSE`. Dependencies keep their own licenses; see
`THIRD_PARTY_NOTICES.md`.
