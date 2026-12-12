/// @description Controller hotkeys (F1 resolution, F2 debug, F11 fullscreen, T audio test, R reset)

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

// T: M1-04 smoke test for scr_audio + scr_weapons (cycles surface impact SFX at mouse position)
if (keyboard_check_pressed(ord("T"))) {
    var _surf = test_surfaces[test_surface_idx];
    test_surface_idx = (test_surface_idx + 1) mod array_length(test_surfaces);
    audio_play_surface_impact(_surf, mouse_x, mouse_y);
    last_audio_test = "impact:" + _surf;
}

// R: Room restart
if (keyboard_check_pressed(ord("R"))) {
    room_restart();
    exit;
}
