/// @description Draw player, aimed weapon sprite, and world-space crosshair

draw_self();

// Draw equipped weapon rotating toward mouse (flip vertically when aiming left)
var _wx = x + facing * 2;
var _wy = y + weapon_offset_y;
draw_sprite_ext(weapon.sprite, 0, round(_wx), round(_wy), 1, facing, aim_dir, c_white, 1);

// Draw crisp pixel crosshair at mouse world position
draw_sprite(s_crosshair, 0, round(mouse_x), round(mouse_y));
