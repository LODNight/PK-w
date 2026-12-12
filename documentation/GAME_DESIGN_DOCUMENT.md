# PK_War — Game Design Document (GDD)

## 1. Core Gameplay Loop
```
Prepare (M3+) -> Enter Zone -> Observe & Navigate -> Avoid or Engage Hostiles
  -> Loot Ammo / Meds / Objective -> Manage Injuries -> Extract Alive (M2+) -> Repeat
```
In **M1**, the loop is focused to a tight playable prototype:
`Move & Observe -> Aim & Shoot / Sneak -> Trigger Enemy Vision or Hearing -> Fight or Evade -> Die & Restart`.

## 2. Player Experience
- **Civilian Vulnerability:** The player is not an armored supersoldier. Taking hits is dangerous; running out of ammo or alerting multiple hostiles is lethal.
- **Tactical Pacing:** Slow, deliberate exploration punctuated by sudden, loud, high-stakes firefights.
- **Clear Feedback:** Every shot, reload, hit, and surface impact communicates state via audio (`snd_*`), sprite animation, muzzle/hit flash, and minimal HUD indicators.

## 3. Combat Philosophy & Asset Mapping
- **Controls (Target):** `WASD`/Arrows (8-dir move), Mouse (aim with `s_crosshair` 29x29), Left Click (shoot), `R` (reload), `1–5`/Scroll (weapon switch in M2+), `E` (interact/loot in M2+), `F` (flashlight `s_flashlight_mask` 64x64 in M6+).
- **Grounded Weapon Handling:** Distinct archetypes mapped to real `PK_War` assets:
  - **Pistol** (`s_pistol_FN57` 20x10, `s_pistol_Pokarov` 24x12, bullet `s_bu_pis` 16x16, ammo `s_9x19` / `s_45ACP`, `snd_pistol_shot_1..4`, `snd_pistol_reload`) — sidearm, agile, moderate noise.
  - **Shotgun** (`s_shot_Tus34` 70x12, bullet `s_bu_shot`, ammo `s_12GA`, `snd_shotgun_shot_1..7`, `snd_shotgun_reload`) — close-quarters, spread, loud.
  - **SMG** (`s_sub_P90` 32x16 2f, bullet `s_bu_sub`, ammo `s_9x19`, `snd_smg_shot_1..5`, `snd_smg_reload`) — rapid fire, ammo-hungry.
  - **Sniper** (`s_snip_NozinV1`/`V2` 55x12, bullet `s_bu_snip`, ammo `s_56x45mm`, `snd_snip_shot_1..8`, `snd_snip_reload`) — high precision/damage, very loud.
  - **Assault Rifle** *(sounds ready: `snd_assault_shot_1..4`, `snd_assault_burst_1..4`, `snd_reload_generic_1..3`, `snd_mag_out_1..3`; sprite needed in later milestone)*.
- **Lethality & Positioning:** Line-of-sight, cover (`s_wall_colli`, `s_box` 32x32, `s_wood_frence` 32x32, `s_table` 64x64, `s_h_b1` 180x160, `s_tree_1`/`s_tree_2` 59x128), and reload timing decide fights. `s_dummy` (32x32) is available as a shooting test target.
- **Material-Aware Impacts & Ambience:** Bullets trigger surface SFX (`concrete`, `dirt`, `glass`, `metal`, `wood`; fallback `snd_bullet_wall_hit`). Ambient wartime soundscape assets (`snd_background`, `snd_gun_distant_1..4`, `snd_gun_heavy_1..4`, `snd_gun_sharp_1..4`) are ready for atmospheric layering.
- **HUD Icons & Pickups Available:** HUD `32x32` icons (`s_i_ammo`, `s_i_backpack`, `s_i_body`, `s_i_flashlight`, `s_i_helmet`); ammo pickups `12x12`/`12x16` (`s_9x19`, `s_45ACP`, `s_12GA`, `s_56x45mm`); medics `16x16` (`s_bandage_sm`, `s_bandage_lg`).

## 4. Stealth Philosophy
- **Two-Sense Enemy Perception:**
  - **Vision:** Distance + view cone + line-of-sight occlusion (`collision_line` against walls).
  - **Hearing:** Sound events emitted by gunshots (large radius) and movement/footsteps (small radius).
- **Information & Decision-Making:** Firing a loud weapon solves an immediate threat at the cost of broadcasting the player's position to nearby hostiles.
- **Enemy Memory:** Hostiles investigate the last seen or heard position before returning to patrol/idle.

## 5. Survival Mechanics (Phased)
- **M1:** Health, incoming damage, death, and instant restart.
- **M2:** Bleeding status, bandages (`s_bandage_sm`, `s_bandage_lg`), basic inventory, ammo/weapon pickups, loot containers.
- **M3:** Hunger, thirst, stamina, food/drink, expanded inventory (optional weight if justified), safehouse storage, save/load.

## 6. Progression
- **Short-Term (In-Run):** Scavenging better ammo/weapons and conserving medical supplies.
- **Long-Term (M3+):** Extracting loot to safehouse, preparing loadouts before missions, unlocking access to higher-risk zones (`Main Base`, `Street`, `Mall`, `Underground`).

## 7. Mission Structure (M2+)
- Small, focused urban/indoor zones with clear entry (`s_entrance`), primary objective (retrieve/clear/recon), optional high-risk loot, and an extraction point.
- Mission ends on **Extraction (Success)** or **Player Death (Failure)** with a concise run result screen.

## 8. Replayability (M4+)
- Randomized loot tables and container spawns.
- Variable enemy patrols and placement.
- Risk/reward route choices and run statistics tracking.

## 9. Future Systems (M5–M6+, Out of Current Scope)
- **M5:** Companion AI (follow, navigation, combat, health, simple team commands).
- **M6+:** NPC trading (`s_npc_store`), crafting, weather, dynamic lighting (`s_flashlight_mask`), environmental hazards, poison/disease, factions, expanded regions.
- **Confirmed M1 Enemy Decision:** M1 uses **Human Guard / Soldier** (`s_hu_soli1_*` recommended after sprite inspection for military silhouette and clear facing visor; no Zombies in M1). Existing zombie sprites (`s_z1_*`, `s_z_speed1_*`) are untouched and excluded from M1.
