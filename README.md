# Wildlands Online

Wildlands is a keyboard-controlled 3D survival audio game.

## Play on Windows

1. Extract the whole game folder. Keep `client/sounds` and `server/maps` in place.
2. Open `Wildlands.exe` in the top-level folder.
3. Choose **Play Offline** and press **Enter**. The game hosts the world in the same process. You can play without a network, an account or a separate server.

Press **F11** for help. Use **Escape** and **Save and Return to Main Menu** to leave the world. The game saves every ten seconds and when you leave. Choose **Play Offline** again to resume. On Windows the default save folder is `%APPDATA%\WildlandsStudio\WildlandsOnline\offline`.

Use `Wildlands.exe --offline` to skip the main menu. For multiplayer, **Connect** uses the configured server. To reach a specific running server, use `Wildlands.exe --connect-now --host 127.0.0.1 --port 7100` with its address and port.

## Build from source

If the root executable is missing, compile with NVGT using `nvgt -c client/client.nvgt`. Extract `client/client.exe` from `client/client.zip` if the compiler produces an archive. Copy the new executable to `Wildlands.exe` at the top level. Only multiplayer hosts need a separate server build.

See the [controls](docs/CONTROLS.md) and [architecture and test instructions](docs/ARCHITECTURE.md).
