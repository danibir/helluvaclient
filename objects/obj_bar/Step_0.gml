enter = false

var s_left = x - width * 0.5
var s_right = x + width * 0.5
var pointspot = lerp(s_left, s_right, dotspot)

var mx = mouse_x
var my = mouse_y
if (point_in_rectangle(mx, my, 
s_left - hitboxpadding, y  - hitboxpadding, 
s_right + hitboxpadding, y + hitboxpadding))
{
	if (mouse_check_button(mb_left)) {
		state = "hold"
	}
	if (state != "hold") {
		state = "hover"
	}
} else if (state != "hold") {
	state = "inactive"
}
if (state == "hold") {
	if (mouse_check_button(mb_left)) {
		state = "hold" 
	} else if (mouse_check_button_released(mb_left)) {
		state = "release"
	}
}

if (state == "hold") {
	var mouse_spot = clamp(mx, s_left, s_right)
	var newlerp = ((mouse_spot - s_left)/(s_right - s_left))
	dotspot = newlerp
	value = lerp(valmin, valmax, dotspot)
	if (dotround == true) {
		value = round(value)
	}
} else {
	var value_spot = clamp(value, valmin, valmax)
	var newlerp = ((value_spot - valmin)/(valmax - valmin))
	dotspot = newlerp
}