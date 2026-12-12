---
name: gamemaker-gml
description: >-
  GameMaker Studio 2 (2024.14 / resourceVersion 2.0) and GML engineering guide
  tailored for PK_War. Use when creating or modifying objects, scripts, rooms,
  sprites, sounds, .yy/.yyp metadata, collision, cameras, or audio playback in
  GameMaker.
---

# GameMaker / GML Engineering (`PK_War`)

Follow these rules whenever writing GML code or editing GameMaker project files in `PK_War`.

## Project Conventions (Verified in `PK_War.yyp`)
- **IDE / Format:** GameMaker `2024.14.4.222`, `resourceVersion: "2.0"`, `$GMProject: "v1"`, `$GMSound: "v2"`.
- **Naming prefixes:**
  - Sprites: `s_` (e.g., `s_p_1_idle`, `s_z1_walk`, `s_bu_pis`, `s_9x19`)
  - Sounds: `snd_` (e.g., `snd_pistol_shot_1`, `snd_impact_metal_1`, `snd_mag_out_1`)
  - Objects: `o_` (or `obj_` — keep one prefix consistently across all new objects)
  - Scripts: `scr_` (utility/system functions) or lowercase `snake_case` constructor/function names
  - Rooms: `Room1`, `rm_<name>`
- **Audio group:** `audiogroup_default` (`preload: false` for SFX unless needed on frame 1).

## Editing `.yyp`, `.yy`, and `.resource_order` Safely
1. **Preserve GameMaker's JSON style:** trailing commas are valid in `.yy`/`.yyp` and should be preserved when editing by script.
2. **Keep identifiers in sync:** for every asset `.yy`, `"%Name"` and `"name"` must match the folder name and filename.
3. **Validate parent folders:** every asset's `"parent": { "name", "path" }` must exist in `PK_War.yyp` -> `Folders`.
4. **Keep `PK_War.resource_order` updated** whenever adding new folders so IDE ordering stays clean.
5. **Verify after bulk edits:** parse every modified `.yy`/`.yyp` (after stripping trailing commas) and confirm all referenced audio/image files exist on disk with zero orphans.

## GML Architecture & Separation of Concerns
- **Keep Events thin:** Object events (`Create`, `Step`, `Draw`, `Collision`) should orchestrate state and call reusable script functions.
- **Data-driven weapons & enemies:** Store weapon stats (damage, fire rate, mag size, reload time, spread, projectile sprite, shot sound array, reload sound) in structs inside a single script instead of hardcoding per-object `if/else` chains.
- **Frame-rate safety:** Prefer explicit timers in seconds multiplied by `delta_time / 1000000` (clamped, e.g., `min(dt, 0.05)`) or consistent room speed so combat feel stays predictable.
- **Avoid global sprawl:** Keep shared state in a single controller (`o_game` / `global.game`) rather than dozens of loose global variables.

## Collision & Camera Patterns
- **Separate X and Y axis resolution** when colliding with walls (`s_wall_colli`): move horizontally, resolve, then move vertically, resolve.
- **Use fast raycasts / line-of-sight** (`collision_line`) for bullets and enemy vision checks rather than slow per-pixel loops.
- **Use a dedicated camera controller** with smooth lerp toward the player + subtle look-ahead toward the mouse cursor, clamped to room bounds.

## Game Audio Best Practices (`PK_War`)
- **Pick random variants** for repeated shots and impacts (e.g., `choose(snd_pistol_shot_1, snd_pistol_shot_2, snd_pistol_shot_3, snd_pistol_shot_4)`).
- **Subtle pitch variation** makes gunfire sound organic:
  ```gml
  var _snd = array_get(_shot_sounds, irandom(array_length(_shot_sounds) - 1));
  audio_play_sound(_snd, 10, false, _gain, 0, random_range(0.95, 1.05));
  ```
- **Spatial audio for enemies/impacts:** Use `audio_play_sound_at` with falloff models (`audio_falloff_linear_distance_clamped`) and update `audio_listener_position` to the player every step.
- **Guard against audio clipping:** Never stack dozens of identical overlapping hits on the same frame (e.g., shotgun pellets hitting the same wall). Throttle or cap impact SFX per tick.
- **Watch for leading silence:** AI-generated MP3s may contain leading silence; verify/trim them before wiring into rapid-fire weapons.

## Performance Guardrails
- Never allocate new arrays/structs or call `ds_*` create/destroy inside tight `Step` / `Draw` loops without freeing `ds_*` structures on `Clean Up`.
- Prefer GML structs/arrays over `ds_list`/`ds_map` for short-lived data (GC-managed, no leak risk).
- Pool bullets or keep lifetimes short with immediate cleanup when leaving the room or hitting walls.
