
event_inherited()
title = "Settings"

/*


    ini_write_string("account", "username", global.config.username)
    ini_write_string("account", "password", global.config.password)

    ini_write_real("settings", "volume", global.config.volume)
    ini_write_real("settings", "fullscreen", global.config.fullscreen)

    ini_write_string("network", "server_url", global.config.server_url)

*/

i_fullscreen = create_check("Fullscreen")
i_fullscreen.obj.value = global.config.fullscreen
i_fullscreen.x = 60
i_fullscreen.y = -210

i_volume = create_bar("Master volume")
i_volume.obj.value = global.config.volume * 100
i_volume.x = 130
i_volume.y = -150

i_url = create_input("URL")
i_url.obj.value = global.config.server_url
i_url.x = -230
i_url.y = -230
i_username = create_input("Username")
i_username.obj.value = global.config.username
i_username.x = -230
i_username.y = -150
i_password = create_input("Password")
i_password.obj.hidden = true
i_password.obj.value = global.config.password
i_password.x = -230
i_password.y = -70

i_apply = create_button("Apply changes") 
i_apply.y = 200

i_back = create_button("Back to menu")
i_back.y = 300

