/// @description M1-07 Lightweight noise propagation system connecting player actions to enemy hearing

/// @function emit_noise(_x, _y, _radius, _source_team)
/// @description Notifies all alive o_enemy instances within _radius of a noise event.
function emit_noise(_x, _y, _radius, _source_team = "player") {
    if (_radius <= 0) {
        return;
    }

    // Record for optional F2 debug ring visualization on o_game
    if (instance_exists(o_game)) {
        o_game.last_noise_x = _x;
        o_game.last_noise_y = _y;
        o_game.last_noise_r = _radius;
        o_game.last_noise_timer = 0.6;
    }

    if (_source_team != "player") {
        return;
    }

    with (o_enemy) {
        if (state == "DEAD") {
            continue;
        }
        if (point_distance(x, y, _x, _y) <= _radius) {
            on_hear_noise(_x, _y);
        }
    }
}
