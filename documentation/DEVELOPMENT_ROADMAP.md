# PK_War — Development Roadmap

## M1 — Shooting & Stealth Prototype *(Current Target)*
- **Objective:** Deliver a short, tense, playable combat & stealth encounter in `Room1`.
- **Deliverables:**
  - Player 8-dir movement, wall collision, smooth camera follow, mouse aim & crosshair.
  - Weapon firing (starting with Pistol + optional weapon swap), reloading, ammo limits.
  - Audio & visual combat feedback (shot variants, material impact SFX, hit flash, screen shake).
  - Basic health, damage, death, and restart flow.
  - One enemy type with vision cone + LOS, hearing/noise detection, and clean FSM (`IDLE/PATROL -> INVESTIGATE -> CHASE -> ATTACK -> DEAD`).
- **Dependencies:** Approved M1 plan, finalized camera resolution (`480x270` vs `640x360`) and `option_windows_interpolate_pixels: false`, confirmed Human Soldier (`s_hu_soli1_*`) enemy.
- **Completion Criteria:** Player can spawn into a small obstacle test map, move, aim, shoot, reload, attract an enemy via sight or gunshot noise, fight or evade it, kill it or die, and cleanly restart with zero runtime errors.
- **Risks:** Sprite origin/bbox 1px shift causing wall-snagging; `3x1 px` bullet (`s_bu_pis`) visibility at higher virtual resolution; enemy corner-snagging without `mp_grid` or wall sliding; manual IDE test-loop overhead.
- **Estimated Effort:**
  - **Optimistic (ideal coding + smooth first-pass tests):** ~16.5 hours.
  - **Realistic (implementation + integration + debugging + manual GameMaker IDE testing + collision/animation polish):** **~24–32 hours**.

---

## M2 — Complete One Mission Run
- **Objective:** Turn the M1 combat encounter into one full loot-and-extract mission loop.
- **Deliverables:** Bleeding status & bandage usage (`s_bandage_sm`, `s_bandage_lg`), basic inventory, weapon/ammo/item pickups, basic loot container, mission objective, extraction point, win/fail states, run result screen.
- **Dependencies:** M1 complete and verified.
- **Completion Criteria:** Player can enter a mission map, fight/avoid enemies, suffer and treat bleeding, loot supplies, complete the objective, extract safely, and review run results.
- **Risks:** Inventory UX bloat; unclear objective/extraction signposting.
- **Estimated Effort:** ~18–26 hours.

---

## M3 — Survival & Safehouse
- **Objective:** Add strategic survival pressure and between-mission preparation.
- **Deliverables:** Hunger, thirst, stamina, food/drink items, expanded inventory (item weight only if justified), safehouse room, stash storage, JSON save/load persistence, pre-mission loadout prep.
- **Dependencies:** M2 complete and verified.
- **Completion Criteria:** Extracted items persist in safehouse storage across game restarts; survival meters meaningfully affect combat/movement without becoming tedious.
- **Risks:** Save schema fragility; survival meters feeling like busywork if poorly tuned.
- **Estimated Effort:** ~24–35 hours.

---

## M4 — Replayability
- **Objective:** Make repeated runs unpredictable and worth replaying.
- **Deliverables:** Randomized loot & container tables, randomized enemy placement/patrols, resource distribution tuning, encounter variations, difficulty balancing, run statistics.
- **Dependencies:** M3 complete and verified.
- **Completion Criteria:** Multiple consecutive runs in the same zone produce distinct tactical situations and fair risk/reward outcomes.
- **Risks:** Unfair spawn placement (enemy spawning inside player vision/exit); economy inflation.
- **Estimated Effort:** ~16–24 hours.

---

## M5 — Companion & Team Gameplay
- **Objective:** Introduce an AI ally that enhances tactical options.
- **Deliverables:** Companion AI (follow, basic navigation, combat engagement, health/revive or down state), simple team commands (follow / hold / regroup), team-relevant objectives.
- **Dependencies:** M4 complete and verified (stable navigation & perception).
- **Completion Criteria:** Companion follows without blocking doorways, assists in combat, responds to commands, and handles injury/death cleanly.
- **Risks:** Companion blocking narrow corridors or breaking stealth unpredictably.
- **Estimated Effort:** ~22–32 hours.

---

## M6+ — World Expansion *(Future Possibilities Only)*
Potential additions after M5: NPC trading (`s_npc_store`), crafting, weather, environmental hazards, dynamic lighting (`s_flashlight_mask`), poison/disease, factions, long-term progression, additional mission types and regions (`Main Base`, `Street`, `Mall`, `Underground`). Not scheduled for current implementation.
