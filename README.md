# Wildlands Online 3.2

Wildlands is a keyboard-controlled 3D survival audio game for Windows. Follow the sound of the creek, make your first fishing rod and restore five signal stations. Bring a companion on the trails or take a break for a four-minute arena match.

**[Quick start](docs/QUICKSTART.md)** · [All controls](docs/CONTROLS.md) · [Building and testing](docs/ARCHITECTURE.md) · [Playing by ear](docs/ACCESSIBILITY.md)

## Play on Windows

1. Choose **Code → Download ZIP** and extract the entire folder. Keep `client/banks`, `client/sounds`, `server/maps` and `docs` in place.
2. Open **Wildlands.exe** in the top-level folder.
3. Choose **Play Offline** and press **Enter**. Your world runs on your PC without a separate server, a login or a network connection. Choose the same option next time to continue.

**Offline characters and new world** lets you create a named character or load another one without replacing an earlier save. Each character has its own inventory, buildings, friends and journal. **Play Offline** remembers the last selection.

All 7,985 recordings in the additional sound library ship in 33 directly readable `.dat` files. There is no separate sound download or extraction step. Open **Learn Game Sounds** to search and listen, or change menu music and sound sources in **Settings**. [Audio and packaging details](docs/AUDIO.md)

Use **F11** for help and **Ctrl+R** to repeat speech. The game saves locally every ten seconds. Press **Ctrl+S** to save now, or **Escape → Save and Return to Main Menu** to finish. Offline saves live in `%APPDATA%\WildlandsStudio\WildlandsOnline\offline`. Run `Wildlands.exe --offline` to skip the main menu.

## Choose a keyboard layout

For arrow-key walking, choose **Keyboard layout → Arrow travel** on the main menu. Shift+Left and Shift+Right turn. Shift+Down turns around. Ctrl+Space jumps. H, S, U, E and O check individual vitals. Press M for nearby targets, W for the tracked direction, T for hand combinations and Enter to interact. **[Compare the layouts](docs/CONTROLS.md#arrow-travel)**. Your custom keys in each layout are saved separately.

## Field controls in 3.2

The examples below use the Wildlands layout.

The game interface, help and offline conversation are in English. Use **Shift+F11** to practice your current bindings. **Settings → Swap sidestep and turn** changes what Left and Right do without resetting your other keys.

- **N** lists nearby sounds and objects. **Shift+N** moves a terrain cursor while you stand still. **V** warns about walls, drops, hazards and deep water. **Shift+E** chooses a specific object to use.
- **I** opens your pack. Use **Tab** to change categories, **Space** to hear details, **Shift+Enter** for actions and **4–0** to set quick slots. **Shift+I** opens a guide to all items and nearby material sources.
- **3** reads both hands and your armor. **U** checks recipes for held ingredients. **Shift+U** swaps hands, **Shift+C** lists ready recipes and **Shift+Enter** selects a batch size.
- Weave a net or a mat, cook fish parcels, guard with a buckler and rest with **Z**. **Shift+P** opens gestures.
- While typing, **Tab** completes a command or name and **Shift+Up / Down** reads incoming messages without changing your draft. Ask a bot `What can I make?` or `How do I make a cast net?` and then `Tell me more`.

## Your first trip

- Press **Y**, type `Mira, where can I find reeds?` and press **Enter**. Try `Mira, follow me`, `Mira, fetch reeds` or `Mira, can I help?`. You can also choose **F11 → Supply pickups**. Say `Mira, lead me to the water` to follow a guide by ear. Offline survivors use local conversation rules in English. Their replies use the current world, your equipment and the subject of the conversation. Type `quiz` for three questions.
- In the valley, use **E** at **49, 40** for reeds and **54, 41** for wood. Press **C** to craft a fishing rod. Select the rod with **Enter** in **I** near water, stand still, then press **Space** at the bite. Take the catch to the hearth at **50, 50** and cook it with **C**.
- Press **F7** in a safe outpost for travel, supplies, survivor requests or a PK arena. **J** opens the journal. **M** lists landmarks and guided trails. **Q** turns to face a target and **O** reads the remaining distance.
- In a PK arena, use **1** for a sword, **2** for a bow or **3** for a spear. **T** tracks a rival, **F** attacks, **G** guards and **Tab** reads the score. In offline arenas, **Shift+Q** keeps you facing a moving rival until you turn manually or press it again. **F7** lets you leave with your regular gear.

## Play with other people

Start `server/server.exe` to host a dedicated world. Choose **Connect → Enter Server Address**, enter the host name or IPv4 address, press **Tab** to check the port (default `7100`) and press **Enter**. Use `127.0.0.1` for a server on the same PC. No public server is configured.

The bundled server supports OOC, trading, item transfers, travel, the journal, duels and arenas. In multiplayer, other people fill the arenas. Simulated players, companion requests and bot chat run in **Play Offline**. Online accounts and offline saves are separate.

## Build from source

The source is in `client`, `server` and `common`. In PowerShell, run `.\tools\build_windows.ps1 -Nvgt 'C:\nvgt\nvgt.exe'` from the repository root with NVGT 0.90.0-dev. Adjust `-Nvgt` to point to your compiler. The script builds the client and server and updates `Wildlands.exe`. See [Building and packaging on Windows](docs/ARCHITECTURE.md#building-and-packaging-on-windows).
