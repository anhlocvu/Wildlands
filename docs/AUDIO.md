# Sound library and spatial audio

## Using the recordings

The Windows game reads the supplied library directly from **client/banks/sounds-00.dat** through **sounds-32.dat**. These are independent NVGT pack files. Extract the repository once and leave the banks in place. The executable makes no call to an audio download service. It also recognises a single `sounds.dat` beside the executable or in its parent folder if there are no banks.

The 33 banks contain **7,985 recordings** and **four small metadata files**. The browser lists only the recordings. This separate collection was supplied for distribution with this build. The source and licence information for the older built-in sounds in `client/sounds` applies to those files only.

- Start **Learn Game Sounds** from the main menu or pause screen and select the library. You can also open it in **Settings**. Search part of a filename, use the arrows to browse results and press **Enter** to preview a recording. Results are paged in groups of 60. The menu music fades out during previews.
- **Settings** lets you select the sound pack, the built-in cues and several menu music choices including silence. The library remains searchable even with built-in gameplay sounds selected.
- Gameplay uses cue names. `client/includes/sound_library.nvgt` maps 184 cues to available recordings. Variants rotate for steps, weather, animals and actions. Missing cues fall back individually to the built-in library. Extra recordings are available for preview without being triggered during play.
- The server sends a cue identifier and position. Only the local client resolves it to a recording. A remote map cannot name an arbitrary entry in a bank.

The cast net, resting and standing, hand tools, gestures, survey and cursor all have dedicated cues. Cooking over a fire distinguishes boiling from grilling. Reeds, herbs, wood, shells, fruit and stone have different gathering sounds. A walking guide whistles from their actual position when they wait. A built fire stops looping when it goes out and begins again when relit. Adding fuel to a burning fire leaves its loop running.

## Mix and direction

| Layer | Default | Examples |
| --- | ---: | --- |
| Speech | 100% | Screen reader or TTS |
| Self | 85% | Your steps, controls, hand selection and fishing bite |
| Threat | 95% | Predator warnings and hits |
| Actors | 85% | Nearby footsteps and attacks |
| World | 85% | Doors, tools and beacons |
| Ambience | 65% | Fire, weather, wind and water |
| Music | 45% | Menu themes |

When speech ducking is enabled, speech reduces the actor and world layers to 78% of their selected gain and ambience and music to 52%. The self and threat layers keep their set levels. Mixer gains are converted to NVGT decibels at the audio boundary.

The listener uses X, Y, Z and facing. The pool supports HRTF, wall occlusion and distance attenuation. A cue behind a wall has reduced gain and a low-pass filter. The map can override ambience and room reverb. Continuous sounds stream. Map emitters fade in the outer quarter of the range set by the map author. Beacon and portal cues pulse every five seconds when in range. F6 toggles these pulses independently of active tracking.

## Building and verifying the library

The distributed banks are ready to use. To package another authorised folder, use an empty destination and absolute paths. The packer checks every byte against the source before publishing each bank. Re-run the command with `--verify` to check existing banks without rewriting them. For a single local pack, omit `--banks` and supply a new path ending in `.dat`.

```powershell
nvgt tools/build_sound_pack.nvgt -- "D:\Audio\sounds" "D:\Build\banks" --banks
nvgt tools/build_sound_pack.nvgt -- "D:\Audio\sounds" "D:\Build\banks" --banks --verify
```
