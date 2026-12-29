draw_set_colour(c_white)
draw_set_halign(fa_left)
draw_set_valign(fa_bottom)
var s_left = x - width * 0.5
var s_right = x + width * 0.5

draw_text(s_left, y - 10, label)

//draw_set_colour(c_red)
//draw_line_width(s_left - hitboxpadding, y, s_right + hitboxpadding, y, hitboxpadding)
//draw_set_colour(c_white)

draw_line(s_left, y, s_right, y)
var endlength = 4
draw_line(s_left, y - endlength, s_left, y + endlength)
draw_line(s_right, y - endlength, s_right, y + endlength)
var pointspot = lerp(s_left, s_right, dotspot)
switch state {
	case "disabled": {
		color = c_dkgray
		break
	}
	case "inactive": {
		color = c_white
		break
	}
	case "hover": {
		color = c_red
		break
	}
	case "hold": {
		color = c_maroon
		break
	}
	case "release": {
		color = c_red
		break
	}
}
draw_set_colour(color)
draw_circle(pointspot, y, dotsize, false)
draw_set_halign(fa_middle)
draw_set_valign(fa_top)
draw_set_colour(c_white)
draw_text(pointspot, y + 4, value)
