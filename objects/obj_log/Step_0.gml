if keyboard_check_pressed(vk_rcontrol) {
	visual = !visual
}

if (visual == true) {
	var mx = device_mouse_x_to_gui(0);
	var my = device_mouse_y_to_gui(0);

	if (point_in_rectangle(mx, my, bbox_left, bbox_top, bbox_right, bbox_bottom)) {
		var scrollstrength = 30
		if mouse_wheel_up() {
			scroll -= scrollstrength
		}
		if mouse_wheel_down() {
			scroll += scrollstrength
		}
		scroll = min(scroll, 0)
	}
}