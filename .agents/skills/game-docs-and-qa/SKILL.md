---
name: game-docs-and-qa
description: >-
  Game Design Document (GDD), technical specification, roadmap templates, and
  gameplay testing / regression QA checklist for PK_War. Use when documenting
  features, planning milestones, reviewing game changes, or verifying builds.
---

# Game Documentation & Gameplay QA (`PK_War`)

Use this skill when writing or updating design docs, technical specs, roadmaps, or verifying gameplay changes.

## 1. Compact GDD Template
Keep GDDs short, scannable, and tied to actual project assets:
- **Pitch & Core Loop:** 2–3 sentences describing player fantasy and core loop.
- **Controls & Feel:** Movement, aim, fire, reload, weapon switch, interact, flashlight.
- **Weapons & Ammo Table:** Name, sprite, ammo type, damage, fire rate, mag size, reload time, sounds.
- **Enemies Table:** Type, sprites (`idle`/`walk`/`die`), HP, speed, perception radius, attack pattern, AI states.
- **Environment & Props:** Tile sets, collision rules, destructibles, impact surface materials.
- **HUD & Feedback:** HP, ammo/reserve, equipped weapon icon, reload bar/indicator, audio cues.
- **Scope:** Clearly separate **MVP (Must Have)** vs **Post-MVP (Nice to Have)**.

## 2. Technical Spec & Roadmap Template
- **Implemented:** Features actually verified in `PK_War` (with asset/object names).
- **In Progress:** Current task and exact files/objects touched.
- **Next Milestones:** Ordered small playable slices (each playable and testable on its own).
- **Known Issues / Debt:** Bugs, un-trimmed audio tails, missing collision masks, placeholder sprites.

## 3. Gameplay Testing & Regression Checklist
Before marking any gameplay change complete, verify the relevant items:

### Project Integrity
- [ ] `PK_War.yyp` parses cleanly (no broken folder paths, missing `.yy`, or missing media files).
- [ ] `PK_War.resource_order` matches added/removed folders.
- [ ] No orphan asset folders under `sounds/` or `sprites/`.

### Core Gameplay
- [ ] Player moves cleanly in all 8 directions without diagonal speed boost.
- [ ] Player cannot walk through or get stuck inside walls (`s_wall_colli`) or corners.
- [ ] Aiming tracks mouse accurately at different window scales / camera positions.
- [ ] Firing consumes ammo, triggers muzzle/recoil feedback, and stops at 0 ammo.
- [ ] Reloading works mid-mag and on empty, cannot be bypassed by weapon-swap abuse (or cancels cleanly).

### Combat, AI & Audio
- [ ] Projectiles collide cleanly with enemies and walls (no tunneling on fast sniper bullets).
- [ ] Enemies transition cleanly between states (`IDLE -> CHASE -> ATTACK -> DEAD`) and stop colliding when dead.
- [ ] Multiple enemies do not permanently stack into a single point or freeze on corners.
- [ ] Gunshots, reloads, and impacts play with zero obvious leading silence and no severe clipping on rapid fire.
- [ ] Audio variations play correctly and spatial falloff works when shooting away from camera center.

### HUD & Performance
- [ ] HUD updates immediately on damage, heal, ammo spend, reload, and weapon switch.
- [ ] No `ds_*` memory leaks or unbounded bullet/corpse accumulation during extended play.
