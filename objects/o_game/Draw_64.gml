/// @description Minimal diagnostic HUD (toggle with F2)

if (!debug_overlay) {
    exit;
}

var _cw = instance_exists(o_camera) ? o_camera.cam_w : 0;
var _ch = instance_exists(o_camera) ? o_camera.cam_h : 0;
var _surf = instance_exists(o_player) ? o_player.last_hit_surface : "none";
var _wname = instance_exists(o_player) ? o_player.weapon.name : "none";

draw_set_alpha(0.65);
draw_set_color(c_black);
draw_rectangle(4, 4, 380, 72, false);
draw_set_alpha(1.0);

draw_set_color(c_white);
draw_text(8, 6,  "Cam: " + string(_cw) + "x" + string(_ch) + " | Win: " + string(window_get_width()) + "x" + string(window_get_height()) + " | FPS: " + string(fps));
draw_text(8, 22, "Weapon: " + _wname + " | Wall: " + _surf);
draw_text(8, 38, "Audio Test [T]: " + last_audio_test);
draw_text(8, 54, "[WASD] Move [Mouse] Aim [F1] Cam [F2] Debug [F11] Full [R] Reset");
