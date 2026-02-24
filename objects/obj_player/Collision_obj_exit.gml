var c = instance_find(obj_controller, 0);
if (c != noone) {
    c.loop_count += 1;
}
show_debug_message("Loop increased");
room_restart();