switch state {
	case "disabled": {
		outline = c_dkgray
		break
	}
	case "inactive": {
		outline = c_ltgray
		break
	}

	case "hover": {
		outline = c_white
		break
	}
	
	case "press": {
		outline = c_dkgray
		break
	}
	
	case "hold": {
		outline = c_grey
		break
	}
	
	case "released": {
		outline = c_ltgray
		break
	}
}

draw_set_colour(outline)
draw_rectangle(x + width * -0.5, y + height * -0.5, x + width * 0.5, y + height * 0.5, true)
var inner = 3.5
if (value == true) {
	draw_rectangle(
	x + width * -0.5 + inner, 
	y + height * -0.5 + inner, 
	x + width * 0.5 - inner, 
	y + height * 0.5 - inner, 
	false)
}
draw_set_halign(fa_left)
draw_set_valign(fa_middle)
draw_set_colour(c_white)
draw_text(x + width + 5, y, label)