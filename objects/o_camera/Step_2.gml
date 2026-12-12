/// @description Smooth camera follow clamped to room boundaries (End Step)

if (instance_exists(target)) {
    // Subtle mouse look-ahead clamped to look_ahead_max
    var _lx = clamp((mouse_x - target.x) * look_ahead_factor, -look_ahead_max, look_ahead_max);
    var _ly = clamp((mouse_y - target.y) * look_ahead_factor, -look_ahead_max, look_ahead_max);

    var _tx = (target.x + _lx) - cam_w * 0.5;
    var _ty = (target.y + _ly) - cam_h * 0.5;

    cam_x = lerp(cam_x, _tx, follow_lerp);
    cam_y = lerp(cam_y, _ty, follow_lerp);
}

var _max_x = max(0, room_width - cam_w);
var _max_y = max(0, room_height - cam_h);

cam_x = clamp(cam_x, 0, _max_x);
cam_y = clamp(cam_y, 0, _max_y);

// Snap to integer pixel to avoid sub-pixel shimmer
camera_set_view_pos(cam, round(cam_x), round(cam_y));
