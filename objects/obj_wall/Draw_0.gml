draw_self();

var zoom = obj_player.zoom;
var cam_x = camera_get_view_x(view_camera[0]);
var cam_y = camera_get_view_y(view_camera[0]);
var mx = cam_x + display_mouse_get_x() / zoom;
var my = cam_y + display_mouse_get_y() / zoom;
var dist = point_distance(obj_player.x, obj_player.y, x + 32, y + 32);

if (point_in_rectangle(mx, my, x, y, x + 64, y + 64) && dist < obj_player.mining_range) {
    draw_set_color(c_white);
    draw_set_alpha(0.6);
    draw_rectangle(x, y, x + 63, y + 63, true);
    draw_set_alpha(1);
    draw_set_color(c_white);
}