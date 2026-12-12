/// @description M1-03/05/06 Player initialization (movement, aiming, shooting, reload, health)

move_speed = 2.0; // 120 px/sec @ 60 FPS
aim_dir = 0;
facing = 1; // 1 = right, -1 = left

// Equipped weapon & ammo state (M1-05)
weapon = weapon_get_config("pistol_fn57");
weapon_offset_y = 2;
ammo_mag = weapon.mag_size;
ammo_reserve = weapon.reserve_start;
fire_cooldown = 0;
is_reloading = false;
reload_timer = 0;

// Combat feedback state (M1-06)
recoil_offset = 0;
muzzle_flash_timer = 0;
muzzle_x = x;
muzzle_y = y;

// Health & damage state (M1-06)
hp_max = 100;
hp = hp_max;
is_dead = false;
hit_flash_timer = 0;

// Footstep cadence
footstep_timer = 0.05;
footstep_interval = 0.28;

// Surface tracking for debug/verification
last_hit_surface = "none";

// Lock collision mask to idle sprite (prevents 1px origin/bbox snag vs s_p_1_walk)
mask_index = s_p_1_idle;
sprite_index = s_p_1_idle;

/// @function start_reload()
start_reload = function() {
    if (is_reloading || ammo_mag >= weapon.mag_size || ammo_reserve <= 0) {
        return false;
    }
    is_reloading = true;
    reload_timer = weapon.reload_time;
    audio_play_variant(weapon.reload_sound, 10, 0.9, 0.97, 1.03);
    return true;
};

/// @function take_damage(_amount, _hit_dir)
take_damage = function(_amount, _hit_dir = 0) {
    if (is_dead || _amount <= 0) {
        return;
    }
    hp = max(0, hp - _amount);
    hit_flash_timer = 0.12;
    audio_play_variant(snd_zombie_hit_1, 10, 0.65, 0.9, 1.1);
    if (instance_exists(o_camera)) {
        o_camera.add_shake(3.5);
    }
    if (hp <= 0) {
        is_dead = true;
        is_reloading = false;
        sprite_index = s_p_1_idle;
    }
};

// Spatial audio listener & custom crosshair cursor
audio_falloff_set_model(audio_falloff_linear_distance_clamped);
audio_listener_orientation(0, 0, 1000, 0, -1, 0);
audio_listener_position(x, y, 0);
window_set_cursor(cr_none);

if (instance_exists(o_camera)) {
    o_camera.target = id;
    o_camera.cam_x = clamp(x - o_camera.cam_w * 0.5, 0, max(0, room_width - o_camera.cam_w));
    o_camera.cam_y = clamp(y - o_camera.cam_h * 0.5, 0, max(0, room_height - o_camera.cam_h));
}
