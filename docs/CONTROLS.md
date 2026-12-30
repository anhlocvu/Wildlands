# Wildlands 3.2 keyboard reference

These are the default bindings. Use **Settings → Key Remapping** to change individual actions. The **F11** topics, pause menu, trail directions and audio tutorial read your current keys. **F11 → My current keyboard assignments** lists them all. The list includes actions added in 3.2 even when you load an older profile.

Use **Shift+F11** in play or **Settings → Practice keys** to hear a key without performing the action. Escape ends practice. A shared jump and use key accepts either Shift or Ctrl for jumping. When remapping an occupied key, the game offers to swap the two actions if that is possible. Press the proposed key again to confirm. **Settings → Swap sidestep and turn** switches the two pairs in one step.

## Arrow travel

Choose **Keyboard layout → Arrow travel** on the main menu or in Settings. Each layout remembers its own remaps. Quick slots and character saves are shared. Switch to **Wildlands** to restore your usual keys. The rest of this page uses Wildlands bindings.

| Action | Arrow travel | Wildlands |
| --- | --- | --- |
| Walk forward, back and sideways | Arrows | W, S, A, D |
| Turn one step | Shift+Left / Right or A / D | Left / Right |
| Turn smoothly | Shift+A / D | Shift+Left / Right |
| Turn around | Shift+Down | Turn through 180 degrees |
| Sprint | Shift+Up | Shift while moving |
| Jump with shared use key | Ctrl+Space or Shift+Space | Shift+Space or Ctrl+Space |
| Interact or choose an object | Enter / Shift+Enter | E / Shift+E |
| Check all vitals | Shift+H | H |
| Check health, hydration, food, energy or warmth | H, S, U, E, O respectively | H reads all five |
| Nearby targets or terrain cursor | M / Shift+M | N / Shift+N |
| Landmarks and trails | Home | M |
| Read tracked direction | W | O |
| Find a player or animal | N / Shift+N | T / Shift+T |
| Combine ingredients or swap hands | T / Shift+T | U / Shift+U |
| Rest or repair | R / Z | Z / R |

Every meter runs from 0 to 100. Higher values are better. Enter remains available for interaction in both layouts. The map builder has its own cursor commands.

## Menus and sessions

- **Up / Down** move between options. **Home / End** go to the ends. Type the first letter to jump to an item. **Ctrl+F** searches and **Ctrl+G** jumps by index in standard menus.
- **Enter** selects, **Escape** goes back. **Tab / Shift+Tab** move between fields on forms. **Left / Right** change slider values.
- **Play Offline** starts or resumes one local world. You can also launch `Wildlands.exe --offline`. Keep the extracted game folders together.
- **Offline characters and new world** lets you create a separate character or choose a saved character. Play Offline continues with the last one you chose.
- **Ctrl+S** saves offline progress. **F10 / Escape** opens the pause menu, including **Save and Return to Main Menu**. The first pause screen and keyboard help stop the offline clock. Multiplayer keeps running. The game autosaves every ten seconds.
- **Connect → Enter Server Address** accepts a host name or IPv4 address. Tab checks the port (default 7100). In a source build, **F1** selects the configured main server and **F2** selects localhost from the main menu.
- **Learn Game Sounds** includes a searchable recording library. Enter plays a recording. Escape stops it and returns. **Settings** includes sound pack, menu music, speech, mixer, key and bot options.

## Walk, listen and navigate

- **W / Up** move forward. **S / Down** move backward. **A / D** sidestep left or right.
- **Left / Right** turn by 45 degrees (90 optional). Hold **Shift** for smooth turns. Hold **Shift** while walking to sprint. A fracture prevents sprinting.
- **Shift+Space** jumps. If you give Jump a key of its own, use that key without Shift. **Page Up / Page Down** ascend and descend stairs. Walk normally on ramps.
- **X** reads the map, zone, position and surface. **K** reads your heading. **H** reads health, hunger, thirst, stamina, warmth, injury, time and weather.
- **M** lists map landmarks including outposts and portals. On a signal map, choose an outbound or return trail. Follow the spoken stages, turn with **Q**, walk with **W** and use **E** at the station.
- **Minus / Equals** browse nearby targets. Hold **Ctrl** to change category between All, Objects, Items, Animals, Structures and Players. The nearby list covers 30 steps. Tracking can hold a moving target up to 35 steps. Landmarks and trails can guide you beyond that range.
- **Backspace** starts tracking. **Shift+Backspace** stops it. **O** reads direction, distance and height. **Q** turns you toward the target.
- **T** tracks the nearest player or arena rival. **Shift+T** tracks an animal. **V** sends a sonar sweep. **F6** toggles built beacons and map pulses.

