draw_set_colour(c_white)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_text(x, y, label)
draw_rectangle(x, y + 30, x + width, y + 30 + height, true)
if (value == "") {
	draw_set_color(c_grey)
	draw_text(x + 5, y + 35, placeholder)
}
var displaytext = value
draw_set_colour(c_white)
if (hidden == true) {
	var count = string_length(displaytext)
	displaytext = ""
	for (var i = 0; i < count; i++) {
		displaytext += "*"
	}
}
if (selected == true and tick <= tickTime / 2)
	displaytext += "|"
draw_text(x + 5, y + 35, displaytext)