/// @description Draw crisp 1px tracer trail + bullet sprite for readability at 640x360

draw_set_alpha(0.65);
draw_set_color(make_color_rgb(255, 224, 140));
draw_line(round(prev_x), round(prev_y), round(x), round(y));
draw_set_alpha(1.0);
draw_set_color(c_white);

draw_self();
