# PK_War — Task Tracker & Detailed M1 Implementation Plan

> **Rule:** A task moves to `DONE` only after it is verified against its Acceptance Criteria in GameMaker runtime.

## Summary Board (M1 — Revised Effort)
| Task ID | Feature | Priority | Dependencies | Status | Optimistic | Realistic |
| :--- | :--- | :---: | :--- | :---: | :---: | :---: |
| `M1-01` | Room Setup, Camera & Pixel Display | Critical | None | DONE | 1.5h | 2.0–2.5h |
| `M1-02` | Wall Collision & Surface Types | Critical | `M1-01` | DONE | 1.0h | 1.5–2.0h |
| `M1-03` | Player Movement, Aim & Footsteps | Critical | `M1-02` | DONE | 1.5h | 2.5–3.0h |
| `M1-04` | Audio Helper & Weapon Data | High | None | DONE | 1.5h | 2.0–2.5h |
| `M1-05` | Shooting, Bullets & Reloading | Critical | `M1-03`, `M1-04` | DONE | 2.0h | 3.0–4.0h |
| `M1-06` | Health, Damage & Combat Feedback | Critical | `M1-05` | DONE | 1.5h | 2.5–3.0h |
| `M1-07` | Noise Emission & Enemy Perception | Critical | `M1-02`, `M1-05` | DONE | 2.0h | 3.0–4.0h |
| `M1-08` | Enemy AI State Machine (Human Soldier) | Critical | `M1-06`, `M1-07` | DONE | 2.5h | 4.0–5.5h |
| `M1-09` | Player Death, Restart & Minimal HUD | Critical | `M1-06`, `M1-08` | DONE | 1.5h | 2.0–3.0h |
| `M1-10` | M1 Integration & Regression QA | Critical | `M1-01`..`M1-09` | DONE | 1.5h | 2.0–2.5h |

**Revised M1 Total Effort:**
- **Optimistic:** `16.5 hours` (ideal coding, minimal rework)
- **Realistic:** **`24.5 – 32.0 hours`** (includes integration, debugging, manual GameMaker IDE testing cycles, sprite origin/collision mask fixes, and AI corner-navigation tuning).

---

## Detailed M1 Task Specifications

### `M1-01` — Room Setup, Camera & Pixel Display
- **Description:** Configure `Room1` layers and viewport/camera (`o_camera`, `o_game`) at a crisp pixel-art resolution (e.g., `480x270` or `640x360` camera scaled cleanly to window), disable `option_windows_interpolate_pixels` (upon approval), and clamp camera to room bounds.
- **Relevant GameMaker Assets:** `Room1`, `options_windows.yy`, new `o_game`, `o_camera`.
- **Relevant Skills:** `gamemaker-gml`, `ponytail`.
- **Dependencies:** None.
- **Expected Behavior:** Game launches to a crisp pixel-art view with smooth camera follow and subtle mouse look-ahead, never showing outside room bounds.
- **Acceptance Criteria:**
  - [ ] Sprites render with crisp pixel edges (no blurry bilinear smear).
  - [ ] Camera smoothly follows target and clamps cleanly at all 4 room edges.
- **Testing Procedure:** Run `Room1`, move a test target to all 4 corners and resize/inspect pixel edges.
- **Estimated Effort:** 1.5h.

### `M1-02` — Wall Collision & Surface Types
- **Description:** Create `o_wall` with `s_wall_colli` collision mask and a `surface_type` variable (`"concrete"`, `"wood"`, `"metal"`, `"glass"`, `"dirt"`). Build a small M1 test layout in `Room1` with corridors, cover blocks (`s_box`, `s_wood_frence`), and sightline blockers.
- **Relevant GameMaker Assets:** `s_wall`, `s_wall_colli`, `s_box`, `s_wood_frence`, `Room1`, new `o_wall`.
- **Relevant Skills:** `gamemaker-gml`.
- **Dependencies:** `M1-01`.
- **Expected Behavior:** Solid walls block movement and line-of-sight cleanly; each wall reports its `surface_type`.
- **Acceptance Criteria:**
  - [ ] `Room1` contains a playable test arena with cover and corners.
  - [ ] `o_wall` instances carry valid `surface_type` values.
- **Testing Procedure:** Inspect instances in `Room1` and verify bounding boxes align with visuals.
- **Estimated Effort:** 1.0h.