- **N** opens the nearby list. Tab cycles categories. Space plays a positional ping and updates the distance. Enter tracks the selected target. **Shift+E** lists actions in reach, including individual drops, resources, gates, firewood and drinking or filling a flask. A choice that has disappeared is rejected.
- **Shift+N** opens the terrain cursor outside arenas. Up is north, Right is east. Explore up to 12 spaces along each axis. Shift moves three at a time. Page Up and Page Down adjust altitude. Home centers, Space repeats, Enter sets a marker and Escape closes. The cursor pauses offline time. In multiplayer, the world keeps running.
- **V** also checks your next five steps for an obstacle, drop, hazard or deep water.

## Use your hands and survive

- **E / Enter** interact, gather, take a drop, drink, fill a flask, use a portal, open a door or chest, or restore a signal.
- **I** opens the backpack. Browse with **Up / Down**, assign with **Left / Right**, use with **Enter**, drop a quantity with **Delete**. To carry the same item in both hands you need two.
- **Tab / Shift+Tab** change pack, item guide or recipe categories. **Space / F1** read details. **Shift+Enter** on a pack entry offers actions and recipes. **Shift+I** opens the full guide. Pick a raw material to track its nearest known source. The guide prioritizes available sources. Partial harvests show what remains. An empty source reports its estimated refill time.
- **4–0** on a pack entry set a quick slot. Shift plus that digit clears it. In play, a quick slot selects an item without using it. Hold Shift to check the assignment and remaining quantity. Slots remember item types across saves. If the world shortcuts were remapped, the pack still uses digits 4–0 to set slots 1–7.
- **3** reads both hands and armor. **Shift+3** offers hand and armor actions. **Shift+U** swaps hands, keeping the active item. **Space** with both hands empty interacts. **U** opens recipes that use your held ingredients. The pack provides the remaining materials.
- **1 / 2** select the left or right hand. Press the same key again to stow that hand. **Space** uses the held item. **F** attacks with it. Hold **F** for repeated strikes or shots. **G** guards.
- **Space** with an active stone axe targets timber. A stone pickaxe targets rocks, iron and crystals. An iron axe handles both. Tool use ignores unrelated drops and portals. An active flask stays in the same hand when drinking or refilling. A lit torch warms you in either hand.
- **C** opens crafting. **B** places a building kit. **L** locks or unlocks a door or chest. **R** repairs. **Ctrl+Delete** demolishes an owned structure.
- **Shift+C** lists recipes ready here. **Enter** makes one batch. **Shift+Enter** shows each quantity that fits your pack, up to 20 batches. More than one batch can sometimes free a full stack and make space for the result.
- **Z** rests or stands. Movement, guarding, combat and damage end rest. Health recovers near a fire, under cover or in a safe area when food, hydration and warmth are each above 25. A carried reed mat improves warmth and healing. Use **Shift+E** to feed a built fire. One wood adds four minutes up to sixteen minutes.
- Two river reeds make one cord. A cast net takes three cords and two stone. A reed mat takes one cord and three reeds. Four wood and two cords make a buckler at a bench. Hold it in either hand and guard facing your attacker. The strongest protection is from the front.
- To fish, make a rod from two wood and two reeds or buy one at camp. Within three steps of water, **Space** casts. Stand still. At the bite cue press **Space** within three seconds. Use **C** near a fire to cook. A cast net stays out for 10–14 seconds. A splash gives you 6.5 seconds to haul in two to four fish. Moving or changing tackle cancels the cast.

## Expeditions and PK

