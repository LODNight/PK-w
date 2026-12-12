/// @description M1-04 Data-driven weapon configuration structs

/// @function weapon_get_config(_weapon_id)
function weapon_get_config(_weapon_id) {
    switch (_weapon_id) {
        case "pistol_fn57":
            return {
                id: "pistol_fn57",
                name: "FN57 Pistol",
                sprite: s_pistol_FN57,
                bullet_sprite: s_bu_pis,
                auto: false,
                damage: 25,
                fire_rate: 0.22,
                mag_size: 12,
                reserve_start: 36,
                reload_time: 1.15,
                bullet_speed: 14,
                pellets: 1,
                spread: 1.5,
                noise_radius: 280,
                muzzle_dist: 13,
                recoil_kick: 2.0,
                shot_sounds: [snd_pistol_shot_1, snd_pistol_shot_2, snd_pistol_shot_3, snd_pistol_shot_4],
                reload_sound: snd_pistol_reload,
                mag_out_sounds: [snd_mag_out_1, snd_mag_out_2, snd_mag_out_3]
            };

        case "pistol_pokarov":
            return {
                id: "pistol_pokarov",
                name: "Pokarov Pistol",
                sprite: s_pistol_Pokarov,
                bullet_sprite: s_bu_pis,
                auto: false,
                damage: 20,
                fire_rate: 0.30,
                mag_size: 8,
                reserve_start: 32,
                reload_time: 1.20,
                bullet_speed: 12,
                pellets: 1,
                spread: 2.5,
                noise_radius: 260,
                muzzle_dist: 14,
                recoil_kick: 1.8,
                shot_sounds: [snd_pistol_shot_1, snd_pistol_shot_2, snd_pistol_shot_3, snd_pistol_shot_4],
                reload_sound: snd_pistol_reload,
                mag_out_sounds: [snd_mag_out_1, snd_mag_out_2, snd_mag_out_3]
            };

        case "shotgun_tus34":
            return {
                id: "shotgun_tus34",
                name: "TUS-34 Shotgun",
                sprite: s_shot_Tus34,
                bullet_sprite: s_bu_shot,
                auto: false,
                damage: 14,
                fire_rate: 0.75,
                mag_size: 6,
                reserve_start: 18,
                reload_time: 1.40,
                bullet_speed: 13,
                pellets: 6,
                spread: 10.0,
                noise_radius: 420,
                muzzle_dist: 24,
                recoil_kick: 4.5,
                shot_sounds: [snd_shotgun_shot_1, snd_shotgun_shot_2, snd_shotgun_shot_3, snd_shotgun_shot_4, snd_shotgun_shot_5, snd_shotgun_shot_6, snd_shotgun_shot_7],
                reload_sound: snd_shotgun_reload,
                mag_out_sounds: [snd_mag_out_1, snd_mag_out_2, snd_mag_out_3]
            };

        case "smg_p90":
            return {
                id: "smg_p90",
                name: "P90 SMG",
                sprite: s_sub_P90,
                bullet_sprite: s_bu_sub,
                auto: true,
                damage: 15,
                fire_rate: 0.09,
                mag_size: 30,
                reserve_start: 90,
                reload_time: 1.45,
                bullet_speed: 15,
                pellets: 1,
                spread: 4.0,
                noise_radius: 340,
                muzzle_dist: 18,
                recoil_kick: 1.2,
                shot_sounds: [snd_smg_shot_1, snd_smg_shot_2, snd_smg_shot_3, snd_smg_shot_4, snd_smg_shot_5],
                reload_sound: snd_smg_reload,
                mag_out_sounds: [snd_mag_out_1, snd_mag_out_2, snd_mag_out_3]
            };

        case "sniper_nozin":
            return {
                id: "sniper_nozin",
                name: "Nozin Sniper",
                sprite: s_snip_NozinV1,
                bullet_sprite: s_bu_snip,
                auto: false,
                damage: 85,
                fire_rate: 1.05,
                mag_size: 5,
                reserve_start: 15,
                reload_time: 1.50,
                bullet_speed: 22,
                pellets: 1,
                spread: 0.4,
                noise_radius: 520,
                muzzle_dist: 28,
                recoil_kick: 5.5,
                shot_sounds: [snd_snip_shot_1, snd_snip_shot_2, snd_snip_shot_3, snd_snip_shot_4, snd_snip_shot_5, snd_snip_shot_6, snd_snip_shot_7, snd_snip_shot_8],
                reload_sound: snd_snip_reload,
                mag_out_sounds: [snd_mag_out_1, snd_mag_out_2, snd_mag_out_3]
            };

        default:
            return weapon_get_config("pistol_fn57");
    }
}
