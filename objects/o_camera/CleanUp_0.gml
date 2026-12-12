/// @description Destroy manually created camera on cleanup

if (cam != -1) {
    camera_destroy(cam);
    cam = -1;
}
