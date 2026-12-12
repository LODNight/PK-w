/// @description Controller hotkeys (F1 res, F2 debug, F11 full, J test dmg, Backspace reset)

// F1: Toggle 640x360 <-> 480x270
if (keyboard_check_pressed(vk_f1) && instance_exists(o_camera)) {
    res_index = 1 - res_index;
    if (res_index == 0) {
        o_camera.set_resolution(640, 360);
    } else {
        o_camera.set_resolution(480, 270);
    }
}

// F2: Toggle collision bbox & diagnostic HUD
if (keyboard_check_pressed(vk_f2)) {
    debug_overlay = !debug_overlay;
}

// F11: Toggle fullscreen
if (keyboard_check_pressed(vk_f11)) {
    window_set_fullscreen(!window_get_fullscreen());
}

// J: Temporary M1-06 damage & hit-flash test on o_player
if (keyboard_check_pressed(ord("J")) && instance_exists(o_player)) {
    o_player.take_damage(20, 180);
}

// Backspace (or Enter when dead): Room restart (R is reserved for Reload)
if (keyboard_check_pressed(vk_backspace) || (instance_exists(o_player) && o_player.is_dead && keyboard_check_pressed(vk_enter))) {
    room_restart();
    exit;
}
