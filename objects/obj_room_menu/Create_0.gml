obj_log.log("room_menu", "Started room!")
obj_log.visual = false
instance_create_layer(x, y, "Instances", obj_menu)
instance_create_layer(x, y, "BackgroundInst", obj_bakground_menu)

if (global.config.fullscreen == true and window_get_borderless_fullscreen() == false) {
	window_set_showborder(false)
	var w = display_get_width()
	var h = display_get_height()
	window_set_size(w, h)
	window_set_position(0, 0)
	obj_log.log("room_menu", "Enabled fullscreen.")
}