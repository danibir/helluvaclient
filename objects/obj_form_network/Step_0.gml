if (i_apply.obj.enter == true) {
	global.config.server_url = i_url.obj.value
	config_save()
	game_restart()
}