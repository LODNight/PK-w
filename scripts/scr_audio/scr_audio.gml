/// @description M1-04 Reusable audio playback helpers (variant selection, pitch jitter, impact throttle)

/// @function audio_play_variant(_sounds, _priority, _gain, _pitch_min, _pitch_max)
function audio_play_variant(_sounds, _priority = 10, _gain = 1.0, _pitch_min = 0.95, _pitch_max = 1.05) {
    var _snd = is_array(_sounds)
        ? _sounds[irandom(array_length(_sounds) - 1)]
        : _sounds;

    if (!audio_exists(_snd)) {
        return -1;
    }

    var _pitch = random_range(_pitch_min, _pitch_max);
    return audio_play_sound(_snd, _priority, false, _gain, 0, _pitch);
}

/// @function audio_play_variant_at(_sounds, _x, _y, _priority, _gain, _pitch_min, _pitch_max, _falloff_ref, _falloff_max)
function audio_play_variant_at(
    _sounds,
    _x,
    _y,
    _priority = 10,
    _gain = 1.0,
    _pitch_min = 0.95,
    _pitch_max = 1.05,
    _falloff_ref = 120,
    _falloff_max = 600
) {
    var _snd = is_array(_sounds)
        ? _sounds[irandom(array_length(_sounds) - 1)]
        : _sounds;

    if (!audio_exists(_snd)) {
        return -1;
    }

    var _inst = audio_play_sound_at(_snd, _x, _y, 0, _falloff_ref, _falloff_max, 1, false, _priority);
    if (_inst != -1) {
        audio_sound_gain(_inst, _gain, 0);
        audio_sound_pitch(_inst, random_range(_pitch_min, _pitch_max));
    }
    return _inst;
}

/// @function audio_play_surface_impact(_surface_type, _x, _y)
/// @description Plays material-matched bullet impact SFX with per-window throttle to prevent clipping.
function audio_play_surface_impact(_surface_type, _x, _y) {
    static _last_impact_ms = -1000;
    var _min_gap_ms = 35;

    if (current_time - _last_impact_ms < _min_gap_ms) {
        return -1;
    }
    _last_impact_ms = current_time;

    var _pool;
    switch (_surface_type) {
        case "concrete":
            _pool = [snd_impact_concrete_1, snd_impact_concrete_2, snd_impact_concrete_3, snd_impact_concrete_4];
            break;
        case "wood":
            _pool = [snd_impact_wood_1, snd_impact_wood_2, snd_impact_wood_3, snd_impact_wood_4];
            break;
        case "metal":
            _pool = [snd_impact_metal_1, snd_impact_metal_2, snd_impact_metal_3, snd_impact_metal_4];
            break;
        case "glass":
            _pool = [snd_impact_glass_1, snd_impact_glass_2, snd_impact_glass_3, snd_impact_glass_4];
            break;
        case "dirt":
            _pool = [snd_impact_dirt_1, snd_impact_dirt_2, snd_impact_dirt_3, snd_impact_dirt_4];
            break;
        default:
            _pool = [snd_bullet_wall_hit];
            break;
    }

    return audio_play_variant_at(_pool, _x, _y, 8, 0.85, 0.94, 1.06, 100, 520);
}

/// @function audio_play_footstep(_gain)
function audio_play_footstep(_gain = 0.55) {
    return audio_play_variant(snd_footstep, 5, _gain, 0.90, 1.12);
}
