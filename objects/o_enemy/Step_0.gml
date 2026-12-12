/// @description M1-08 Human Soldier FSM (PATROL -> INVESTIGATE -> CHASE -> ATTACK -> DEAD)

var _dt = min(delta_time / 1000000, 0.05);

if (hit_flash_timer > 0) hit_flash_timer = max(0, hit_flash_timer - _dt);
if (muzzle_flash_timer > 0) muzzle_flash_timer = max(0, muzzle_flash_timer - _dt);

if (state == "DEAD") {
    exit;
}

// --- Perception check against living player ---
var _player_alive = (instance_exists(o_player) && !o_player.is_dead);
var _sees_player = false;
var _dist_player = 99999;

if (_player_alive) {
    _dist_player = point_distance(x, y, o_player.x, o_player.y);
    // Wider peripheral awareness once already alerted (CHASE / ATTACK)
    var _fov = (state == "CHASE" || state == "ATTACK") ? 180 : vision_half_fov;
    _sees_player = perception_can_see(x, y, look_dir, o_player.x, o_player.y, vision_range, _fov);

    if (_sees_player) {
        last_known_x = o_player.x;
        last_known_y = o_player.y;
        investigate_timer = 4.5;
    }
}

var _moved = false;

// --- FSM execution ---
switch (state) {
    case "PATROL":
        if (_sees_player) {
            state = "CHASE";
            fire_timer = attack_windup;
            break;
        }

        if (patrol_wait_timer > 0) {
            patrol_wait_timer -= _dt;
        } else {
            var _tx = patrol_to_end ? patrol_x : home_x;
            var _ty = patrol_to_end ? patrol_y : home_y;
            var _arrived = move_toward_point(_tx, _ty, patrol_speed);
            if (_arrived) {
                patrol_to_end = !patrol_to_end;
                patrol_wait_timer = 1.2;
            } else {
                _moved = true;
            }
        }
        break;

    case "INVESTIGATE":
        if (_sees_player) {
            state = "CHASE";
            fire_timer = attack_windup;
            break;
        }

        investigate_timer -= _dt;
        var _reached = move_toward_point(last_known_x, last_known_y, patrol_speed * 1.15);
        if (!_reached) {
            _moved = true;
        }
        if (investigate_timer <= 0) {
            state = "PATROL";
        }
        break;

    case "CHASE":
        if (!_player_alive) {
            state = "PATROL";
            break;
        }
        if (!_sees_player) {
            state = "INVESTIGATE";
            break;
        }

        look_dir = point_direction(x, y, o_player.x, o_player.y);
        if (_dist_player <= attack_range) {
            state = "ATTACK";
            fire_timer = max(fire_timer, attack_windup);
        } else {
            move_toward_point(o_player.x, o_player.y, chase_speed);
            _moved = true;
        }
        break;

    case "ATTACK":
        if (!_player_alive) {
            state = "PATROL";
            break;
        }
        if (!_sees_player) {
            state = "INVESTIGATE";
            break;
        }
        if (_dist_player > attack_range + 32) {
            state = "CHASE";
            break;
        }

        look_dir = point_direction(x, y, o_player.x, o_player.y);
        fire_timer -= _dt;
        if (fire_timer <= 0) {
            fire_timer = attack_cooldown;

            var _wx = x + facing * 2;
            var _wy = y + 2;
            muzzle_x = _wx + lengthdir_x(weapon.muzzle_dist, look_dir);
            muzzle_y = _wy + lengthdir_y(weapon.muzzle_dist, look_dir);

            if (collision_line(_wx, _wy, muzzle_x, muzzle_y, o_wall, false, true) == noone) {
                var _b = instance_create_layer(muzzle_x, muzzle_y, layer, o_bullet);
                _b.owner_id = id;
                _b.team = "enemy";
                _b.damage = 18;
                _b.move_speed = 9;
                _b.dir = look_dir + random_range(-4, 4);
                _b.sprite_index = weapon.bullet_sprite;
                _b.image_angle = _b.dir;
            }

            audio_play_variant_at(weapon.shot_sounds, x, y, 11, 0.85, 0.92, 1.05, 140, 620);
            muzzle_flash_timer = 0.05;
        }
        break;
}

// --- Sprite facing & animation ---
facing = (look_dir > 90 && look_dir < 270) ? -1 : 1;
image_xscale = facing;
sprite_index = _moved ? s_hu_soli1_walk : s_hu_soli1_idle;
