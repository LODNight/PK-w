/// @description M1-01 display toggles + M1-02 collision/wall-sliding test probe

// F1: Live toggle between 640x360 and 480x270 for visual comparison
if (keyboard_check_pressed(vk_f1) && instance_exists(o_camera)) {
    res_index = 1 - res_index;
    if (res_index == 0) {
        o_camera.set_resolution(640, 360);
    } else {
        o_camera.set_resolution(480, 270);
    }
}

// F2: Toggle collision bbox & surface_type debug overlay
if (keyboard_check_pressed(vk_f2)) {
    debug_overlay = !debug_overlay;
}

// F11: Toggle fullscreen
if (keyboard_check_pressed(vk_f11)) {
    window_set_fullscreen(!window_get_fullscreen());
}

// R: Quick room reset
if (keyboard_check_pressed(ord("R"))) {
    room_restart();
    exit;
}

// --- M1-02 Collision Test Probe (WASD / Arrow keys) ---
var _ix = (keyboard_check(ord("D")) || keyboard_check(vk_right)) - (keyboard_check(ord("A")) || keyboard_check(vk_left));
var _iy = (keyboard_check(ord("S")) || keyboard_check(vk_down)) - (keyboard_check(ord("W")) || keyboard_check(vk_up));

if (_ix != 0 || _iy != 0) {
    var _len = point_distance(0, 0, _ix, _iy);
    var _vx = (_ix / _len) * probe_speed;
    var _vy = (_iy / _len) * probe_speed;

    // Horizontal resolution with pixel-step contact (clean wall sliding)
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

    // Vertical resolution with pixel-step contact (clean corner sliding)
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

    // Switch animation while keeping mask_index locked to s_p_1_idle
    sprite_index = s_p_1_walk;
    if (_ix != 0) {
        image_xscale = sign(_ix);
    }
} else {
    sprite_index = s_p_1_idle;
}
