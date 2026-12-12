/// @description Room controller: display toggles, debug overlay, and noise ring tracker

debug_overlay = false; // Toggle with F2
res_index = 0; // 0 = 640x360, 1 = 480x270

// M1-07 debug noise ring visualization
last_noise_x = 0;
last_noise_y = 0;
last_noise_r = 0;
last_noise_timer = 0;
