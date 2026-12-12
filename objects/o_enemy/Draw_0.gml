/// @description Draw Human Soldier, weapon, muzzle flash, and subtle alert marker

var _col = (hit_flash_timer > 0) ? make_color_rgb(255, 110, 110) : c_white;
draw_sprite_ext(sprite_index, image_index, round(x), round(y), image_xscale, image_yscale, image_angle, _col, image_alpha);

if (state != "DEAD") {
    // Draw guard's Pokarov pistol aimed along look_dir
    var _wx = x + facing * 2;
    var _wy = y + 2;
    draw_sprite_ext(weapon.sprite, 0, round(_wx), round(_wy), 1, facing, look_dir, _col, 1);

    if (muzzle_flash_timer > 0) {
        draw_set_color(make_color_rgb(255, 220, 130));
        draw_circle(round(muzzle_x), round(muzzle_y), 3, false);
    }

    // Compact tactical alert cue (? investigating, ! alerted/combat)
    if (state == "INVESTIGATE" || state == "CHASE" || state == "ATTACK") {
        draw_set_halign(fa_center);
        draw_set_color(state == "INVESTIGATE" ? c_yellow : c_red);
        draw_text(round(x), round(y - 24), state == "INVESTIGATE" ? "?" : "!");
        draw_set_halign(fa_left);
    }
    draw_set_color(c_white);
}
