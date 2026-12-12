/// @description Draw test probe, static visual scale reference, and optional collision debug

draw_self();

// Static visual scale reference (M1-01 only: Soldier, Pistol, Bullet, Crosshair)
var _ref_x = 128;
var _ref_y = 96;
draw_sprite(s_hu_soli1_idle, 0, _ref_x, _ref_y);
draw_sprite(s_pistol_FN57, 0, _ref_x + 36, _ref_y);
draw_sprite(s_bu_pis, 0, _ref_x + 68, _ref_y);
draw_sprite(s_crosshair, 0, _ref_x + 104, _ref_y);

if (debug_overlay) {
    // Draw probe collision mask (green)
    draw_set_color(c_lime);
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);

    // Draw wall & prop collision masks color-coded by surface_type
    with (o_wall) {
        switch (surface_type) {
            case "wood":  draw_set_color(c_orange); break;
            case "metal": draw_set_color(c_aqua);   break;
            case "glass": draw_set_color(c_yellow); break;
            case "dirt":  draw_set_color(c_olive);  break;
            default:      draw_set_color(c_red);    break; // concrete
        }
        draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);
    }
    draw_set_color(c_white);
}
