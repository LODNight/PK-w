/// @description M1-08 Human Guard / Soldier (s_hu_soli1_*) initialization & FSM helpers

// Lock collision mask to idle sprite (prevents 1px origin/bbox snag vs s_hu_soli1_walk)
sprite_index = s_hu_soli1_idle;
mask_index = s_hu_soli1_idle;

// Health & combat state
hp_max = 60;
hp = hp_max;
hit_flash_timer = 0;

// FSM: "PATROL", "INVESTIGATE", "CHASE", "ATTACK", "DEAD"
state = "PATROL";

// Patrol waypoints (can be overridden in Room1 InstanceCreationCode)
home_x = x;
home_y = y;
patrol_x = x + 128;
patrol_y = y;
patrol_to_end = true;
patrol_wait_timer = 0;

// Movement & facing
patrol_speed = 0.85;
chase_speed = 1.35;
look_dir = 0;
facing = 1;

// Perception & memory
vision_range = 220;
vision_half_fov = 45; // 90-degree cone
last_known_x = x;
last_known_y = y;
investigate_timer = 0;

// Ranged combat (Pokarov sidearm)
weapon = weapon_get_config("pistol_pokarov");
attack_range = 175;
attack_windup = 0.35;
attack_cooldown = 0.75;
fire_timer = attack_windup;
muzzle_flash_timer = 0;
muzzle_x = x;
muzzle_y = y;

/// @function move_toward_point(_tx, _ty, _spd)
/// @description Moves toward target with X/Y wall sliding and mild corner nudge.
move_toward_point = function(_tx, _ty, _spd) {
    var _dist = point_distance(x, y, _tx, _ty);
    if (_dist <= _spd) {
        return true; // arrived
    }

    var _dir = point_direction(x, y, _tx, _ty);
    look_dir = _dir;
    var _vx = lengthdir_x(_spd, _dir);
    var _vy = lengthdir_y(_spd, _dir);

    var _blocked_x = false;
    var _blocked_y = false;

    if (!place_meeting(x + _vx, y, o_wall)) {
        x += _vx;
    } else {
        _blocked_x = true;
        var _sx = sign(_vx);
        while (_sx != 0 && !place_meeting(x + _sx, y, o_wall)) {
            x += _sx;
        }
    }

    if (!place_meeting(x, y + _vy, o_wall)) {
        y += _vy;
    } else {
        _blocked_y = true;
        var _sy = sign(_vy);
        while (_sy != 0 && !place_meeting(x, y + _sy, o_wall)) {
            y += _sy;
        }
    }

    // Mild corner-sliding nudge if blocked on one axis
    if (_blocked_x && !_blocked_y && abs(_vy) < _spd * 0.5) {
        var _nudge_y = (_ty >= y) ? _spd * 0.6 : -_spd * 0.6;
        if (!place_meeting(x, y + _nudge_y, o_wall)) y += _nudge_y;
    } else if (_blocked_y && !_blocked_x && abs(_vx) < _spd * 0.5) {
        var _nudge_x = (_tx >= x) ? _spd * 0.6 : -_spd * 0.6;
        if (!place_meeting(x + _nudge_x, y, o_wall)) x += _nudge_x;
    }

    return false;
};

/// @function on_hear_noise(_nx, _ny)
/// @description Triggered by emit_noise when a sound reaches this guard.
on_hear_noise = function(_nx, _ny) {
    if (state == "DEAD") {
        return;
    }
    last_known_x = _nx;
    last_known_y = _ny;
    investigate_timer = 4.5;
    if (state == "PATROL" || state == "INVESTIGATE") {
        state = "INVESTIGATE";
    }
};

/// @function take_damage(_amount, _hit_dir)
take_damage = function(_amount, _hit_dir = 0) {
    if (state == "DEAD" || _amount <= 0) {
        return;
    }

    hp = max(0, hp - _amount);
    hit_flash_timer = 0.10;
    audio_play_variant(snd_zombie_hit_1, 10, 0.7, 0.92, 1.08);

    if (hp <= 0) {
        state = "DEAD";
        sprite_index = s_hu_soli1_die;
        image_index = 0;
        image_speed = 0;
        mask_index = -1; // Disable collision & bullet hits when dead
        return;
    }

    // Surviving a hit alerts the guard toward the incoming shot direction
    if (instance_exists(o_player) && !o_player.is_dead) {
        last_known_x = o_player.x;
        last_known_y = o_player.y;
        look_dir = point_direction(x, y, o_player.x, o_player.y);
        investigate_timer = 5.0;
        if (state == "PATROL" || state == "INVESTIGATE") {
            state = "CHASE";
        }
    }
};
