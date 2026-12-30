# Wildlands 3.2 architecture

## 1. Offline and online play
Both modes use the world loader, packet handlers, simulation and snapshots in `server/includes/runtime.nvgt`.
- **Play Offline** creates a single-player `ServerCtx` in the game process. `OfflineGame` sends actions directly to the shared handlers and queues replies for the client pump. No ENet socket is opened. A profile lock protects the save while the world is open. The maps come from `server/maps` and the local player, structures and log live under `<profile>/offline`.
- **Connect** uses the existing ENet protocol and online account wallet.
- The dedicated server in `server/server.nvgt` loads `server/maps`, `ACCOUNTS_V3`, world objects, reports, announcements and the host’s developer list.
- The client in `client/client.nvgt` combines spatial audio, a six-category tracker, map trails, seven message channels, the map builder and the staff panel.

The same client runs from `Wildlands.exe` in the project root and from `client/client.exe`. See [Playing Wildlands by ear](ACCESSIBILITY.md) for the design references.

## 2. Authority & World Simulation
- **Multi-Map Simulation (`30 Hz` Tick, `15 Hz` Snapshots)**:
  - Each `server/maps/*.map` file runs as an independent `MapInstance` with its own resources, wildlife, bots, ground drops, portal links, and per-map undo history.
  - Snapshots (`CH_SNAPSHOT`), local chat, and 3D `SFX` filter strictly by `MapInstance.slug` and `EARSHOT_RADIUS = 35.0`.
- **3D Verticality & Air / Void Law**:
  - `WorldMap::find_support_at()` distinguishes supported slabs/ramps/stairs from empty air (`[-50 .. +100]` Z range).
  - Gravity accelerates unsupported players (`FALL_GRAVITY = 22.0`), triggering falling air audio (`steps/fall_air.ogg`), distance-scaled impact damage, curable Bone Fracture on severe falls (`>= 8.0` units), deep-water fall cushioning, or Void Death below `min_z - 6.0`.
  - Staircases climb via `PageUp`/`PageDown` (`ACT|climb` + held mask) and emit footsteps matching the staircase's builder-selected surface (`grass`, `dirt`, `stone`, `wood`, `sand`, `water`, `carpet`).

## 3. ENet Channel Separation (`MAX_CHANNELS = 6`)
- `CH_SPEECH (0)` Reliable: Urgent HUD/combat/staff speech
- `CH_AUDIO (1)` Reliable: 3D spatial sound cues
- `CH_CONTROL (2)` Reliable: Auth, chunked multi-map transfers, inventory/building/chests, `BUILDMAP`/`BM_*`, `STAFF`/`ST_*`, `REPORT`
- `CH_CHAT (3)` carries global, OOC, local, team, private, emote and staff messages reliably.
- `CH_SNAPSHOT (4)` Unreliable: Earshot-scoped entities + `fractured` vitals
- `CH_INPUT (5)` Unreliable: Client input mask (`IN_FWD..IN_CLIMB_DOWN`) + facing

## 4. Lifecycle, Restart & Persistence Guarantees
- Atomic file writes (`.tmp` -> `.bak` -> target) for accounts, world objects, player reports, and `.map` saves.
- Fatal refusal on corrupt primary databases (never silently wipes data).
- Graceful Shutdown / Restart countdown: broadcasts timed warnings, flushes all stores, closes ENet socket cleanly (`--bind-delay-ms` on restart relaunch), and invokes `run()` when restarting.

## Expedition simulation

- `server/includes/runtime.nvgt` dispatches both network packets and local input. `OfflineGame` owns the simulation clock, save lock and message queue. Only the local player's packets reach the UI. The dedicated server uses ENet.
- The seven outposts link the valley and citadel with five new signal maps. `client/includes/trails.nvgt` lists waypoints and stair transitions. The tracker speaks the next stop when the player reaches it.
- `survivors.nvgt` controls eight camp residents and three rivals in each of three PK maps. They use player sessions without account credentials. A follower keeps a bounded trail of grounded positions, takes stairs, searches a local patch for detours and can spend dressings on the leader.
- `offline_chat.nvgt` schedules replies and background dialogue. A channel owns its own subject and a few categorical preferences. Each private recipient has separate memory. Background chat pauses for fights, fishing and other attention-sensitive moments. The conversation system has no network dependency.
- `expeditions.nvgt` handles the journal, trade, fishing, requests and travel. `arenas.nvgt` manages timers, equipment, spawns and score. Saving or leaving during a visit uses the player's camp position and regular inventory.

## Field actions and keyboard access

- `gear_info.nvgt` and `gear_ui.nvgt` use the shared item and recipe catalogue. The client previews how many batches fit after paying for ingredients. The server independently checks the selected hands, heat, bench, ingredients and capacity before it commits the whole batch. A larger batch can make room in a full pack by consuming the last units of a stack.
- `terrain.nvgt` inspects the loaded map without moving the player. `nearby.nvgt` passes the exact selection back to `field_actions.nvgt` so a stale selection cannot operate a different object. Fire state follows object updates.
- `profile.nvgt` migrates key bindings, preserves a separate set of assignments for each layout and remembers seven item IDs. The movement tutorial and gameplay share `travel_input.nvgt`. `key_practice.nvgt`, the help menu and `field_advice.nvgt` read the current layout. Offline hints resolve the player's key names in the client process.
- `errands.nvgt` gives a camp survivor one temporary collection order. A successful pickup consumes a real harvest, reserves the cargo and transfers it in reach. A blocked or cancelled trip drops the order. The bot keeps goods already collected. Escort and delivery state are independent.
- `wayfinding.nvgt` uses the ordinary survivor movement and collision simulation. A guided walk is local and temporary. The client tracks the leader once, then lets the player override the target. An expired, blocked or interrupted walk releases the guide.
- `chat_tools.nvgt` separates editing, incoming review and completion. The server synchronizes the account's block list. The private and public conversation rules work entirely in English and use the saved character's inventory and position.

## Building and packaging on Windows

Install NVGT 0.90.0-dev and run these commands from the repository root. Change the compiler path if needed.

```powershell
.\tools\build_windows.ps1 -Nvgt 'C:\nvgt\nvgt.exe'
.\tools\package_windows.ps1
```

The build script compiles `server/server.nvgt` and `client/client.nvgt`, extracts the executables when NVGT produces ZIP files and copies the client to `Wildlands.exe`. The [sound banks](AUDIO.md) are ready to use.

The optional packaging script writes `dist/Wildlands-Windows.zip` and compares its contents with the game files. Use `-Name AnotherName.zip` to choose a different output file. The portable ZIP contains the playable game, the server and documentation. Download the repository from GitHub for the source code and build tools.
