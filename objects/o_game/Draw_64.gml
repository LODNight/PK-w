/// @description Minimal combat + diagnostic HUD (toggle debug box with F2)

var _has_p = instance_exists(o_player);

// Always-visible compact combat status (HP & Ammo)
if (_has_p) {
    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(4, 4, 210, 42, false);
    draw_set_alpha(1.0);

    var _hp_col = (o_player.hp <= 30) ? c_red : c_lime;
    draw_set_color(_hp_col);
    draw_text(8, 6, "HP: " + string(o_player.hp) + " / " + string(o_player.hp_max));

    draw_set_color(c_white);
    var _ammo_str = o_player.is_reloading
        ? "RELOADING..."
        : ("AMMO: " + string(o_player.ammo_mag) + " / " + string(o_player.ammo_reserve) + " (" + o_player.weapon.name + ")");
    draw_text(8, 22, _ammo_str);

    if (o_player.is_dead) {
        var _cx = display_get_gui_width() * 0.5;
        var _cy = display_get_gui_height() * 0.5;
        draw_set_alpha(0.75);
        draw_set_color(c_black);
        draw_rectangle(_cx - 110, _cy - 22, _cx + 110, _cy + 22, false);
        draw_set_alpha(1.0);
        draw_set_halign(fa_center);
        draw_set_color(c_red);
        draw_text(_cx, _cy - 14, "YOU DIED");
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
draw_rectangle(4, 46, 390, 82, false);
draw_set_alpha(1.0);

draw_set_color(c_ltgray);
draw_text(8, 48, "Cam: " + string(_cw) + "x" + string(_ch) + " | Win: " + string(window_get_width()) + "x" + string(window_get_height()) + " | FPS: " + string(fps));
draw_text(8, 64, "[LMB] Shoot [R] Reload [J] TestDmg [F1/F2/F11] [Bksp] Reset");
draw_set_color(c_white);