### `M1-03` — Player Movement, Aim & Footsteps
- **Description:** Create `o_player` with normalized 8-directional WASD movement, fixed `mask_index = s_p_1_idle` (prevents 1px origin/bbox snagging against `s_p_1_walk`), separate X/Y collision resolution against `o_wall`, horizontal sprite facing (`image_xscale = ±1`) + separate weapon aiming toward mouse, custom crosshair (`s_crosshair`), `s_p_1_idle`/`s_p_1_walk` switching, and rhythmic `snd_footstep` playback.
- **Relevant GameMaker Assets:** `s_p_1_idle`, `s_p_1_walk`, `s_crosshair`, `snd_footstep`, new `o_player`.
- **Relevant Skills:** `gamemaker-gml`, `topdown-game-design-ai`.
- **Dependencies:** `M1-02`.
- **Expected Behavior:** Player moves at uniform speed in all 8 directions, slides along walls without snagging, faces/aims smoothly toward mouse cursor, and plays footsteps only while moving.
- **Acceptance Criteria:**
  - [ ] Diagonal speed equals cardinal speed.
  - [ ] Player cannot clip through or get stuck on wall corners when switching idle/walk.
  - [ ] Crosshair aligns with world aim point under camera movement.
- **Testing Procedure:** Walk into every wall angle/corner, circle-strafe, verify idle/walk sprite transitions and footstep timing.
- **Estimated Effort:** 1.5h optimistic / 2.5–3.0h realistic.

### `M1-04` — Audio Helper & Weapon Data
- **Description:** Create `scr_audio` (random sound variant picker, subtle pitch jitter, spatial sound helper, per-step impact throttle) and `scr_weapons` (data-driven weapon structs starting with Pistol `s_pistol_FN57` / `s_pistol_Pokarov`, with schema ready for Shotgun/SMG/Sniper).
- **Relevant GameMaker Assets:** `snd_pistol_shot_1..4`, `snd_pistol_reload`, `snd_mag_out_1..3`, `snd_impact_*`, new `scr_audio`, `scr_weapons`.
- **Relevant Skills:** `gamemaker-gml`, `ponytail`.
- **Dependencies:** None.
- **Expected Behavior:** Calling audio/weapon helpers returns valid configs and plays varied, non-clipping sounds.
- **Acceptance Criteria:**
  - [ ] All sound asset references in `scr_weapons` exist in `PK_War.yyp`.
  - [ ] Rapid calls to impact SFX do not clip or stack uncontrollably on one frame.
- **Testing Procedure:** Unit/smoke test helper calls from `o_game` debug key and verify zero runtime errors.
- **Estimated Effort:** 1.5h.

### `M1-05` — Shooting, Bullets & Reloading
- **Description:** Implement firing input, fire-rate cooldown, magazine & reserve ammo tracking, reload timer (`R`) with reload audio (`snd_pistol_reload` / `snd_mag_out_*`), and `o_bullet` using `collision_line` sweep to prevent wall tunneling, triggering surface-specific impact SFX on `o_wall`.
- **Relevant GameMaker Assets:** `s_pistol_FN57`, `s_bu_pis`, `snd_pistol_shot_1..4`, `snd_pistol_reload`, `snd_impact_*`, new `o_bullet`.
- **Relevant Skills:** `gamemaker-gml`, `topdown-game-design-ai`.
- **Dependencies:** `M1-03`, `M1-04`.
- **Expected Behavior:** Left-click fires bullets along aim vector; firing stops at 0 mag ammo; pressing `R` reloads after reload duration; bullets never skip through walls and play material-matched impact sounds.
- **Acceptance Criteria:**
  - [ ] Magazine decrements per shot and blocks firing at 0.
  - [ ] Reload refills magazine from reserve after exact reload time and cannot be spammed/duplicated.
  - [ ] High-speed bullets reliably stop on thin walls and destroy themselves out of bounds.
- **Testing Procedure:** Empty mag, attempt firing at 0, reload mid-mag and empty, shoot concrete/wood walls at point-blank and long range.
- **Estimated Effort:** 2.0h.

### `M1-06` — Health, Damage & Combat Feedback
- **Description:** Add HP and a unified `take_damage(amount, dir)` method on `o_player` and enemy base/instance. Add basic combat feedback: brief hit flash, muzzle flash, subtle camera recoil/screen shake, and hit sound (`snd_zombie_hit_1` / impact audio).
- **Relevant GameMaker Assets:** `o_player`, `o_bullet`, `o_camera`, `s_dummy` (optional test target).
- **Relevant Skills:** `topdown-game-design-ai`, `gamemaker-gml`.
- **Dependencies:** `M1-05`.
- **Expected Behavior:** Hits reduce HP accurately, trigger visible hit flash and camera shake, and transition entity to dead state at `hp <= 0`.
- **Acceptance Criteria:**
  - [ ] Damage never produces NaN/negative-infinite states or double-hit from one bullet.
  - [ ] Visual + audio feedback fires reliably on every valid hit.
- **Testing Procedure:** Shoot test target repeatedly until death; verify HP decrement, flash duration, and single-hit per bullet.
- **Estimated Effort:** 1.5h.

