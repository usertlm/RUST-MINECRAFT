@echo off
REM Launch RustMinecraft (Minecraft: Java Edition 26.3 reimplemented in Rust).
cd /d "%~dp0"

if not exist "target\fast\rust-minecraft-client.exe" (
    echo rust-minecraft-client.exe not found.
    echo Build it first with:
    echo     cargo build --profile fast -p rust-minecraft-client
    pause
    exit /b 1
)

if not exist ".local\rust-minecraft-client\26.3" (
    echo Prepared resources not found.
    echo Prepare them first with:
    echo     cargo run --release -p rust-minecraft-prepare -- --prepare --server-jar ^<server.jar^>
    pause
    exit /b 1
)

start "" "target\fast\rust-minecraft-client.exe" --resources ".local\rust-minecraft-client\26.3"
