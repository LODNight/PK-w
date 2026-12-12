/// @description Optional debug collision overlay (toggle with F2)

if (!debug_overlay) {
    exit;
}

// Draw player collision mask (green)
if (instance_exists(o_player)) {
    draw_set_color(c_lime);
    draw_rectangle(o_player.bbox_left, o_player.bbox_top, o_player.bbox_right, o_player.bbox_bottom, true);
}

// Draw wall & prop collision masks color-coded by surface_type
with (o_wall) {
    switch (surface_type) {
        case "wood":  draw_set_color(c_orange); break;
        case "metal": draw_set_color(c_aqua);   break;
        case "glass": draw_set_color(c_yellow); break;
        case "dirt":  draw_set_color(c_olive);  break;
        default:      draw_set_color(c_red);    break;
    }
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);
}

draw_set_color(c_white);
