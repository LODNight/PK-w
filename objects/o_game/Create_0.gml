/// @description Room controller: display toggles, debug overlay, and M1-04 audio smoke test

debug_overlay = true;
res_index = 0; // 0 = 640x360, 1 = 480x270

// M1-04 smoke-test cycle index for surface impact SFX
test_surface_idx = 0;
test_surfaces = ["concrete", "wood", "metal", "glass", "dirt"];
last_audio_test = "none";
