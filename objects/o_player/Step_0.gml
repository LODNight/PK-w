/// @description M1-03 Normalized 8-dir movement, wall sliding, mouse aim, and footsteps

var _dt = min(delta_time / 1000000, 0.05);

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

    // Rhythmic footstep SFX while moving
    footstep_timer -= _dt;
    if (footstep_timer <= 0) {
        audio_play_footstep(0.55);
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

// --- 3. Spatial audio listener ---
audio_listener_position(x, y, 0);
