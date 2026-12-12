/// @description M1-07 Line-of-sight and vision cone helpers for enemy perception

/// @function perception_has_los(_x1, _y1, _x2, _y2)
/// @description Returns true when no o_wall blocks the line segment between two points.
function perception_has_los(_x1, _y1, _x2, _y2) {
    return (collision_line(_x1, _y1, _x2, _y2, o_wall, false, true) == noone);
}

/// @function perception_can_see(_x1, _y1, _look_dir, _x2, _y2, _range, _half_fov)
/// @description Checks distance, vision cone angle, and wall occlusion.
function perception_can_see(_x1, _y1, _look_dir, _x2, _y2, _range, _half_fov) {
    var _dist = point_distance(_x1, _y1, _x2, _y2);
    if (_dist > _range) {
        return false;
    }

    var _dir_to = point_direction(_x1, _y1, _x2, _y2);
    if (abs(angle_difference(_look_dir, _dir_to)) > _half_fov) {
        return false;
    }

    return perception_has_los(_x1, _y1, _x2, _y2);
}
