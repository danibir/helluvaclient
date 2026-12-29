
event_inherited()

title = ""
screen.obj.height = 120

i_url = create_input("URL")
i_url.obj.value = global.config.server_url
i_url.x = -220
i_url.y = -40

i_apply = create_button("Apply")
i_apply.x = 150