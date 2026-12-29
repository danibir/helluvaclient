enter = false

var mx = mouse_x
var my = mouse_y
if (point_in_rectangle(mx, my, 
	x + width * -0.5, y + height * -0.5, 
	x + width * 0.5, y + height * 0.5)) 
{
	if mouse_check_button_released(mb_left) and state = "hold" {
		state = "release"
	} else if (mouse_check_button(mb_left)) {
		state = "hold"
		if mouse_check_button_pressed(mb_left) {
			state = "press"
		}
	} else {
		state = "hover"
	}
}
else {
	state = "inactive"
}

if (state == trigger) {
	obj_log.log("check_" + label, "triggered")
	value = !value
}