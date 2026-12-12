/// @description M1-02 Solid wall / cover obstacle with surface type

// Valid surface types matching imported bullet impact sounds:
// "concrete", "wood", "metal", "glass", "dirt"
surface_type = "concrete";

/// @function configure_prop(_sprite, _surface)
/// @description Switch this obstacle to a prop sprite (e.g. s_box, s_wood_frence)
///              and lock its mask to match the prop's own bounding box/origin.
configure_prop = function(_sprite, _surface) {
    sprite_index = _sprite;
    mask_index = _sprite;
    surface_type = _surface;
};
