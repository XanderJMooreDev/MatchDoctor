go_to_ui_menu = function() {
	x = room_width / 2;
	y = room_height * (3/4);
}

placement_modes = [ "Auto", "Twinstick", "Selective", "Mouse" ];

next_placement_mode = function() {
	temp = array_get_index(placement_modes, obj_control_manager.controller.placement_mode);
	
	if temp == array_length(placement_modes) - 1 {
		temp = 0;
	}
	else {
		temp++;
	}
	
	return placement_modes[temp];
}

allow_click = function() {
	if abs(mouse_x - x) < 70 &&
	abs(mouse_y - y) < 50 {
		image_xscale = 1.1;
		image_yscale = 1.1;
		
		if mouse_check_button_pressed(mb_left) {
			obj_control_manager.controller.placement_mode = 
			next_placement_mode();
		}
	}
	else {
		image_xscale = 1;
		image_yscale = 1;
	}
}