enter = false

if (mouse_check_button_pressed(mb_left)) {
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if (point_in_rectangle(mx, my, x, y + 30, x + width, y + 30 + height)) {
        selected = true;
        keyboard_string = value;
        tick = 0;
    }
    else {
        selected = false;
    }
}

if (selected == true) {
    tick++

    // Read keyboard input
	if (value != keyboard_string) {
	    tick = 0
	}
    value = keyboard_string
    // Enter confirms the input
    if (keyboard_check_pressed(vk_enter)) {
        selected = false
        enter = true
        keyboard_string = ""
    }
    // Ctrl + backspace clears the input
    if (keyboard_check(vk_control) and keyboard_check_pressed(vk_backspace)) {
        value = ""
		keyboard_string = ""
    }
}
if (tick >= tickTime)
	tick = 0
	