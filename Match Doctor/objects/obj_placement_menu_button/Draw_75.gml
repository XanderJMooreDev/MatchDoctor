draw_self();

// When hovered, display a tooltip
if (image_xscale == 1.1) {
	draw_set_colour(c_black);
	draw_set_halign(fa_center);
	draw_text_ext(room_width / 2, room_height * (3/4) - 75, "Placement Mode",
	32, 300);
	draw_set_colour(c_white);
	draw_text_ext(room_width / 2 - 4, room_height * (3/4) - 79, "Placement Mode",
	32, 300);
}

draw_set_colour(c_black);
draw_set_halign(fa_center);
draw_text_ext_transformed(x, y - 10, obj_control_manager.controller.placement_mode,
32, 300, image_xscale, image_yscale, 0);