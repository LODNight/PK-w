/// @description Optional debug overlay: collision boxes, enemy vision cones, and noise ring (F2)

if (!debug_overlay) {
    exit;
}

// Player collision mask (lime)
if (instance_exists(o_player)) {
    draw_set_color(c_lime);
    draw_rectangle(o_player.bbox_left, o_player.bbox_top, o_player.bbox_right, o_player.bbox_bottom, true);
}

// Wall & prop collision masks color-coded by surface_type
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

// Enemy vision cones, bboxes, and FSM state labels
with (o_enemy) {
    if (state != "DEAD") {
        draw_set_color(c_fuchsia);
        draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);

        draw_set_alpha(0.35);
        draw_set_color(state == "PATROL" ? c_yellow : c_red);
        var _d1 = look_dir - vision_half_fov;
        var _d2 = look_dir + vision_half_fov;
        draw_line(x, y, x + lengthdir_x(vision_range, _d1), y + lengthdir_y(vision_range, _d1));
        draw_line(x, y, x + lengthdir_x(vision_range, _d2), y + lengthdir_y(vision_range, _d2));
        draw_set_alpha(1.0);
    }

    draw_set_color(c_white);
    draw_text(round(x - 18), round(y + 14), state + " (" + string(hp) + ")");
}

// Fading noise ring visualization
if (last_noise_timer > 0) {
    draw_set_alpha(clamp(last_noise_timer / 0.6, 0, 1) * 0.7);
    draw_set_color(c_aqua);
    draw_circle(last_noise_x, last_noise_y, last_noise_r, true);
    draw_set_alpha(1.0);
}

draw_set_color(c_white);
