if (i_back.obj.enter == true) {
	obj_menu.pagestate = 0
}
if (i_apply.obj.enter == true) {
	global.config.server_url = i_url.obj.value
	global.config.username = i_username.obj.value
	global.config.password = i_password.obj.value
	
	global.config.fullscreen = i_fullscreen.obj.value
	
	global.config.volume = i_volume.obj.value / 100
	
	config_save()
	game_restart()
}