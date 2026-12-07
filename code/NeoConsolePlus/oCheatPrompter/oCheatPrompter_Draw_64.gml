/// IMPORT

if (room != CheatRoom)
	exit;

draw_set_color(c_white);
draw_set_alpha(1);
draw_filtered_screen();

set_target_to_ui();
draw_clear_alpha(c_black, 0);
surface_reset_target();