- **F7** opens expeditions. At a safe outpost you can travel, buy or sell supplies and join a PK match. Finish your duel and wait six seconds after taking damage before travelling. Walk to a portal to travel on foot.
- **J** opens the journal. **Tab** reads a summary, or your score in a match. **F7 → Requests from survivors** lists eight offline deliveries. Choose a person and **Hand over** when close enough. A normal gift via **F5** is separate.
- **F7 → PK arenas** offers Breakwater Ring, Echo Foundry and Dune Watch. Each has three offline rivals. In multiplayer, wait for a second player.
- In a match **1 / 2 / 3** select a sword, bow or spear. You get twelve arrows at each spawn. **T** and **Q** help you aim. **F** attacks, **G** guards. Respawn protection lasts four seconds or until you attack.
- **Shift+Q** in an offline arena keeps you facing a tracked rival or selects the nearest one. Turning pauses behind walls. Turn manually, press Shift+Q again or stop tracking to cancel. You control movement, attacks and guard.
- First to five points wins. At four minutes the highest score wins, with a draw on a tie. Rounds restart after twelve seconds. **F7** or `/pk leave` returns you to camp. Loan equipment stays in the arena.

## Conversation and messages

- **Y** opens OOC, the out-of-character channel. **Shift+Y** reads its latest line. **Slash** opens general chat. **Ctrl+Y** opens the command line with the slash filled in. Enter sends and Escape cancels. Slash commands entered in OOC use the command parser and stay out of public recall.
- **Left / Right** review characters. Hold **Ctrl** for words. **Home / End** move to either end. **Backspace / Delete** remove a character. **Up / Down** read the line. **Ctrl+Up / Ctrl+Down** recall sent messages and restore your draft. **Ctrl+U** clears and **Ctrl+V** pastes.
- In chat, **Tab / Shift+Tab** cycle command or name suggestions. **Shift+Up / Down** read incoming messages. **F2** cycles which incoming channel you review, leaving your outgoing channel and draft unchanged. **Ctrl+Enter** sends a public line and leaves the editor open. Slash commands close the editor after sending. **F1** reads editing help.
- Use `/ooc message`, `/global message`, `/local message`, `/team message`, `/emote text`, `/pm name message`, `/r reply` or `/help`. **F5** also offers private messaging and blocking. Staff can use `/sc message`. Use `/report @name details` for a report.
- Offline, try `Mira, where is the water?`, `tell me more`, `Mira, follow me`, `Mira, stay here`, `Otis, can I help?` or `quiz`. Type A, B or C in the same conversation, or `cancel` to stop the quiz. `/follow Mira` and `/stay Mira` work in quiet mode.
- **F11 → Guided walk** lets you choose a nearby survivor and a destination. Try `Mira, lead me to the water`, `take me back to camp`, `how far to go?` and `stop guiding`. The survivor walks a short way ahead. Use **Q** to face them. If you fall behind, listen for a whistle. The menu can reacquire the guide after you change tracking targets. Walks cover up to 75 steps on the same level. Walls or changing terrain may cut a walk short.
- **F11 → Supply pickups** or **F5 → a survivor → Supply pickups** lets you select a local helper and a nearby material. You can also ask `Mira, fetch reeds` in OOC or `/pm Mira fetch reeds` privately. Use `delivery status` or `cancel pickup` in the same conversation. Each trip uses one harvest. A survivor leaves the last harvest for you, walks back to hand the supplies over and resumes following if needed. If your pack is full, free some space before the bot gives up. Cancelling after collection leaves the harvest with the survivor.
- **F7 → Bot chat and difficulty** controls chatter frequency and combat difficulty. In private-only mode, use a PM to speak to a bot.
- **Comma / Period** change channels. **[ / ]** browse older and newer messages. Hold **Shift** to jump to the first or last line. **Ctrl+M** toggles mute, **Ctrl+C** copies the focused line, **Ctrl+R** or **Grave** repeats speech and **F12** copies the last spoken line.

## Players, duels and server tools

- **Shift+P** opens gestures outside arenas. Clapping, whistling, laughing or yawning reaches players within sixteen steps and respects blocking and server mutes.
- **F1** lists players. **P** reads nearby players. **F2** gives uptime, **F3** measures ping and **F4** reads announcements.
- **F5** opens player actions, friends, profiles, duels and the leaderboard. Use `/duel name` to challenge, `/accept name` to accept. Offline camp survivors accept on the same map. Duels last up to two minutes.
- **F8** opens the [map builder](BUILDER_GUIDE.md) with Builder rank. Use `/maps` to list maps. In cursor mode the arrows and Page keys move the cursor, **M / Shift+M** mark corners, **B / Enter** open the palette, **Ctrl+S** saves the map and **F8** exits cursor mode.
- **F9** opens the [staff panel](STAFF_GUIDE.md) with Moderator rank. **F11 / Shift+F1** opens controls in play and repeats builder help in cursor mode.
