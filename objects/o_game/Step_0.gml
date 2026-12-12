/// @description Controller hotkeys (F1 res, F2 debug, F11 full, Enter/Backspace restart)

var _dt = min(delta_time / 1000000, 0.05);
if (last_noise_timer > 0) {
    last_noise_timer = max(0, last_noise_timer - _dt);
}

// F1: Toggle 640x360 <-> 480x270
if (keyboard_check_pressed(vk_f1) && instance_exists(o_camera)) {
    res_index = 1 - res_index;
    if (res_index == 0) {
        o_camera.set_resolution(640, 360);
    } else {
        o_camera.set_resolution(480, 270);
    }
}

// F2: Toggle collision, vision cone, and noise debug overlay
if (keyboard_check_pressed(vk_f2)) {
    debug_overlay = !debug_overlay;
}

// F11: Toggle fullscreen
if (keyboard_check_pressed(vk_f11)) {
    window_set_fullscreen(!window_get_fullscreen());
}

// Restart: Backspace anytime, or Enter when player is dead
if (keyboard_check_pressed(vk_backspace) || (instance_exists(o_player) && o_player.is_dead && keyboard_check_pressed(vk_enter))) {
    room_restart();
    exit;
}
