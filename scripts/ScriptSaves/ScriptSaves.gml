function config_save()
{
    ini_open("config.ini")

    ini_write_string("account", "username", global.config.username)
    ini_write_string("account", "password", global.config.password)

    ini_write_real("settings", "volume", global.config.volume)
    ini_write_real("settings", "fullscreen", global.config.fullscreen)

    ini_write_string("network", "server_url", global.config.server_url)
	
    ini_close()
}
function config_load()
{
    ini_open("config.ini");

    global.config = {
        username: ini_read_string("account", "username", ""),
        password: ini_read_string("account", "password", ""),

        volume: ini_read_real("settings", "volume", 1.0),
        fullscreen: ini_read_real("settings", "fullscreen", 1) == 1,
		
        server_url: ini_read_string("network", "server_url", "http://127.0.0.1:3000")
    }

    ini_close()
}