/// @description M1-03/05/06 Movement, aiming, shooting, reloading, and feedback timers

var _dt = min(delta_time / 1000000, 0.05);

// Decay visual feedback timers even if dead
if (hit_flash_timer > 0) hit_flash_timer = max(0, hit_flash_timer - _dt);
if (muzzle_flash_timer > 0) muzzle_flash_timer = max(0, muzzle_flash_timer - _dt);
if (recoil_offset > 0) recoil_offset = max(0, recoil_offset - 18 * _dt);
if (fire_cooldown > 0) fire_cooldown = max(0, fire_cooldown - _dt);

if (is_dead) {
    exit;
}

// --- 1. Movement input & X/Y wall collision ---
var _ix = (keyboard_check(ord("D")) || keyboard_check(vk_right)) - (keyboard_check(ord("A")) || keyboard_check(vk_left));
var _iy = (keyboard_check(ord("S")) || keyboard_check(vk_down)) - (keyboard_check(ord("W")) || keyboard_check(vk_up));
var _moving = (_ix != 0 || _iy != 0);

if (_moving) {
    var _len = point_distance(0, 0, _ix, _iy);
    var _vx = (_ix / _len) * move_speed;
    var _vy = (_iy / _len) * move_speed;

    // Horizontal axis
    var _hit_x = instance_place(x + _vx, y, o_wall);
    if (_hit_x != noone) {
        last_hit_surface = _hit_x.surface_type;
        var _sx = sign(_vx);
        while (!place_meeting(x + _sx, y, o_wall)) {
            x += _sx;
        }
        _vx = 0;
    }
    x += _vx;

    // Vertical axis
    var _hit_y = instance_place(x, y + _vy, o_wall);
    if (_hit_y != noone) {
        last_hit_surface = _hit_y.surface_type;
        var _sy = sign(_vy);
        while (!place_meeting(x, y + _sy, o_wall)) {
            y += _sy;
        }
        _vy = 0;
    }
    y += _vy;

    sprite_index = s_p_1_walk;

    // Rhythmic footstep SFX & quiet stealth noise while moving
    footstep_timer -= _dt;
    if (footstep_timer <= 0) {
        audio_play_footstep(0.55);
        emit_noise(x, y, 55, "player");
        footstep_timer = footstep_interval;
    }
} else {
    sprite_index = s_p_1_idle;
    footstep_timer = 0.05;
}

// --- 2. Mouse aiming & horizontal sprite facing ---
aim_dir = point_direction(x, y + weapon_offset_y, mouse_x, mouse_y);
facing = (aim_dir > 90 && aim_dir < 270) ? -1 : 1;
image_xscale = facing;

// --- 3. Reloading (R key) ---
if (keyboard_check_pressed(ord("R"))) {
    start_reload();
}

if (is_reloading) {
    reload_timer -= _dt;
    if (reload_timer <= 0) {
        var _needed = weapon.mag_size - ammo_mag;
        var _load = min(_needed, ammo_reserve);
        ammo_mag += _load;
        ammo_reserve -= _load;
        is_reloading = false;
        reload_timer = 0;
    }
}

// --- 4. Shooting (Left Mouse Button) ---
var _fire_input = weapon.auto
    ? mouse_check_button(mb_left)
    : mouse_check_button_pressed(mb_left);

if (_fire_input && !is_reloading && fire_cooldown <= 0) {
    if (ammo_mag > 0) {
        ammo_mag -= 1;
        fire_cooldown = weapon.fire_rate;

        var _wx = x + facing * 2;
        var _wy = y + weapon_offset_y;
        muzzle_x = _wx + lengthdir_x(weapon.muzzle_dist, aim_dir);
        muzzle_y = _wy + lengthdir_y(weapon.muzzle_dist, aim_dir);

        // Guard against spawning bullet inside a wall right in front of the player
        var _spawn_wall = collision_line(_wx, _wy, muzzle_x, muzzle_y, o_wall, false, true);
        if (_spawn_wall != noone) {
            audio_play_surface_impact(_spawn_wall.surface_type, muzzle_x, muzzle_y);
        } else {
            repeat (weapon.pellets) {
                var _b = instance_create_layer(muzzle_x, muzzle_y, layer, o_bullet);
                _b.owner_id = id;
                _b.team = "player";
                _b.damage = weapon.damage;
                _b.move_speed = weapon.bullet_speed;
                _b.dir = aim_dir + random_range(-weapon.spread, weapon.spread);
                _b.sprite_index = weapon.bullet_sprite;
                _b.image_angle = _b.dir;
            }
        }

        // Audio, noise propagation (M1-07), and visual combat feedback
        audio_play_variant(weapon.shot_sounds, 12, 0.95, 0.96, 1.04);
        emit_noise(x, y, weapon.noise_radius, "player");
        recoil_offset = weapon.recoil_kick;
        muzzle_flash_timer = 0.04;
        if (instance_exists(o_camera)) {
            o_camera.add_shake(weapon.recoil_kick * 0.75);
        }
    } else if (ammo_reserve > 0) {
        // Clicking on empty mag starts reload automatically
        start_reload();
    }
}

// --- 5. Spatial audio listener ---
audio_listener_position(x, y, 0);
