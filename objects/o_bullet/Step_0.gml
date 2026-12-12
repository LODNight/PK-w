/// @description M1-05 Anti-tunneling segment sweep against walls and actors

var _dt = min(delta_time / 1000000, 0.05);
life_timer -= _dt;
if (life_timer <= 0) {
    instance_destroy();
    exit;
}

prev_x = x;
prev_y = y;

var _nx = x + lengthdir_x(move_speed, dir);
var _ny = y + lengthdir_y(move_speed, dir);

// 1. Check wall/cover hit along the full travel segment (prevents tunneling through thin walls)
var _wall = collision_line(x, y, _nx, _ny, o_wall, false, true);
if (_wall != noone) {
    audio_play_surface_impact(_wall.surface_type, _nx, _ny);
    instance_destroy();
    exit;
}

// 2. Check actor hit by team
if (team == "player") {
    var _e = collision_line(x, y, _nx, _ny, o_enemy, false, true);
    if (_e != noone && _e != owner_id && _e.state != "DEAD") {
        _e.take_damage(damage, dir);
        instance_destroy();
        exit;
    }
} else if (team == "enemy") {
    var _p = collision_line(x, y, _nx, _ny, o_player, false, true);
    if (_p != noone && _p != owner_id && !_p.is_dead) {
        _p.take_damage(damage, dir);
        instance_destroy();
        exit;
    }
}

x = _nx;
y = _ny;
image_angle = dir;

// Destroy if out of room bounds
if (x < -16 || x > room_width + 16 || y < -16 || y > room_height + 16) {
    instance_destroy();
}
