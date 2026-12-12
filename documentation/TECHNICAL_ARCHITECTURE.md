# PK_War — Technical Architecture

## 1. Audited GameMaker Project State
- **Engine Version:** GameMaker `2024.14.4.222` (`resourceVersion: "2.0"`, `$GMProject: "v1"`).
- **Runtime Settings:** `option_game_speed = 60`, `option_collision_compatibility = false`, `option_copy_on_write_enabled = false`, `option_remove_unused_assets = true`.
- **Windows Display Findings:** `option_windows_interpolate_pixels = true` *(recommend disabling for crisp pixel art)*, `option_windows_texture_page = "2048x2048"`, `option_windows_vsync = true`.
- **Existing Assets:**
  - **Rooms (1):** `Room1` (`1366x768`, `enableViews: false`, empty `Instances` + `Background` layers).
  - **Sounds (80):** Organized under `folders/Sounds/` (`Background`, `Guns/*`, `Zombies`), silence-trimmed.
  - **Sprites (59):** Organized under `folders/Sprites/` (`Characters`, `Guns`, `HUD`, `Item Pickup`, `Lighting`, `Others`, `TileSets`).
  - **Objects / Scripts / TileSet Assets / Shaders / Fonts:** `0` (greenfield GML codebase).

## 2. GML Coding Conventions
- **Language:** Pure GML Code (no GML Visual).
- **Prefixes:**
  - Sprites: `s_` *(existing)*
  - Sounds: `snd_` *(existing)*
  - Objects: `o_` (e.g., `o_game`, `o_player`, `o_enemy`, `o_wall`, `o_bullet`, `o_camera`)
  - Scripts: `scr_` (e.g., `scr_weapons`, `scr_audio`, `scr_noise`, `scr_ai_perception`)
  - Rooms: `Room1` *(existing)* / `rm_<name>` for future rooms
  - Local vars: `_snake_case` | Instance vars: `snake_case` | Macros/Enums: `UPPER_SNAKE_CASE`
- **Style Rules:**
  - Keep Object Events thin; move reusable math, weapon data, noise broadcast, and audio helpers to `scripts/`.
  - Prefer GML structs and arrays (garbage-collected) over `ds_list`/`ds_map` unless required. Always free `mp_grid` / `path` / `ds_*` in `Clean Up` events.
  - Use explicit frame-rate independent timers (`dt = min(delta_time / 1000000, 0.05)`) or consistent 60 FPS step counters — pick one consistently (dt recommended for timers/cooldowns).

## 3. Proposed Object & Script Responsibilities (M1 Minimal Set)
| Asset | Type | Responsibility |
| :--- | :--- | :--- |
| `o_game` | Object (Controller) | Room-level coordination, restart handling, debug overlay toggle, audio listener update, `mp_grid` lifecycle (when added). |
| `o_camera` | Object | Smooth follow on `o_player`, subtle mouse look-ahead, screen shake decay, room-bounds clamping. |
| `o_wall` | Object | Solid collision (`s_wall_colli`) and `surface_type` (`"concrete"`, `"wood"`, `"metal"`, `"glass"`, `"dirt"`) for impact SFX. |
| `o_player` | Object | 8-dir movement & X/Y collision, mouse aiming, weapon state (ammo, fire cooldown, reload timer), health, death trigger. |
| `o_bullet` | Object | High-speed projectile with segment check (`collision_line`) to prevent wall tunneling, damage application, impact SFX. |
| `o_enemy` | Object | Single M1 enemy type: HP, vision cone + LOS, hearing reaction to noise events, FSM (`IDLE`, `PATROL`, `INVESTIGATE`, `CHASE`, `ATTACK`, `DEAD`). |
| `scr_weapons` | Script | Data-driven weapon config structs (damage, fire rate, mag size, reload time, noise radius, shot/reload sound arrays). |
| `scr_audio` | Script | Random variant selection, subtle pitch jitter, spatial audio (`audio_play_sound_at`), per-frame impact throttling. |
| `scr_noise` | Script | Lightweight `emit_noise(x, y, radius, source)` that notifies `o_enemy` instances within hearing range. |
| `scr_perception` | Script | Reusable LOS (`collision_line` vs `o_wall`) and vision cone check helper. |

## 4. Room Organization
- Enable Views & Camera in `Room1` (e.g., `640x360` or `480x270` virtual camera scaled cleanly to `1366x768` / `1280x720` for readable `26x26` pixel-art sprites).
- Standard layer order (top to bottom):
  1. `Instances_FX` (bullets, muzzle flash, hit particles)
  2. `Instances_Actors` (`o_player`, `o_enemy`)
  3. `Instances_World` (`o_wall`, props, cover)
  4. `Instances_Controllers` (`o_game`, `o_camera`)
  5. `Background` (ground/floor)

## 5. System Communication & Data Organization
- **Direct & Simple:** No complex event bus in M1.
  - Shooting calls `scr_noise` (`emit_noise`) which iterates `with (o_enemy)` to deliver `(noise_x, noise_y, noise_radius)`.
  - Damage calls a small method on target (`target.take_damage(amount, knockback_dir)`).
  - Feedback (shake, audio) calls `o_camera.add_shake(amount)` and `scr_audio` helpers directly.
- **Data Storage:** Static weapon/enemy configs live in GML constructor/factory functions inside `scripts/`. Runtime state lives on owning instances.

## 6. Technical Constraints, Validation Findings & Risks
- **Pixel Interpolation:** Currently `true` in `options_windows.yy`; must be disabled for crisp pixel art (pending final display decision).
- **Character Orientation & Collision Masks (Validated):**
  - `s_p_1_*`, `s_hu_1_*`, and `s_hu_soli1_*` are **side/front-facing 2D sprites** (flip horizontally with `image_xscale = ±1` rather than rotating `image_angle`); weapons draw separately and rotate toward aim direction (with `image_yscale` flip when aiming left).
  - `s_p_1_idle` (`orig=(14,16)`, `bbox=[6,7-18,18]`) vs `s_p_1_walk` (`orig=(15,16)`, `bbox=[6,8-18,18]`) and `s_hu_soli1_idle` (`orig=(14,16)`) vs `s_hu_soli1_walk` (`orig=(13,16)`) have a **1px origin/bbox mismatch**. Both `o_player` and `o_enemy` **must lock a fixed `mask_index`** (`s_p_1_idle` / `s_hu_soli1_idle`) to prevent wall-snagging on animation change.
  - `s_hu_soli1_die` has a larger bbox (`[8,7-22,25]`); dead enemies must disable collision (`mask_index = -1` or dead-state guard).
  - `s_box` has an off-center origin `(1,16)` vs `s_wall_colli` `(0,0)` — watch placement alignment in `Room1`.
- **Bullet Ownership & Friendly Fire:** `o_bullet` must store `owner_id` (and/or `team`) so player bullets don't hit `o_player` on spawn and enemy bullets (from `o_enemy` soldier) can damage `o_player` without hitting the shooter.
- **Enemy Navigation Risk:** Simple straight-line chase will snag on wall corners in `Room1`; `o_enemy` needs either corner wall-sliding or a lightweight `mp_grid` path managed by `o_game` (freed in `Clean Up` / before `room_restart()`).
- **Texture Pages:** Several tileset sprites (`s_street` 1536x1024, `s_tl_under_base` 1200x1200) are large relative to the `2048x2048` texture page; keep tile sprites out of M1 until TileSet assets are properly configured.
- **Runtime Verification:** GML compilation and gameplay testing must be run in the GameMaker IDE/runtime; agent-side checks verify `.yyp`/`.yy` schema and static logic.
