tile      = 64
cols      = 20
rows      = 12
hsp       = 0
vsp       = 0
grav      = 0.5
walk      = 4
jump      = -10

if (!variable_global_exists("loop_count")) global.loop_count = 0;
if (!variable_global_exists("world_seed"))  global.world_seed  = current_time;
random_set_seed(global.world_seed + global.loop_count);

sky_min      = 3
sky_max      = rows - 4
stone_depth  = 3
bedrock_rows = 1

with (obj_wall)         instance_destroy();
with (obj_wall_stone)   instance_destroy();
with (obj_wall_bedrock) instance_destroy();
with (obj_exit)         instance_destroy();

anchor_spacing = 4;
anchor_count   = ceil(cols / anchor_spacing) + 2;
var anchors = array_create(anchor_count);
for (var i = 0; i < anchor_count; i++) {
    anchors[i] = floor(lerp(sky_min, sky_max, random(1)));
}

var surface_height = array_create(cols);
for (cx = 0; cx < cols; cx++) {
    var seg      = cx / anchor_spacing;
    var seg_i    = floor(seg);
    var seg_frac = seg - seg_i;

    var h0 = anchors[clamp(seg_i,     0, anchor_count - 1)];
    var h1 = anchors[clamp(seg_i + 1, 0, anchor_count - 1)];

    var cos_t = (1 - cos(seg_frac * pi)) / 2;
    surface_height[cx] = floor(lerp(h0, h1, cos_t));
}

for (cx = 0; cx < cols; cx++) {
    var surf = surface_height[cx];

    for (cy = 0; cy < rows; cy++) {
        if (cy < surf) continue;

        var tile_depth = cy - surf;

        if (cy >= rows - bedrock_rows) {
            instance_create_layer(cx * tile, cy * tile, "Instances", obj_wall_bedrock);
        } else if (tile_depth >= stone_depth) {
            instance_create_layer(cx * tile, cy * tile, "Instances", obj_wall_stone);
        } else {
            instance_create_layer(cx * tile, cy * tile, "Instances", obj_wall);
        }
    }
}

cave_chance = 0.12;
for (cx = 1; cx < cols - 1; cx++) {
    var surf = surface_height[cx];
    for (cy = surf + stone_depth; cy < rows - bedrock_rows; cy++) {
        if (random(1) < cave_chance) {
            var inst = instance_position(cx * tile + tile/2, cy * tile + tile/2, obj_wall_stone);
            if (inst != noone) instance_destroy(inst);
        }
    }
}

spawn_x = tile * 1;
spawn_y = (surface_height[1] - 1) * tile;

var ex_col = cols - 2;
exit_x = ex_col * tile;
exit_y = (surface_height[ex_col] - 1) * tile;
instance_create_layer(exit_x, exit_y, "Instances", obj_exit);

if (instance_exists(obj_player)) {
    obj_player.x = spawn_x;
    obj_player.y = spawn_y;
}