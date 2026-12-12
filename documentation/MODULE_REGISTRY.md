# PK_War — Module Registry

Only justified modules tied to concrete milestones are registered here.

| Module ID | Module Name | Responsibility | Dependencies | Milestone | Status |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `MOD-01` | Core Controller & Camera | Game loop hooks, `Room1` camera view, smooth follow, look-ahead, screen shake, restart flow. | None | M1 | PLANNED |
| `MOD-02` | World Collision & Surfaces | Solid wall/cover blocking (`o_wall`) and `surface_type` tagging for bullet impact SFX. | None | M1 | PLANNED |
| `MOD-03` | Player Locomotion & Aim | 8-dir normalized movement, X/Y wall collision, mouse rotation, crosshair, walk animation & footsteps. | `MOD-02` | M1 | PLANNED |
| `MOD-04` | Weapons, Shooting & Reload | Data-driven weapon structs (`scr_weapons`), firing cooldown, bullet spawning (`o_bullet`), reload timer, ammo counter. | `MOD-03`, `MOD-08` | M1 | PLANNED |
| `MOD-05` | Health, Damage & Death | Shared damage interface, player/enemy HP, hit flash, death state, restart trigger on player death. | `MOD-03`, `MOD-04` | M1 | PLANNED |
| `MOD-06` | Perception & Noise System | Vision cone + wall LOS (`scr_perception`), gunshot/footstep noise emission (`scr_noise`), enemy hearing. | `MOD-02`, `MOD-04` | M1 | PLANNED |
| `MOD-07` | Enemy AI (FSM) | Single M1 enemy state machine (`IDLE/PATROL -> INVESTIGATE -> CHASE -> ATTACK -> DEAD`). | `MOD-02`, `MOD-05`, `MOD-06` | M1 | PLANNED |
| `MOD-08` | Audio Feedback | Random variant playback, pitch jitter, material impact SFX, reload/mag SFX, rapid-fire throttling (`scr_audio`). | Existing `sounds/` | M1 | PLANNED |
| `MOD-09` | Minimal Combat HUD | Draw GUI for HP, magazine/reserve ammo, reload indicator, and death/restart prompt. | `MOD-04`, `MOD-05` | M1 | PLANNED |
| `MOD-10` | Medical & Bleeding | Bleeding debuff over time and bandage item usage (`s_bandage_sm`, `s_bandage_lg`). | `MOD-05`, `MOD-11` | M2 | FUTURE |
| `MOD-11` | Basic Inventory & Loot | Item/ammo/weapon pickup, basic loot container, simple inventory slots. | `MOD-03`, `MOD-04` | M2 | FUTURE |
| `MOD-12` | Mission & Extraction | Mission objective tracking, extraction zone, win/fail states, run result screen. | `MOD-05`, `MOD-11` | M2 | FUTURE |
| `MOD-13` | Survival & Safehouse | Hunger, thirst, stamina, safehouse storage, save/load persistence. | `MOD-11`, `MOD-12` | M3 | FUTURE |
| `MOD-14` | Replayability & Balancing | Randomized loot/enemy placement, encounter variance, run stats. | `MOD-12`, `MOD-13` | M4 | FUTURE |
| `MOD-15` | Companion & Team AI | Companion follow, navigation, combat, health, basic team commands. | `MOD-07`, `MOD-12` | M5 | FUTURE |