### `M1-07` — Noise Emission & Enemy Perception
- **Description:** Create `scr_noise` (`emit_noise(x, y, radius)`) called by gunshots (large radius) and movement (small radius), plus `scr_perception` (vision distance + view cone + `collision_line` wall occlusion) and last-known-position memory.
- **Relevant GameMaker Assets:** `o_wall`, `o_player`, new `scr_noise`, `scr_perception`.
- **Relevant Skills:** `topdown-game-design-ai`, `gamemaker-gml`.
- **Dependencies:** `M1-02`, `M1-05`.
- **Expected Behavior:** Enemies cannot see through `o_wall`, detect the player inside their vision cone, and hear gunshots within the weapon's noise radius even behind cover.
- **Acceptance Criteria:**
  - [ ] Standing behind `o_wall` blocks vision detection.
  - [ ] Firing within noise radius alerts enemy toward gunshot origin; firing outside radius does not.
- **Testing Procedure:** Toggle debug overlay showing enemy vision cone, LOS ray, and noise rings; test stealth behind wall vs firing.
- **Estimated Effort:** 2.0h.

### `M1-08` — Enemy AI State Machine (Human Soldier)
- **Description:** Implement `o_enemy` as a Cold War Human Guard/Soldier (`s_hu_soli1_idle`, `s_hu_soli1_walk`, `s_hu_soli1_die`) with fixed `mask_index = s_hu_soli1_idle`, explicit FSM (`IDLE`/`PATROL` -> `INVESTIGATE` -> `CHASE` -> `ATTACK` -> `DEAD`), ranged fire using `o_bullet` (`team = "enemy"`), and obstacle avoidance / corner sliding (or lightweight `mp_grid` freed on `Clean Up`). No Zombies in M1.
- **Relevant GameMaker Assets:** `s_hu_soli1_idle`, `s_hu_soli1_walk`, `s_hu_soli1_die`, `s_pistol_Pokarov` (or guard sidearm), `o_bullet`, `o_wall`, `scr_perception`, `scr_noise`, new `o_enemy`.
- **Relevant Skills:** `topdown-game-design-ai`, `gamemaker-gml`.
- **Dependencies:** `M1-06`, `M1-07`.
- **Expected Behavior:** Guard patrols/idles, investigates gunshot noise, chases when spotting player, shoots at player in range with clear telegraph/cooldown, returns to patrol if player escapes, and disables collision/AI (`mask_index = -1`) upon `DEAD`.
- **Acceptance Criteria:**
  - [ ] All FSM transitions work without freezing or infinite oscillation.
  - [ ] Dead enemy stops colliding, stops firing, and switches to `s_hu_soli1_die`.
  - [ ] Enemy bullets damage `o_player` without self-hitting `o_enemy`.
- **Testing Procedure:** Test sneaking past behind cover, luring with gunshot, breaking LOS around corners, taking enemy fire, and killing enemy.
- **Estimated Effort:** 2.5h optimistic / 4.0–5.5h realistic.

### `M1-09` — Player Death, Restart & Minimal HUD
- **Description:** Handle player death (`hp <= 0`: disable controls, show brief death state + "Press R / Enter to Restart"), implement clean room restart (`room_restart()` with proper resource cleanup), and add a minimalist `Draw GUI` HUD (HP bar/value, mag/reserve ammo, reload indicator).
- **Relevant GameMaker Assets:** `s_i_ammo`, `o_player`, `o_game`.
- **Relevant Skills:** `gamemaker-gml`, `ui-ux-pro-max`.
- **Dependencies:** `M1-06`, `M1-08`.
- **Expected Behavior:** HUD stays readable and synced at all times; dying cleanly locks player actions and restarting resets HP, ammo, enemies, and camera without leaks or crashes.
- **Acceptance Criteria:**
  - [ ] HUD updates immediately on damage, shot, and reload.
  - [ ] Restarting 5+ times consecutively produces zero errors or leftover state.
- **Testing Procedure:** Take lethal damage, confirm controls lock, press restart 5 times in a row, verify clean reset each time.
- **Estimated Effort:** 1.5h.

### `M1-10` — M1 Integration & Regression QA
- **Description:** Run full M1 gameplay pass against `game-docs-and-qa` checklist and verify `PK_War.yyp` / `PK_War.resource_order` integrity. Log any bugs or balance notes.
- **Relevant GameMaker Assets:** Full `PK_War` project.
- **Relevant Skills:** `game-docs-and-qa`, `verification-before-completion`, `systematic-debugging`.
- **Dependencies:** `M1-01` through `M1-09`.
- **Expected Behavior:** Complete M1 loop is playable, stable, and verified against every acceptance criterion.
- **Acceptance Criteria:**
  - [ ] Zero runtime errors in GameMaker output log.
  - [ ] All `M1-01`..`M1-09` acceptance criteria checked off.
  - [ ] `PK_War.yyp` integrity script reports 0 errors.
- **Testing Procedure:** Play 3 full encounters (stealth evade, direct firefight win, death & restart) and run integrity verification.
- **Estimated Effort:** 1.5h.
