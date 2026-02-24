hsp = 0;
vsp = 0;
grav = 0.5;
walk = 6;
jump = -10;
mining_range = 180;

zoom = 1.3;

cam_w = window_get_width()  / zoom;
cam_h = window_get_height() / zoom;

camera = camera_create();
view_enabled = true;
view_visible[0] = true;
view_camera[0] = camera;
camera_set_view_size(camera, cam_w, cam_h);
surface_resize(application_surface, window_get_width(), window_get_height());
display_set_gui_size(window_get_width(), window_get_height());