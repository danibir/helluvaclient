obj_bakground_menu.nebulacol = pages[pagestate].color
for (var i = 0; i < array_length(pages); i++) {
	var page = pages[i].form
	var push = room_width * (i - pagestate) * 2 + room_width / 2
	var diff = page.displacementx - push
	page.displacementx = push
	obj_bakground_menu.scrollspeed -= diff / 100
}