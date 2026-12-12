/// @description M1-09 Minimal Cold War combat HUD + optional F2 diagnostic strip

var _has_p = instance_exists(o_player);
var _alive_enemies = 0;
with (o_enemy) {
    if (state != "DEAD") _alive_enemies += 1;
}

if (_has_p) {
    // Compact grounded dark HUD panel (top-left)
    draw_set_alpha(0.72);
    draw_set_color(c_black);
    draw_rectangle(6, 6, 178, 46, false);
    draw_set_alpha(1.0);

    // HP bar + numeric readout
    var _hp_pct = clamp(o_player.hp / max(1, o_player.hp_max), 0, 1);
    var _hp_col = (o_player.hp <= 30) ? make_color_rgb(210, 60, 50) : make_color_rgb(95, 175, 95);
    draw_set_color(make_color_rgb(45, 45, 45));
    draw_rectangle(10, 10, 110, 20, false);
    draw_set_color(_hp_col);
    if (_hp_pct > 0) {
        draw_rectangle(10, 10, 10 + round(100 * _hp_pct), 20, false);
    }
    draw_set_color(c_white);
    draw_text(116, 8, string(o_player.hp) + " HP");

    // Ammo icon (s_i_ammo 32x32 scaled to 16x16) + mag / reserve
    draw_sprite_ext(s_i_ammo, 0, 10, 26, 0.5, 0.5, 0, c_white, 1);
    var _ammo_str = o_player.is_reloading
        ? "RELOADING..."
        : (string(o_player.ammo_mag) + " / " + string(o_player.ammo_reserve) + "  |  Hostiles: " + string(_alive_enemies));
    draw_set_color(o_player.ammo_mag == 0 ? c_yellow : c_white);
    draw_text(30, 27, _ammo_str);
    draw_set_color(c_white);

    // Death or Area Clear banner
    if (o_player.is_dead) {
        var _cx = display_get_gui_width() * 0.5;
        var _cy = display_get_gui_height() * 0.5;
        draw_set_alpha(0.8);
        draw_set_color(c_black);
        draw_rectangle(_cx - 120, _cy - 24, _cx + 120, _cy + 24, false);
        draw_set_alpha(1.0);
        draw_set_halign(fa_center);
        draw_set_color(make_color_rgb(220, 65, 55));
        draw_text(_cx, _cy - 16, "YOU DIED");
        draw_set_color(c_white);
        draw_text(_cx, _cy + 2, "Press ENTER or BACKSPACE to Restart");
        draw_set_halign(fa_left);
    }
}

if (!debug_overlay) {
    exit;
}

var _cw = instance_exists(o_camera) ? o_camera.cam_w : 0;
var _ch = instance_exists(o_camera) ? o_camera.cam_h : 0;

draw_set_alpha(0.6);
draw_set_color(c_black);
draw_rectangle(6, 50, 390, 84, false);
draw_set_alpha(1.0);

draw_set_color(c_ltgray);
draw_text(10, 52, "Cam: " + string(_cw) + "x" + string(_ch) + " | Win: " + string(window_get_width()) + "x" + string(window_get_height()) + " | FPS: " + string(fps));
draw_text(10, 68, "[WASD] Move [LMB] Shoot [R] Reload [F1/F2/F11] [Bksp] Reset");
draw_set_color(c_white);
