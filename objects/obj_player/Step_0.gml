hsp = (keyboard_check(vk_right) - keyboard_check(vk_left)) * walk;
vsp += grav;

var on_ground = place_meeting(x, y + 1, obj_wall) || place_meeting(x, y + 1, obj_wall_stone) || place_meeting(x, y + 1, obj_wall_bedrock);

if (on_ground) {
    if (keyboard_check_pressed(vk_up)) {
        vsp = jump;
    }
}

if (!place_meeting(x + hsp, y, obj_wall) && !place_meeting(x + hsp, y, obj_wall_stone) && !place_meeting(x + hsp, y, obj_wall_bedrock)) {
    x += hsp;
}

if (!place_meeting(x, y + vsp, obj_wall) && !place_meeting(x, y + vsp, obj_wall_stone) && !place_meeting(x, y + vsp, obj_wall_bedrock)) {
    y += vsp;
} else {
    while (!place_meeting(x, y + sign(vsp), obj_wall) && !place_meeting(x, y + sign(vsp), obj_wall_stone) && !place_meeting(x, y + sign(vsp), obj_wall_bedrock)) {
        y += sign(vsp);
    }
    vsp = 0;
}

if (y > room_height) {
    room_restart();
}

if (keyboard_check_pressed(vk_f11) || keyboard_check_pressed(ord("F"))) {
    window_set_fullscreen(!window_get_fullscreen());
}

var win_w = window_get_width();
var win_h = window_get_height();
cam_w = win_w / zoom;
cam_h = win_h / zoom;

surface_resize(application_surface, win_w, win_h);
display_set_gui_size(win_w, win_h);

view_set_xport(0, 0);
view_set_yport(0, 0);
view_set_wport(0, win_w);
view_set_hport(0, win_h);

var cam_x = x - cam_w / 2;
var cam_y = y - cam_h / 2;
cam_x = clamp(cam_x, 0, max(0, room_width  - cam_w));
cam_y = clamp(cam_y, 0, max(0, room_height - cam_h));
camera_set_view_size(camera, cam_w, cam_h);
camera_set_view_pos(camera, cam_x, cam_y);

if (mouse_check_button_pressed(mb_left)) {
    var mx = camera_get_view_x(view_camera[0]) + display_mouse_get_x() / zoom;
    var my = camera_get_view_y(view_camera[0]) + display_mouse_get_y() / zoom;
    var target = instance_position(mx, my, obj_wall);
    if (target == noone) target = instance_position(mx, my, obj_wall_stone);
    if (target != noone) {
        var dist = point_distance(x, y, target.x + 32, target.y + 32);
        if (dist < mining_range) instance_destroy(target);
    }
}