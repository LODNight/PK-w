# PK_War — Game Design Document (GDD)

> **Engine:** GameMaker Studio 2 (`2024.14.4.222`, `resourceVersion: 2.0`)
> **Thể loại:** 2D Top-Down Tactical Survival Shooter (Pixel Art)
> **Trạng thái hiện tại:** Pre-production / Asset Ready (chưa có Objects & Scripts)

---

## 1. Pitch & Core Loop
Người chơi sinh tồn trong khu vực đô thị / trung tâm thương mại / tầng hầm bị phong tỏa bởi zombie và kẻ địch có vũ trang.
```
Di chuyển & Khám phá (bật đèn pin)
  -> Phát hiện & Tiêu diệt Zombie / Kẻ địch
  -> Quản lý đạn & Nạp đạn đúng lúc
  -> Nhặt đạn / băng gạc / giao dịch NPC
  -> Sinh tồn qua từng khu vực / wave
```

---

## 2. Điều khiển & Cảm giác chơi (Controls & Feel)
| Hành động | Phím dự kiến | Ghi chú |
| :--- | :--- | :--- |
| Di chuyển 8 hướng | `WASD` / Phím mũi tên | Chuẩn hóa vector chéo, tiếng bước chân `snd_footstep` |
| Ngắm | Chuột | Con trỏ `s_crosshair` (29x29), camera có look-ahead nhẹ |
| Bắn | Chuột trái | Recoil + muzzle flash + chọn random âm thanh súng |
| Nạp đạn | `R` | Phát `snd_mag_out_1..3` (tuỳ chọn) -> reload theo súng |
| Đổi vũ khí | `1–5` / Con lăn chuột | Pistol / Shotgun / SMG / Sniper / Assault (mở rộng) |
| Đèn pin | `F` | Mask ánh sáng `s_flashlight_mask` (64x64) |
| Tương tác / Nhặt đồ | `E` | Nhặt đạn, băng gạc, mở cửa, nói chuyện `s_npc_store` |

---

## 3. Vũ khí & Đạn dược (Weapons & Ammo)
| Nhóm | Sprite súng | Sprite đạn | Loại đạn (Pickup) | Âm thanh bắn | Âm thanh nạp | Vai trò |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Pistol** | `s_pistol_FN57` (20x10)<br>`s_pistol_Pokarov` (24x12) | `s_bu_pis` | `s_9x19` / `s_45ACP` | `snd_pistol_shot_1..4`<br>`snd_pistol_shot_echo` | `snd_pistol_reload` | Vũ khí phụ cơ động, nạp nhanh |
| **Shotgun** | `s_shot_Tus34` (70x12) | `s_bu_shot` | `s_12GA` | `snd_shotgun_shot_1..7` | `snd_shotgun_reload` | Cận chiến, nhiều viên/chùm, knockback mạnh |
| **SMG** | `s_sub_P90` (32x16, 2f) | `s_bu_sub` | `s_9x19` | `snd_smg_shot_1..5` | `snd_smg_reload` | Tốc độ bắn cao, dọn bầy zombie |
| **Sniper** | `s_snip_NozinV1` (55x12)<br>`s_snip_NozinV2` (55x12, 2f) | `s_bu_snip` | `s_56x45mm` | `snd_snip_shot_1..8` | `snd_snip_reload` | Sát thương lớn, tầm xa, tiếng vang mạnh |
| **Assault** *(chưa có sprite)* | *Cần bổ sung sprite* | `s_bu_sub` *(tạm)* | `s_56x45mm` | `snd_assault_shot_1..4`<br>`snd_assault_burst_1..4` | `snd_reload_generic_1..3`<br>`snd_mag_out_1..3` | Đa dụng (single / burst) |

---

## 4. Nhân vật & Kẻ địch (Characters & Enemies)
Tất cả nhân vật chuẩn `26x26` (`idle`: 2f, `walk`: 4f, `die`: 1f).

