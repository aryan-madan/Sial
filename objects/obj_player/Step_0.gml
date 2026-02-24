hsp = (keyboard_check(vk_right) - keyboard_check(vk_left)) * walk;
vsp += grav;

if (place_meeting(x, y + 1, obj_wall)) {
    if (keyboard_check_pressed(vk_up)) {
        vsp = jump;
    }
}

if (!place_meeting(x + hsp, y, obj_wall)) {
    x += hsp;
}

if (!place_meeting(x, y + vsp, obj_wall)) {
    y += vsp;
} else {
    while (!place_meeting(x, y + sign(vsp), obj_wall)) {
        y += sign(vsp);
    }
    vsp = 0;
}

if (y > room_height) {
    room_restart();
}