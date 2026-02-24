var sw = room_width;
var sh = room_height;
var cx = sw / 2;
var cy = sh / 2;

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(c_black);
draw_rectangle(0, 0, sw, sh, false);

draw_set_color(c_white);
draw_text(cx, cy - 200, "SIAL");

draw_text(cx, cy - 100, "--- CONTROLS ---");
draw_text(cx, cy - 70,  "Arrow Keys   Move and Jump");
draw_text(cx, cy - 45,  "Left Click   Mine blocks");
draw_text(cx, cy - 20,  "F / F11      Fullscreen");

draw_text(cx, cy + 40,  "--- HOW TO PLAY ---");
draw_text(cx, cy + 70,  "Reach the exit to advance.");
draw_text(cx, cy + 95,  "Some exits are underground.");
draw_text(cx, cy + 120, "Mine your way through!");
draw_text(cx, cy + 145, "Fall in a pit and you restart.");

draw_set_color(c_lime);
draw_text(cx, cy + 230, "PRESS SPACE TO START");