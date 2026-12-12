/// @description M1-01 Pixel-perfect camera & display setup

cam_w = 640;
cam_h = 360;
win_w = 1280;
win_h = 720;

follow_lerp = 0.15;
look_ahead_factor = 0.12;
look_ahead_max = 28;
target = noone;

// Screen shake (M1-06)
shake_mag = 0;
shake_decay = 18;

/// @function add_shake(_amount)
add_shake = function(_amount) {
    shake_mag = max(shake_mag, _amount);
};

cam_x = 0;
cam_y = 0;
cam = camera_create_view(0, 0, cam_w, cam_h, 0, -1, -1, -1, 0, 0);

view_enabled = true;
view_visible[0] = true;
view_set_camera(0, cam);
view_wport[0] = win_w;
view_hport[0] = win_h;

/// @function set_resolution(_w, _h)
/// @description Switch virtual camera resolution cleanly for visual testing (640x360 vs 480x270)
set_resolution = function(_w, _h) {
    cam_w = _w;
    cam_h = _h;

    gpu_set_texfilter(false);
    camera_set_view_size(cam, cam_w, cam_h);
    surface_resize(application_surface, cam_w, cam_h);
    display_set_gui_size(cam_w, cam_h);

    // Clamp immediately after resize
    var _max_x = max(0, room_width - cam_w);
    var _max_y = max(0, room_height - cam_h);
    cam_x = clamp(cam_x, 0, _max_x);
    cam_y = clamp(cam_y, 0, _max_y);
    camera_set_view_pos(cam, round(cam_x), round(cam_y));
};

set_resolution(cam_w, cam_h);
window_set_size(win_w, win_h);
window_center();
