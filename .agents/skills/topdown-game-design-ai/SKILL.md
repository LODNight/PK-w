---
name: topdown-game-design-ai
description: >-
  2D top-down shooter gameplay design, combat feel, weapon systems, and enemy AI
  (FSM, perception, pathfinding, steering) tailored for PK_War. Use when
  designing or implementing player movement, weapons, reload mechanics, bullet
  impacts, zombie/human AI, or wave/spawn loops.
---

# Top-Down Shooter Design & Game AI (`PK_War`)

Use this skill when designing or implementing core gameplay mechanics, weapon feel, and enemy behaviors for `PK_War`.

## Core Gameplay Loop
```
Move & Explore -> Aim & Engage -> Manage Ammo / Reload -> Loot / Heal -> Survive / Advance
```
Every feature should reinforce at least one step of this loop with clear **visual + audio feedback**.

## Player Movement & Aiming
- 8-directional movement normalized diagonally (`point_distance` / vector normalize so diagonal isn't 1.41x faster).
- Aim directly toward `(mouse_x, mouse_y)` with crosshair sprite (`s_crosshair`) and optional subtle spread feedback.
- Give movement crisp acceleration/deceleration and footstep SFX (`snd_footstep`) synced to walk animation frames.

## Weapon System & Combat Feel
Map weapon archetypes to existing `PK_War` sprites & sounds:
- **Pistol** (`s_pistol_FN57`, `s_pistol_Pokarov`, `s_9x19` / `s_45ACP`): reliable semi-auto, fast reload (`snd_pistol_reload`), shot variants `snd_pistol_shot_1..4`.
- **Shotgun** (`s_shot_Tus34`, `s_12GA`): multi-pellet cone spread, strong knockback & screen shake, `snd_shotgun_shot_1..7`, `snd_shotgun_reload`.
- **SMG** (`s_sub_P90`, `s_9x19`): high fire rate, controllable recoil, `snd_smg_shot_1..5`, `snd_smg_reload`.
- **Sniper** (`s_snip_NozinV1`, `s_snip_NozinV2`): high damage, piercing or high velocity, heavy recoil & echo, `snd_snip_shot_1..8`, `snd_snip_reload`.
- **Assault Rifle** (ready sounds): single (`snd_assault_shot_1..4`) and burst (`snd_assault_burst_1..4`) fire modes, generic reload / mag-out (`snd_reload_generic_1..3`, `snd_mag_out_1..3`).

### Juice & Impact Feedback
- **Material-aware bullet impacts:** Match surface type to the imported sound folders:
  - Concrete/wall -> `snd_impact_concrete_1..4` (or `snd_bullet_wall_hit`)
  - Dirt/ground -> `snd_impact_dirt_1..4`
  - Glass -> `snd_impact_glass_1..4`
  - Metal -> `snd_impact_metal_1..4`
  - Wood/fence (`s_wood_frence`) -> `snd_impact_wood_1..4`
  - Zombie hit -> `snd_zombie_hit_1` + `snd_zombie_roar_w_hit` (throttled)
- **Hit feedback:** 1–2 frame white hit flash on enemies, short micro hit-stop for heavy/sniper hits, subtle directional screen shake, and recoil kickback.
- **Reload stages:** Optional mag-out sound (`snd_mag_out_1..3`) at start of reload, then weapon reload completion sound.

## Enemy AI Architecture

### 1. Finite State Machine (FSM)
Use a clean `state` variable (`enum`) with explicit transition rules.

**Zombie AI (`z1`, `z_speed1`):**
- `IDLE`: Wait/wander slightly; transition to `CHASE` when player enters vision cone/distance **or** gunshot noise radius.
- `CHASE`: Navigate toward player's last known position using `mp_grid` pathfinding + soft separation steering so zombies don't stack into one pixel.
- `ATTACK`: Stop within melee range, wind up briefly (telegraph), deal damage, short cooldown before resuming `CHASE`.
- `HURT`: Brief stagger/knockback and flash; return to `CHASE`.
- `DEAD`: Switch to die sprite (`s_z1_die` / `s_z_speed1_die`), disable collision, fade/cleanup or leave decal.

**Human / Soldier AI (`hu_1`, `hu_soli1`):**
- `PATROL` -> `ALERT` (hears gunshot or spots player briefly) -> `COMBAT` (strafe/keep preferred distance, fire bursts, telegraph shots) -> `RELOAD` (seek cover or pause briefly) -> `DEAD`.

### 2. Perception (Sense System)
- **Vision:** Distance check + optional angle cone + `collision_line` occlusion check against walls (`s_wall_colli`).
- **Hearing:** Gunshots emit a noise event radius (Sniper/Shotgun loud, Pistol medium, SMG medium-high). Nearby enemies transition to `ALERT` / `CHASE` toward the noise origin.
- **Memory:** Store `target_last_x`, `target_last_y`, and `lose_sight_timer` so enemies don't instantly forget the player behind a corner.

### 3. Pathfinding & Steering
- Build an `mp_grid` once per room marking wall objects (`s_wall_colli`) as forbidden.
- **Re-path at a staggered interval** (e.g., every `0.25s–0.5s` with random offset per enemy), never every single step for every enemy.
- Add a lightweight **separation vector** from nearby enemies within `16–24px` so hordes spread naturally.
