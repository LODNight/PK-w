# PK_War — Project Overview

## 1. Project Vision
**PK_War** is a single-player **2D Top-Down Cold War Survival Shooter** in grounded pixel art. The player is an ordinary civilian caught in a Cold War conflict zone marked by military occupation, political instability, resource scarcity, and hostile factions/threats. Survival relies on awareness, stealth, preparation, and careful decision-making rather than arcade invincibility.

## 2. Genre & Core Experience
- **Genre:** 2D Top-Down Tactical Survival Shooter (Exploration + Stealth + Extraction).
- **Art & Audio Direction:** Realistic-proportioned pixel art (`26x26` characters, `32x32` walls/tiles), dark grounded wartime atmosphere, minimalist functional HUD, and punchy weapon/material audio feedback.
- **Core Pillars:**
  - **Tension & Uncertainty:** Limited visibility, lethal combat, sound attracts danger.
  - **Risk vs. Reward:** Engaging hostiles or pushing deeper into danger zones for better gear/ammo.
  - **Resource Management:** Every magazine, bandage, and healing item matters.
  - **Meaningful Progression:** Incremental survival upgrades and replayable mission runs.

## 3. Target Gameplay
Enter hostile Cold War zones (streets, mall, underground, checkpoints), observe enemy patrols, choose whether to slip past or engage, manage bleeding/injuries and limited ammunition, complete mission objectives, and extract alive.

## 4. Development Philosophy
1. **Playable slice first:** Build a small, testable M1 combat/stealth prototype before expanding scope.
2. **Solo-indie appropriate architecture:** Native GameMaker GML Code, thin events, data-driven structs, zero over-engineering.
3. **Incremental dependencies:** Never build downstream systems (inventory, survival meters, safehouse) before core movement, shooting, perception, and health are proven.
4. **Evidence-based completion:** A task is complete only after verifying acceptance criteria in GameMaker runtime.
5. **Preserve existing work:** Keep existing sprites, sounds, and project integrity verified on every change.

## 5. Confirmed Decisions
- **Engine:** GameMaker (`2024.14.4.222`, `resourceVersion: 2.0`, 60 FPS).
- **Language:** GML Code only (no GML Visual).
- **Audio Library:** 80 sound assets already imported, categorized, and silence-trimmed in `PK_War.yyp`.
- **Visual Assets:** 59 pixel-art sprites already imported (player, human enemies, zombies, NPC, weapons, bullets, ammo/medic pickups, HUD icons, tilesets).
- **Current Phase:** Project Setup + Skill Discovery + Foundation (no gameplay code implemented yet).
