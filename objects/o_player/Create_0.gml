/// @description M1-03 Player initialization (movement, aiming, footsteps, weapon config)

move_speed = 2.0; // 120 px/sec @ 60 FPS
aim_dir = 0;
facing = 1; // 1 = right, -1 = left

// Equipped weapon data (shooting/reload wired in M1-05)
weapon = weapon_get_config("pistol_fn57");
weapon_offset_y = 2;

// Footstep cadence
footstep_timer = 0.05;
footstep_interval = 0.28;

// Surface tracking for debug/verification
last_hit_surface = "none";

// Lock collision mask to idle sprite (prevents 1px origin/bbox snag vs s_p_1_walk)
mask_index = s_p_1_idle;
sprite_index = s_p_1_idle;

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
