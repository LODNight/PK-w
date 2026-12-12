# PK_War — Technical Spec & Roadmap

## 1. Trạng thái hiện tại (Implemented / Verified)
- **Project config:** `PK_War.yyp` (GameMaker `2024.14.4.222`, `resourceVersion: 2.0`).
- **Room:** `Room1` (`1366x768`, 2 layer `Instances` & `Background`, chưa đặt instance).
- **Sprites:** 59 sprites (nhân vật, zombie, địch người, NPC, vũ khí, đạn, icon HUD, pickup, props, tilesets).
- **Sounds:** 80 sound resources đã phân thư mục gọn gàng dưới `folders/Sounds/`:
  - `Background`: `snd_background`
  - `Guns/Pistol`: `snd_pistol_shot_1..4`, `snd_pistol_shot_echo`, `snd_pistol_reload`
  - `Guns/Shotgun`: `snd_shotgun_shot_1..7`, `snd_shotgun_reload`
  - `Guns/Smg`: `snd_smg_shot_1..5`, `snd_smg_reload`
  - `Guns/Snip`: `snd_snip_shot_1..8`, `snd_snip_reload` *(đã sửa bản bị trùng)*
  - `Guns/Assault`: `snd_assault_shot_1..4`, `snd_assault_burst_1..4`
  - `Guns/Environment`: `snd_gun_distant_1..4`, `snd_gun_heavy_1..4`, `snd_gun_sharp_1..4`
  - `Guns/Impact/{Concrete,Dirt,Glass,Metal,Wood}`: mỗi loại 4 biến thể
  - `Guns/Reload`: `snd_reload_generic_1..3`, `snd_mag_out_1..3`
  - `Zombies`: `snd_zombie_hit_1`, `snd_zombie_roar_w_hit`
  - Gốc `Sounds`: `snd_bullet_wall_hit`, `snd_footstep`
- **Project Skills (`.agents/skills/`):**
  - `gamemaker-gml`
  - `topdown-game-design-ai`
  - `game-docs-and-qa`
- **Objects / Scripts:** Chưa tạo (`0` objects, `0` scripts).

---

## 2. Kiến trúc kỹ thuật đề xuất (GML)
```
objects/
  o_game          // Controller: delta-time, audio listener, pause, wave/spawn
  o_camera        // Smooth follow + mouse look-ahead + screen shake
  o_wall          // Solid collider (s_wall_colli) + surface_type ("concrete"/"wood"/...)
  o_player        // Di chuyển 8 hướng, ngắm, bắn, nạp đạn, HP
  o_bullet        // Va chạm nhanh (collision_line chống xuyên tường), impact SFX
  o_enemy_parent  // Base struct/event: HP, flash, knockback, death, perception
    o_zombie      // z1 / z_speed1 FSM + mp_grid + separation
    o_enemy_human // hu_1 / soli1 FSM (tuần tra, bắn trả, nạp đạn)
  o_pickup        // Đạn (9x19/45ACP/12GA/56x45mm) & băng gạc (sm/lg)
  o_spawner       // Spawn enemy theo wave (s_spawner)

scripts/
  scr_weapons     // Struct config cho Pistol, Shotgun, SMG, Sniper, Assault
  scr_audio       // Play random variant + pitch jitter + throttle chống clipping
  scr_ai          // Helper cho LOS (collision_line), nghe tiếng súng, separation
```

---

## 3. Lộ trình phát triển (Playable Milestones)

### Milestone 1 — Core Movement & Test Room *(Ưu tiên tiếp theo)*
- [ ] Tạo `o_wall`, `o_player`, `o_camera`, `o_game`.
- [ ] Đặt bố cục thử nghiệm trong `Room1` (sử dụng `s_wall_colli`, `s_box`, `s_wood_frence`, `s_dummy`).
- [ ] Hoàn thiện di chuyển 8 hướng, va chạm tách trục X/Y, camera mượt & crosshair `s_crosshair`.
- [ ] Phát `snd_footstep` khớp nhịp animation `s_p_1_walk`.

### Milestone 2 — Weapons, Shooting & Audio Feel
- [ ] Tạo `scr_weapons` (struct data-driven) & `scr_audio` (random variant + pitch jitter + spatial/throttle).
- [ ] Tạo `o_bullet` chống tunneling (`collision_line`).
- [ ] Gắn đầy đủ 4 dòng súng có sprite (Pistol, Shotgun, SMG, Sniper), đổi súng bằng `1–4` / scroll, nạp đạn bằng `R`.
- [ ] Phát SFX va chạm theo vật liệu (`concrete`, `wood`, `metal`, `dirt`, `glass`) và recoil / screen shake.

### Milestone 3 — Zombie AI & Survival Loop
- [ ] Tạo `mp_grid` trong `o_game` dựa trên `o_wall`.
- [ ] Tạo `o_enemy_parent` & `o_zombie` (Basic + Speed) với FSM: `IDLE -> CHASE -> ATTACK -> HURT -> DEAD`.
- [ ] Thêm nghe tiếng súng, tầm nhìn có che khuất tường, separation steering.
- [ ] Tạo `o_spawner` sinh wave zombie cơ bản.

### Milestone 4 — Pickups, HUD & Lighting
- [ ] Tạo `o_pickup` cho đạn & băng gạc (`s_bandage_sm`, `s_bandage_lg`).
- [ ] Vẽ HUD cơ bản (`Draw GUI`): HP, băng đạn / dự trữ, súng hiện tại, icon `s_i_*`.
- [ ] Thêm hiệu ứng đèn pin (`s_flashlight_mask`) bật/tắt bằng `F`.

### Milestone 5 — Human Enemies, NPC & Multi-Zone
- [ ] Tạo `o_enemy_human` (`hu_1`, `soli1`) có bắn trả & reload.
- [ ] Tạo `o_npc_store` (`s_npc_store`) và UI mua đạn/hồi máu.
- [ ] Kết nối nhiều room (Main Base, Street, Mall, Underground) qua `s_entrance`.

---

## 4. Known Issues / Technical Debt
- Chưa có sprite riêng cho **Assault Rifle** (âm thanh `snd_assault_*` đã sẵn sàng).
- `o_wall` cần thuộc tính `surface_type` để tự động chọn âm thanh đạn trúng (`concrete`, `wood`, `metal`, `glass`, `dirt`).
- Chưa kiểm thử trong GameMaker IDE runtime (chỉ mới verify toàn vẹn `.yyp`/`.yy`).
