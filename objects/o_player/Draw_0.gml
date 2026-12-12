/// @description Draw player, recoil-kicked weapon, muzzle flash, reload bar, and crosshair

// Brief red/white hit flash on damage (M1-06)
var _col = (hit_flash_timer > 0) ? make_color_rgb(255, 110, 110) : c_white;
draw_sprite_ext(sprite_index, image_index, round(x), round(y), image_xscale, image_yscale, image_angle, _col, image_alpha);

// Draw equipped weapon with recoil kickback
if (!is_dead) {
    var _wx = x + facing * 2 - lengthdir_x(recoil_offset, aim_dir);
    var _wy = y + weapon_offset_y - lengthdir_y(recoil_offset, aim_dir);
    draw_sprite_ext(weapon.sprite, 0, round(_wx), round(_wy), 1, facing, aim_dir, _col, 1);

    // Brief muzzle flash at barrel tip
    if (muzzle_flash_timer > 0) {
        draw_set_color(make_color_rgb(255, 235, 150));
        draw_circle(round(muzzle_x), round(muzzle_y), 3, false);
        draw_set_color(c_white);
    }

    // Compact reload progress bar above player
    if (is_reloading && weapon.reload_time > 0) {
        var _pct = clamp(1 - (reload_timer / weapon.reload_time), 0, 1);
        var _bx = round(x - 10);
        var _by = round(y - 18);
        draw_set_color(c_black);
        draw_rectangle(_bx - 1, _by - 1, _bx + 21, _by + 3, false);
        draw_set_color(c_yellow);
        draw_rectangle(_bx, _by, _bx + round(20 * _pct), _by + 2, false);
        draw_set_color(c_white);
    }

    // Crisp pixel crosshair at mouse world position
    draw_sprite(s_crosshair, 0, round(mouse_x), round(mouse_y));
}
