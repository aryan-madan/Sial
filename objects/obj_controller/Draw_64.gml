display_set_gui_size(window_get_width(), window_get_height());
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(16, 16, "Loops: " + string(global.loop_count));