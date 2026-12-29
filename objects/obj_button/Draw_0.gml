switch state {
	case "disabled": {
		textCol = c_black
		blockCol = c_dkgray
		break
	}
	case "inactive": {
		textCol = c_black
		blockCol = c_ltgray
		break
	}

	case "hover": {
		textCol = c_dkgray
		blockCol = c_white
		break
	}
	
	case "press": {
		textCol = c_white
		blockCol = c_dkgray
		break
	}
	
	case "hold": {
		textCol = c_white
		blockCol = c_dkgray
		break
	}
	
	case "released": {
		textCol = c_black
		blockCol = c_ltgray
		break
	}
}

if enter == true
	blockCol = c_red
draw_set_colour(blockCol)
draw_rectangle(x + width * -0.5, y + height * -0.5, x + width * 0.5, y + height * 0.5, false)
draw_set_colour(textCol)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_text(x, y, label)