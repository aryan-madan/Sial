window_set_caption("Sial");

global.loop_count = 0;
level_width = room_width;
platform_count = 12;
platform_w = 96;
platform_h = 16;

with (obj_wall) instance_destroy();
with (obj_exit) instance_destroy();

instance_create_layer(0, room_height - 32, "Instances", obj_wall).image_xscale = level_width / 32;

px = 64;
py = room_height - 96;

for (i = 0; i < platform_count; i++) {
    px += irandom_range(80, 160);
    py += irandom_range(-80, 80);
    py = clamp(py, 160, room_height - 96);

    p = instance_create_layer(px, py, "Instances", obj_wall);
    p.image_xscale = platform_w / 32;
}

instance_create_layer(px + 120, py - 48, "Instances", obj_exit);

with (obj_player) {
    x = 64;
    y = room_height - 96;
}