var spd = 4;
var flip = 1;

with (obj_controller) {
    if (loop_count mod 2 == 1) flip = -1;
}

var h = (keyboard_check(vk_right) - keyboard_check(vk_left)) * flip;
var v = keyboard_check(vk_down) - keyboard_check(vk_up);

if (!place_meeting(x + h * spd, y, obj_wall)) {
    x += h * spd;
}

if (!place_meeting(x, y + v * spd, obj_wall)) {
    y += v * spd;
}