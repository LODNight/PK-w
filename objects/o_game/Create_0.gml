/// @description M1-01/M1-02 Controller + temporary collision/display test probe
// shortcut: probe movement in o_game is temporary for M1-01/M1-02 validation; remove when o_player is built in M1-03.

debug_overlay = true;
res_index = 0; // 0 = 640x360, 1 = 480x270

// Temporary collision-test probe settings
probe_speed = 2.0; // 120 px/sec @ 60 FPS
last_hit_surface = "none";

// Lock collision mask to idle sprite so switching to s_p_1_walk (1px origin shift) never snags walls
mask_index = s_p_1_idle;
sprite_index = s_p_1_idle;

if (instance_exists(o_camera)) {
    o_camera.target = id;
    o_camera.cam_x = clamp(x - o_camera.cam_w * 0.5, 0, max(0, room_width - o_camera.cam_w));
    o_camera.cam_y = clamp(y - o_camera.cam_h * 0.5, 0, max(0, room_height - o_camera.cam_h));
}