| Thực thể | Sprites | AI / Hành vi dự kiến | Âm thanh |
| :--- | :--- | :--- | :--- |
| **Player** | `s_p_1_idle`, `s_p_1_walk` | Điều khiển người chơi, gắn vũ khí riêng | `snd_footstep` |
| **NPC Store** | `s_npc_store` (2f) | Đứng cố định tại base, giao dịch đạn/trang bị | — |
| **Training Dummy** | `s_dummy` (32x32) | Thử súng & kiểm tra va chạm đạn | `snd_impact_*` |
| **Zombie Basic** | `s_z1_idle`, `s_z1_walk`, `s_z1_die` | FSM: `IDLE -> CHASE -> ATTACK -> HURT -> DEAD` | `snd_zombie_hit_1`, `snd_zombie_roar_w_hit` |
| **Zombie Speed** | `s_z_speed1_idle`, `s_z_speed1_walk`, `s_z_speed1_die` | Nhanh hơn, máu thấp hơn, áp sát nhanh | `snd_zombie_hit_1`, `snd_zombie_roar_w_hit` |
| **Human Enemy (`Hu_1`)** | `s_hu_1_idle`, `s_hu_1_walk`, `s_hu_1_die` | FSM: `PATROL -> ALERT -> COMBAT -> RELOAD -> DEAD` | `snd_pistol_shot_*` / `snd_gun_*` |
| **Soldier (`Soli_1`)** | `s_hu_soli1_idle`, `s_hu_soli1_walk`, `s_hu_soli1_die` | Tầm bắn xa, bắn loạt, giữ khoảng cách | `snd_assault_*` / `snd_gun_sharp_*` |

---

## 5. Môi trường & Phản hồi va chạm (Environment & Materials)
- **Khu vực (TileSets sẵn có):**
  - Main Base (`s_tl_mainBase`, `s_tl_mainBase1`)
  - Street / Bacon (`s_street`, `s_street1`)
  - Mall (`s_tl_mall`, `s_tl_mall1`, `s_tl_mall_item`, `s_tl_mall_item1`)
  - Underground (`s_tl_under_base`, `s_tl_under_base1`)
- **Props & Colliders:** `s_wall`, `s_wall_colli`, `s_wood_frence`, `s_box`, `s_table`, `s_h_b1`, `s_tree_1`, `s_tree_2`, `s_entrance`, `s_spawner`.
- **Âm thanh đạn trúng vật liệu:**
  - Bê tông / Tường (`s_wall_colli`) → `snd_impact_concrete_1..4` (fallback: `snd_bullet_wall_hit`)
  - Đất / Mặt đường → `snd_impact_dirt_1..4`
  - Kính (Mall) → `snd_impact_glass_1..4`
  - Kim loại → `snd_impact_metal_1..4`
  - Gỗ (`s_wood_frence`, `s_box`, `s_table`) → `snd_impact_wood_1..4`
- **Âm thanh môi trường xa:** `snd_gun_distant_1..4`, `snd_gun_heavy_1..4`, `snd_gun_sharp_1..4`.
- **Nhạc nền:** `snd_background`.

---

## 6. HUD & Item Pickups
- **HUD Icons (32x32):** `s_i_ammo`, `s_i_backpack`, `s_i_body`, `s_i_flashlight`, `s_i_helmet`.
- **Pickups:**
  - Đạn: `s_9x19`, `s_45ACP`, `s_12GA`, `s_56x45mm`.
  - Hồi máu: `s_bandage_sm` (16x16), `s_bandage_lg` (16x16).

---

## 7. Phạm vi (Scope)
- **MVP (Must Have):** Di chuyển + va chạm tường, ngắm/bắn/nạp đạn 4 dòng súng có sprite, va chạm đạn + SFX theo vật liệu, Zombie Basic/Speed với FSM + pathfinding đơn giản, pickup đạn/băng gạc, HUD cơ bản (HP, đạn, súng).
- **Post-MVP (Nice to Have):** Địch Human/Soldier bắn trả, hệ thống shop NPC (`s_npc_store`), ánh sáng/bóng tối với `s_flashlight_mask`, sprite Assault Rifle, multi-room transition (`s_entrance`).
